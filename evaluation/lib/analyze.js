'use strict';

const STATEMENT_NODES = new Set([
  'UncheckedBlock', 'ExpressionStatement', 'VariableDeclarationStatement', 'IfStatement', 'WhileStatement',
  'DoWhileStatement', 'ForStatement', 'Return', 'Break', 'Continue', 'EmitStatement', 'RevertStatement',
  'TryStatement', 'InlineAssembly', 'PlaceholderStatement',
]);
const BRANCH = new Set(['IfStatement', 'ForStatement', 'WhileStatement', 'DoWhileStatement', 'Conditional']);
const CONTROL = new Set(['IfStatement', 'ForStatement', 'WhileStatement', 'DoWhileStatement']);
const NAMED = new Set([
  'VariableDeclaration', 'FunctionDefinition', 'ModifierDefinition', 'EventDefinition', 'ErrorDefinition',
  'StructDefinition', 'EnumDefinition', 'EnumValue', 'ContractDefinition',
]);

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

// ---- source size: non-blank lines after removing comments
function codeLines(src) {
  let out = '';
  let i = 0;
  let str = null;
  const n = src.length;
  while (i < n) {
    const c = src[i];
    const d = src[i + 1];
    if (str) {
      out += c;
      if (c === '\\') { out += src[i + 1] || ''; i += 2; continue; }
      if (c === str) str = null;
      i++;
      continue;
    }
    if (c === '"' || c === "'") { str = c; out += c; i++; continue; }
    if (c === '/' && d === '/') { while (i < n && src[i] !== '\n') i++; continue; }
    if (c === '/' && d === '*') {
      i += 2;
      while (i < n && !(src[i] === '*' && src[i + 1] === '/')) { if (src[i] === '\n') out += '\n'; i++; }
      i += 2;
      continue;
    }
    out += c;
    i++;
  }
  return out.split('\n').filter((l) => l.trim() !== '').length;
}

// ---- max nesting of if/loops inside one body ("else if" does not add a level)
function maxDepth(body) {
  let max = 0;
  (function rec(node, depth, parent) {
    if (Array.isArray(node)) { for (const x of node) rec(x, depth, parent); return; }
    if (!node || typeof node !== 'object') return;
    let d = depth;
    if (typeof node.nodeType === 'string') {
      if (CONTROL.has(node.nodeType)) {
        const elseIf = node.nodeType === 'IfStatement' && parent && parent.nodeType === 'IfStatement' && parent.falseBody === node;
        if (!elseIf) d = depth + 1;
        if (d > max) max = d;
      }
      parent = node;
    }
    for (const k of Object.keys(node)) {
      const v = node[k];
      if (v && typeof v === 'object') rec(v, d, parent);
    }
  })(body, 0, null);
  return max;
}

function analyzeAst(ast) {
  let statements = 0;
  let branches = 0;
  let identifierUses = 0;
  walk(ast, (n) => {
    if (STATEMENT_NODES.has(n.nodeType)) statements++;
    if (BRANCH.has(n.nodeType)) branches++;
    if (n.nodeType === 'Identifier') identifierUses++;
  });
  const cc = [];
  let maxNesting = 0;
  walk(ast, (n) => {
    if ((n.nodeType === 'FunctionDefinition' || n.nodeType === 'ModifierDefinition') && n.body) {
      let dec = 0;
      walk(n.body, (m) => {
        if (BRANCH.has(m.nodeType) || (m.nodeType === 'BinaryOperation' && (m.operator === '&&' || m.operator === '||'))) dec++;
      });
      cc.push(1 + dec);
      maxNesting = Math.max(maxNesting, maxDepth(n.body));
    }
  });
  const total = cc.reduce((a, b) => a + b, 0);
  return {
    statements, branches, identifierUses, maxNesting,
    cyclomaticTotal: total,
    cyclomaticMax: cc.length ? Math.max(...cc) : 0,
    cyclomaticMean: cc.length ? total / cc.length : 0,
  };
}

// ---- names and entropy
function declaredNames(ast) {
  const out = [];
  walk(ast, (n) => { if (NAMED.has(n.nodeType) && n.name) out.push(n.name); });
  return out;
}
function entropy(s) {
  if (!s.length) return 0;
  const c = new Map();
  for (const ch of s) c.set(ch, (c.get(ch) || 0) + 1);
  let h = 0;
  for (const v of c.values()) { const p = v / s.length; h -= p * Math.log2(p); }
  return h;
}

// ---- AST node-type histograms and Jensen-Shannon divergence (log2, range 0..1)
function histogram(ast) {
  const h = new Map();
  walk(ast, (n) => { h.set(n.nodeType, (h.get(n.nodeType) || 0) + 1); });
  return h;
}
function addHistogram(target, h) {
  for (const [k, v] of h) target.set(k, (target.get(k) || 0) + v);
}
function jsd(a, b) {
  const sum = (m) => [...m.values()].reduce((x, y) => x + y, 0);
  const sa = sum(a);
  const sb = sum(b);
  const keys = new Set([...a.keys(), ...b.keys()]);
  let d = 0;
  for (const k of keys) {
    const p = (a.get(k) || 0) / sa;
    const q = (b.get(k) || 0) / sb;
    const m = (p + q) / 2;
    if (p > 0) d += 0.5 * p * Math.log2(p / m);
    if (q > 0) d += 0.5 * q * Math.log2(q / m);
  }
  return Math.max(0, d);
}

// ---- bytecode: opcode counts without PUSH data and without the CBOR metadata trailer
function stripMetadata(b) {
  if (b.length < 2) return b;
  const len = b.readUInt16BE(b.length - 2);
  return len + 2 <= b.length ? b.subarray(0, b.length - len - 2) : b;
}
function opcodeStats(hex) {
  const b = stripMetadata(Buffer.from(hex, 'hex'));
  let jumpdest = 0;
  let jumpi = 0;
  for (let i = 0; i < b.length;) {
    const op = b[i];
    if (op === 0x5b) jumpdest++;
    else if (op === 0x57) jumpi++;
    i += op >= 0x60 && op <= 0x7f ? op - 0x5f + 1 : 1;
  }
  return { size: b.length, jumpdest, jumpi };
}

module.exports = {
  walk, codeLines, analyzeAst, declaredNames, entropy, histogram, addHistogram, jsd, opcodeStats,
};