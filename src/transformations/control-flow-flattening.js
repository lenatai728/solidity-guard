'use strict';
/**
 * Control-flow flattening (dispatcher style).
 *
 *   uint256 _s = <entry>;
 *   while (true) {
 *     if (_s == 4711) { ...; _s = 120; } else if (_s == 120) { ... } else { break; }
 *   }
 *
 * Self-contained: needs only `solc`. Interface: apply(source, options) -> { source, report }.
 * Options: seed, flattenEncode ('xor' | 'none'), splitBlocks (default is 3, 0 = off).
 */
const solc = require('solc');

const FILE = 'input.sol';
const LOOPS = new Set(['WhileStatement', 'DoWhileStatement', 'ForStatement']);
const STATEMENT_NODES = new Set([
  'Block', 'UncheckedBlock', 'ExpressionStatement', 'VariableDeclarationStatement', 'IfStatement',
  'WhileStatement', 'DoWhileStatement', 'ForStatement', 'Return', 'Break', 'Continue',
  'EmitStatement', 'RevertStatement', 'TryStatement', 'InlineAssembly',
]);

class Skip extends Error { }
const skip = (m) => new Skip(m);

// ---------------------------------------------------------------- compile
function compile(source) {
  const input = {
    language: 'Solidity',
    sources: { [FILE]: { content: source } },
    settings: {
      optimizer: { enabled: false },
      outputSelection: { '*': { '': ['ast'], '*': ['evm.bytecode.object'] } },
    },
  };
  const out = JSON.parse(solc.compile(JSON.stringify(input)));
  const errors = (out.errors || []).filter((e) => e.severity === 'error');
  if (errors.length) {
    const e = errors[0];
    return { ok: false, message: `${e.type}: ${e.message}`.replace(/\s+/g, ' ').slice(0, 220) };
  }
  return { ok: true, ast: out.sources[FILE].ast };
}

// ---------------------------------------------------------------- AST helpers
function walk(node, visit, parent = null) {
  if (Array.isArray(node)) { for (const n of node) walk(n, visit, parent); return; }
  if (!node || typeof node !== 'object') return;
  if (typeof node.nodeType === 'string') {
    if (visit(node, parent) === false) return;
    parent = node;
  }
  for (const k of Object.keys(node)) {
    const v = node[k];
    if (v && typeof v === 'object') walk(v, visit, parent);
  }
}

function rangeOf(srcStr) {
  const [s, l] = String(srcStr).split(':').map(Number);
  return { start: s, end: s + l };
}
const nodeRange = (n) => rangeOf(n.src);

function countStatements(ast) {
  let n = 0;
  walk(ast, (node) => { if (STATEMENT_NODES.has(node.nodeType)) n++; });
  return n;
}

// break/continue that would bind to the dispatcher loop if copied verbatim
function escapes(node, inLoop) {
  let found = false;
  (function rec(n, loop) {
    if (found || !n || typeof n !== 'object') return;
    if (Array.isArray(n)) { for (const c of n) rec(c, loop); return; }
    if (typeof n.nodeType === 'string') {
      if ((n.nodeType === 'Break' || n.nodeType === 'Continue') && !loop) { found = true; return; }
      if (LOOPS.has(n.nodeType)) loop = true;
    }
    for (const k of Object.keys(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v, loop);
    }
  })(node, inLoop);
  return found;
}

// statements that the flattener lowers itself (everything except verbatim unchecked blocks)
function flowWalk(s, inLoop, visit) {
  visit(s, inLoop);
  switch (s.nodeType) {
    case 'Block': for (const c of s.statements) flowWalk(c, inLoop, visit); break;
    case 'IfStatement':
      flowWalk(s.trueBody, inLoop, visit);
      if (s.falseBody) flowWalk(s.falseBody, inLoop, visit);
      break;
    case 'WhileStatement':
    case 'DoWhileStatement': flowWalk(s.body, true, visit); break;
    case 'ForStatement':
      if (s.initializationExpression) flowWalk(s.initializationExpression, inLoop, visit);
      flowWalk(s.body, true, visit);
      break;
    default: break;
  }
}

function listFunctions(ast) {
  const out = [];
  for (const top of ast.nodes) {
    if (top.nodeType !== 'ContractDefinition' || top.contractKind === 'interface') continue;
    const counters = new Map();
    for (const n of top.nodes) {
      if (n.nodeType !== 'FunctionDefinition') continue;
      const kind = n.kind || (n.isConstructor ? 'constructor' : 'function');
      const base = `${top.name}.${kind === 'function' ? n.name : kind}`;
      const idx = counters.get(base) || 0;
      counters.set(base, idx + 1);
      if (!n.body || !['function', 'constructor', 'receive', 'fallback'].includes(kind)) continue;
      out.push({ key: `${base}#${idx}`, label: idx ? `${base}#${idx}` : base, node: n });
    }
  }
  return out;
}

// ---------------------------------------------------------------- text helpers
const isWs = (c) => c === 0x20 || c === 0x09 || c === 0x0a || c === 0x0d;

function terminate(s) {
  const t = String(s).trimEnd();
  return /[;}]$/.test(t) ? t : t + ';';
}

// AST range of a simple statement, extended past its ';' if the range stops before it
function stmtRange(buf, node) {
  const { start } = nodeRange(node);
  let { end } = nodeRange(node);
  if (node.nodeType !== 'UncheckedBlock' && node.nodeType !== 'Block' && buf[end - 1] !== 0x3b) {
    let i = end;
    while (i < buf.length && isWs(buf[i])) i++;
    if (buf[i] === 0x3b) end = i + 1;
  }
  return { start, end };
}

function sliceEdited(buf, r, edits) {
  const es = edits.filter((e) => e.start >= r.start && e.end <= r.end).sort((a, b) => a.start - b.start);
  const parts = [];
  let pos = r.start;
  for (const e of es) {
    parts.push(buf.subarray(pos, e.start), Buffer.from(e.text, 'utf8'));
    pos = e.end;
  }
  parts.push(buf.subarray(pos, r.end));
  return Buffer.concat(parts).toString('utf8');
}

function splice(buf, start, end, text) {
  return Buffer.concat([buf.subarray(0, start), Buffer.from(text, 'utf8'), buf.subarray(end)]).toString('utf8');
}

function lineIndent(buf, pos) {
  let i = pos;
  while (i > 0 && buf[i - 1] !== 0x0a) i--;
  let j = i;
  while (j < buf.length && (buf[j] === 0x20 || buf[j] === 0x09)) j++;
  return buf.subarray(i, j).toString('utf8');
}

function fresh(used, base) {
  if (!used.has(base)) { used.add(base); return base; }
  for (let i = 1; ; i++) {
    const c = `${base}_${i}`;
    if (!used.has(c)) { used.add(c); return c; }
  }
}

function mulberry32(a) {
  return function () {
    a |= 0; a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// ---------------------------------------------------------------- one function
function flattenFunction(fn, buf, src, cfg, rng) {
  const body = fn.body;
  if (!body || body.statements.length === 0) throw skip('empty body');

  // 1. constructs we do not support
  let bad = null;
  walk(body, (n) => {
    if (bad) return false;
    if (n.nodeType === 'TryStatement') bad = 'try/catch is not supported';
    else if (n.nodeType === 'InlineAssembly') bad = 'inline assembly is not supported';
    else if (n.nodeType === 'UncheckedBlock' && escapes(n, false)) bad = 'unchecked block containing break/continue';
    return undefined;
  });
  if (bad) throw skip(bad);

  // 2. names declared / referenced in the function (for rename decisions)
  const declared = new Map();
  const referenced = new Map();
  const addTo = (m, k, id) => { if (!m.has(k)) m.set(k, new Set()); m.get(k).add(id); };
  const params = [...fn.parameters.parameters, ...(fn.returnParameters ? fn.returnParameters.parameters : [])];
  for (const p of params) if (p.name) addTo(declared, p.name, p.id);
  walk(body, (n) => {
    if (n.nodeType === 'VariableDeclaration' && n.name) addTo(declared, n.name, n.id);
    else if (n.nodeType === 'Identifier') addTo(referenced, n.name, n.referencedDeclaration);
    return undefined;
  });
  const needsRename = (d) => {
    const other = (set) => !!set && [...set].some((id) => id !== d.id);
    return other(declared.get(d.name)) || other(referenced.get(d.name));
  };

  // 3. declarations that will be hoisted (those at flow level, not inside verbatim unchecked)
  const declStmts = [];
  for (const st of body.statements) {
    flowWalk(st, false, (s, inLoop) => {
      if (s.nodeType === 'VariableDeclarationStatement') declStmts.push({ s, inLoop });
    });
  }
  for (const { s, inLoop } of declStmts) {
    if (s.declarations.length !== 1 || !s.declarations[0]) throw skip('tuple declaration');
    const d = s.declarations[0];
    if (d.storageLocation === 'storage' || d.storageLocation === 'calldata') throw skip(`${d.storageLocation} local variable`);
    const tn = d.typeName;
    if (tn && (tn.nodeType === 'Mapping' || tn.nodeType === 'FunctionTypeName')) throw skip(`local of type ${tn.nodeType}`);
    if (!d.nameLocation) throw skip('AST has no nameLocation (wrong solc version?)');
    const valueType = tn && tn.nodeType === 'ElementaryTypeName' && !['string', 'bytes'].includes(tn.name);
    if (!s.initialValue && inLoop && !valueType) throw skip('uninitialised non-value local inside a loop');
  }

  // 4. renames -> edit list
  const used = new Set(src.match(/[A-Za-z_$][A-Za-z0-9_$]*/g) || []);
  const edits = [];
  const newNames = new Map();
  for (const { s } of declStmts) {
    const d = s.declarations[0];
    const nm = needsRename(d) ? fresh(used, d.name) : d.name;
    newNames.set(d.id, nm);
    if (nm !== d.name) {
      edits.push({ ...rangeOf(d.nameLocation), text: nm });
      walk(body, (n) => {
        if (n.nodeType === 'Identifier' && n.referencedDeclaration === d.id) edits.push({ ...nodeRange(n), text: nm });
        return undefined;
      });
    }
  }
  const renamed = [...newNames.entries()].filter(([id, nm]) => declStmts.find((x) => x.s.declarations[0].id === id).s.declarations[0].name !== nm).length;

  // 5. hoisted declarations and their in-place replacements
  const hoisted = [];
  const inPlace = new Map();
  for (const { s, inLoop } of declStmts) {
    const d = s.declarations[0];
    const nm = newNames.get(d.id);
    hoisted.push(terminate(sliceEdited(buf, nodeRange(d), edits)));
    let text = '';
    if (s.initialValue) text = `${nm} = ${sliceEdited(buf, nodeRange(s.initialValue), edits)};`;
    else if (inLoop) text = `delete ${nm};`;
    inPlace.set(s.id, text);
  }

  // 6. control-flow graph
  const all = [];
  const newBlock = () => { const b = { stmts: [], term: null }; all.push(b); return b; };
  const jump = (from, to) => { from.term = { kind: 'goto', to }; };
  const branch = (from, cond, t, f) => { from.term = { kind: 'cond', cond, t, f }; };
  const expr = (node) => sliceEdited(buf, nodeRange(node), edits);
  const simple = (node) => terminate(sliceEdited(buf, stmtRange(buf, node), edits));

  function lower(s, cur, loop) {
    if (!cur) cur = newBlock(); // code after return/break: kept in an unreachable block, pruned later
    switch (s.nodeType) {
      case 'Block':
        for (const c of s.statements) cur = lower(c, cur, loop);
        return cur;
      case 'ExpressionStatement':
      case 'EmitStatement':
      case 'RevertStatement':
      case 'UncheckedBlock':
        cur.stmts.push(simple(s));
        return cur;
      case 'VariableDeclarationStatement': {
        const t = inPlace.get(s.id);
        if (t) cur.stmts.push(t);
        return cur;
      }
      case 'Return':
        cur.stmts.push(simple(s));
        cur.term = { kind: 'stop' };
        return null;
      case 'Break': jump(cur, loop.brk); return null;
      case 'Continue': jump(cur, loop.cont); return null;
      case 'IfStatement': {
        const cond = expr(s.condition);
        const t = newBlock();
        const f = s.falseBody ? newBlock() : null;
        const join = newBlock();
        branch(cur, cond, t, f || join);
        const te = lower(s.trueBody, t, loop);
        if (te) jump(te, join);
        if (f) { const fe = lower(s.falseBody, f, loop); if (fe) jump(fe, join); }
        return join;
      }
      case 'WhileStatement': {
        const head = newBlock(); const bodyB = newBlock(); const after = newBlock();
        jump(cur, head);
        branch(head, expr(s.condition), bodyB, after);
        const be = lower(s.body, bodyB, { brk: after, cont: head });
        if (be) jump(be, head);
        return after;
      }
      case 'DoWhileStatement': {
        const bodyB = newBlock(); const cnd = newBlock(); const after = newBlock();
        jump(cur, bodyB);
        const be = lower(s.body, bodyB, { brk: after, cont: cnd });
        if (be) jump(be, cnd);
        branch(cnd, expr(s.condition), bodyB, after);
        return after;
      }
      case 'ForStatement': {
        if (s.initializationExpression) cur = lower(s.initializationExpression, cur, loop);
        const head = newBlock(); const bodyB = newBlock(); const post = newBlock(); const after = newBlock();
        jump(cur, head);
        if (s.condition) branch(head, expr(s.condition), bodyB, after); else jump(head, bodyB);
        const be = lower(s.body, bodyB, { brk: after, cont: post });
        if (be) jump(be, post);
        if (s.loopExpression) post.stmts.push(simple(s.loopExpression));
        jump(post, head);
        return after;
      }
      default:
        throw skip(`unsupported statement ${s.nodeType}`);
    }
  }

  const entry = newBlock();
  let end = entry;
  for (const st of body.statements) end = lower(st, end, null);
  if (end) end.term = { kind: 'exit' };

  // prune unreachable blocks
  const seen = new Set();
  const stack = [entry];
  while (stack.length) {
    const b = stack.pop();
    if (seen.has(b)) continue;
    seen.add(b);
    const t = b.term;
    if (!t) continue;
    if (t.kind === 'goto') stack.push(t.to);
    else if (t.kind === 'cond') stack.push(t.t, t.f);
  }
  let blocks = all.filter((b) => seen.has(b));

  // split long blocks
  if (cfg.chunk > 0) {
    const out = [];
    for (const b of blocks) {
      if (b.stmts.length <= cfg.chunk) { out.push(b); continue; }
      const stmts = b.stmts;
      const term = b.term;
      let cur = b;
      cur.stmts = stmts.slice(0, cfg.chunk);
      out.push(cur);
      for (let i = cfg.chunk; i < stmts.length; i += cfg.chunk) {
        const nb = { stmts: stmts.slice(i, i + cfg.chunk), term: null };
        out.push(nb);
        cur.term = { kind: 'goto', to: nb };
        cur = nb;
      }
      cur.term = term;
    }
    blocks = out;
  }

  if (blocks.length < 2) throw skip('nothing to flatten (straight-line code, too short to split)');
  if (blocks.length > 2000) throw skip('function too large');

  // 7. state numbers, shuffled case order
  const num = new Map();
  const taken = new Set();
  for (const b of blocks) {
    for (; ;) {
      const v = 100 + Math.floor(rng() * 9900);
      if (!taken.has(v)) { taken.add(v); num.set(b, v); break; }
    }
  }
  const order = [...blocks];
  for (let i = order.length - 1; i > 0; i--) {
    const j = Math.floor(rng() * (i + 1));
    [order[i], order[j]] = [order[j], order[i]];
  }

  // const S = fresh(used, '_s');
  // const go = (from, to) => (cfg.encode === 'xor'
  //   ? `${S} = ${S} ^ 0x${(num.get(from) ^ num.get(to)).toString(16)};`
  //   : `${S} = ${num.get(to)};`);

  const S = fresh(used, '_s');
  const edgeList = []; // ground truth for the evaluation: [fromState, toState]
  const go = (from, to) => {
    edgeList.push([num.get(from), num.get(to)]);
    return cfg.encode === 'xor'
      ? `${S} = ${S} ^ 0x${(num.get(from) ^ num.get(to)).toString(16)};`
      : `${S} = ${num.get(to)};`;
  };

  // 8. emit
  const fnIndent = lineIndent(buf, nodeRange(fn).start);
  const i1 = fnIndent + '    ';
  const i2 = i1 + '    ';
  const i3 = i2 + '    ';
  const lines = [''];
  for (const h of hoisted) lines.push(i1 + h);
  lines.push(`${i1}uint256 ${S} = ${num.get(entry)};`);
  lines.push(`${i1}while (true) {`);
  order.forEach((b, k) => {
    lines.push(`${i2}${k === 0 ? '' : '} else '}if (${S} == ${num.get(b)}) {`);
    for (const st of b.stmts) lines.push(i3 + st);
    const t = b.term || { kind: 'exit' };
    if (t.kind === 'goto') lines.push(i3 + go(b, t.to));
    else if (t.kind === 'cond') {
      lines.push(`${i3}if (${t.cond}) {`, `${i3}    ${go(b, t.t)}`, `${i3}} else {`, `${i3}    ${go(b, t.f)}`, `${i3}}`);
    } else if (t.kind === 'exit') lines.push(`${i3}break;`);
    // 'stop': the block already ends in a return statement
  });
  lines.push(`${i2}} else {`, `${i3}break;`, `${i2}}`, `${i1}}`);
  const text = lines.join('\n') + '\n' + fnIndent;

  const br = nodeRange(body); // includes the braces
  return {
    start: br.start + 1,
    end: br.end - 1,
    text,
    info: { blocks: blocks.length, hoisted: hoisted.length, renamed, encode: cfg.encode, edges: edgeList.length, edgeList },
    // info: { blocks: blocks.length, hoisted: hoisted.length, renamed, encode: cfg.encode },
  };
}

// ---------------------------------------------------------------- transformation
function apply(source, options = {}) {
  const cfg = {
    encode: options.flattenEncode === 'xor' ? 'xor' : 'none',
    chunk: options.splitBlocks ?? 3,
  };
  const rng = mulberry32(((options.seed ?? 1) * 2654435761) >>> 0);

  let cur = source;
  let res = compile(cur);
  if (!res.ok) throw new Error(`flatten: input does not compile: ${res.message}`);
  const before = countStatements(res.ast);

  const report = { encode: cfg.encode, flattened: [], skipped: [], rolledBack: [] };
  const todo = listFunctions(res.ast).map((f) => ({ key: f.key, label: f.label }));

  for (const { key, label } of todo) {
    const f = listFunctions(res.ast).find((x) => x.key === key);
    if (!f) continue;
    const buf = Buffer.from(cur, 'utf8');

    let plan;
    try {
      plan = flattenFunction(f.node, buf, cur, cfg, rng);
    } catch (e) {
      const reason = e instanceof Skip ? e.message : `internal error: ${e.message}`;
      report.skipped.push({ kind: 'function', name: label, reason });
      continue;
    }

    const candidate = splice(buf, plan.start, plan.end, plan.text);
    const r = compile(candidate);
    if (!r.ok) {
      const reason = `rolled back: ${r.message}`;
      report.skipped.push({ kind: 'function', name: label, reason });
      report.rolledBack.push({ name: label, reason });
      continue;
    }
    cur = candidate;
    res = r;
    report.flattened.push({ name: label, ...plan.info });
  }

  report.flattenedFunctions = report.flattened.length;
  report.blocks = report.flattened.reduce((a, f) => a + f.blocks, 0);
  report.insertedStatements = countStatements(res.ast) - before; // AST statement delta, same meaning as insert/opaque
  return { source: cur, report };
}

module.exports = { name: 'flatten', apply };