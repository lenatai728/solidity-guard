'use strict';
const A = require('./analyze');
const T = require('./ast-tools');
const { compile } = require('./compile');

const PURE_BUILTINS = new Set(['keccak256', 'sha256', 'addmod', 'mulmod']);
const WRITE_UNARY = new Set(['++', '--', 'delete']);
const isBlock = (p) => !!p && (p.nodeType === 'Block' || p.nodeType === 'UncheckedBlock');

// no assignments, ++/--/delete, external or internal calls (type conversions and pure builtins are fine)
function isPure(expr) {
  let ok = true;
  A.walk(expr, (n) => {
    if (!ok) return false;
    if (n.nodeType === 'Assignment' || n.nodeType === 'NewExpression') ok = false;
    else if (n.nodeType === 'UnaryOperation' && WRITE_UNARY.has(n.operator)) ok = false;
    else if (n.nodeType === 'FunctionCall' && n.kind !== 'typeConversion') {
      const e = n.expression;
      const builtin = e && ((e.nodeType === 'Identifier' && PURE_BUILTINS.has(e.name))
        || (e.nodeType === 'MemberAccess' && e.expression.nodeType === 'Identifier' && e.expression.name === 'abi'));
      if (!builtin) ok = false;
    }
    return undefined;
  });
  return ok;
}

function isValueDecl(d) {
  const tn = d && d.typeName;
  return !!tn && tn.nodeType === 'ElementaryTypeName' && !['string', 'bytes'].includes(tn.name) && !d.constant && !d.stateVariable;
}
const isEmptyBlock = (b) => !!b && b.nodeType === 'Block' && b.statements.length === 0;

function planBody(body, buf, edits) {
  // 1. candidate locals and every statement that writes to a local
  const cands = new Set();
  const writes = [];
  A.walk(body, (n, parent) => {
    if (n.nodeType === 'VariableDeclarationStatement' && n.declarations.length === 1 && n.declarations[0] && isValueDecl(n.declarations[0])) {
      const d = n.declarations[0];
      cands.add(d.id);
      writes.push({ stmt: n, parent, owner: d.id, pure: !n.initialValue || isPure(n.initialValue) });
    } else if (n.nodeType === 'ExpressionStatement') {
      const e = n.expression;
      if (e.nodeType === 'Assignment' && e.leftHandSide.nodeType === 'Identifier') {
        writes.push({ stmt: n, parent, owner: e.leftHandSide.referencedDeclaration, pure: isPure(e.rightHandSide) });
      } else if (e.nodeType === 'UnaryOperation' && WRITE_UNARY.has(e.operator) && e.subExpression.nodeType === 'Identifier') {
        writes.push({ stmt: n, parent, owner: e.subExpression.referencedDeclaration, pure: true });
      }
    }
    return undefined;
  });
  const removable = writes.filter((w) => cands.has(w.owner) && w.pure);
  const wmap = new Map(removable.map((w) => [w.stmt.id, w]));

  // 2. every use of a candidate, with the removable write statement it sits in (if any)
  const reads = [];
  (function rec(n, enc) {
    if (Array.isArray(n)) { for (const x of n) rec(x, enc); return; }
    if (!n || typeof n !== 'object') return;
    if (typeof n.nodeType === 'string') {
      const w = wmap.get(n.id);
      if (w) enc = w;
      if (n.nodeType === 'Identifier' && cands.has(n.referencedDeclaration)) reads.push({ decl: n.referencedDeclaration, enc });
    }
    for (const k of Object.keys(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v, enc);
    }
  })(body, null);

  // 3. fixpoint: a variable is live if it is read outside the writes of dead variables
  const dead = new Set(cands);
  for (let changed = true; changed;) {
    changed = false;
    for (const r of reads) {
      if (dead.has(r.decl) && !(r.enc && dead.has(r.enc.owner))) { dead.delete(r.decl); changed = true; }
    }
  }
  for (const w of removable) {
    if (!dead.has(w.owner) || !w.parent || w.parent.nodeType === 'ForStatement') continue;
    const r = T.stmtRange(buf, w.stmt);
    edits.push({ start: r.start, end: r.end, text: isBlock(w.parent) ? '' : '{}' });
  }

  // 4. leftovers: empty blocks, empty unchecked blocks, ifs with empty bodies and a pure condition
  A.walk(body, (n, parent) => {
    if (!isBlock(parent)) return undefined;
    if ((n.nodeType === 'Block' || n.nodeType === 'UncheckedBlock') && n.statements.length === 0) {
      edits.push({ ...T.nodeRange(n), text: '' });
    } else if (n.nodeType === 'IfStatement' && isEmptyBlock(n.trueBody) && (!n.falseBody || isEmptyBlock(n.falseBody)) && isPure(n.condition)) {
      edits.push({ ...T.nodeRange(n), text: '' });
    }
    return undefined;
  });
}

function planRemovals(ast, buf) {
  const edits = [];
  A.walk(ast, (fn) => {
    if (fn.nodeType !== 'FunctionDefinition' && fn.nodeType !== 'ModifierDefinition') return undefined;
    if (fn.body) planBody(fn.body, buf, edits);
    return false;
  });
  return edits;
}

// Iterates until nothing more can be removed. Stops (keeping the last good source) if an edit breaks compilation.
function removeDeadCode(source, { maxPasses = 12 } = {}) {
  let cur = source;
  let res = compile(cur, { astOnly: true });
  let passes = 0;
  for (; passes < maxPasses; passes++) {
    const edits = planRemovals(res.ast, Buffer.from(cur, 'utf8'));
    if (!edits.length) break;
    const next = T.applyEdits(cur, edits);
    if (next === cur) break;
    try {
      res = compile(next, { astOnly: true });
    } catch (e) {
      return { source: cur, passes, broke: String(e.message).split('\n')[0] };
    }
    cur = next;
  }
  return { source: cur, passes };
}

// decisions: Map(ifStatement.src -> 'always_true' | 'always_false' | other)
// Replaces decided ifs by the surviving branch (nested decided ifs are handled).
function applyDecisions(source, decisions) {
  const { ast } = compile(source, { astOnly: true });
  const buf = Buffer.from(source, 'utf8');
  const edits = [];
  const render = (s, e) => T.render(buf, s, e, edits);

  function bodyText(body, inline) {
    if (!body) return inline ? '' : '{}';
    const r = T.stmtRange(buf, body);
    if (body.nodeType === 'Block') {
      const hasDecl = body.statements.some((s) => s.nodeType === 'VariableDeclarationStatement');
      return inline && !hasDecl ? render(r.start + 1, r.end - 1) : render(r.start, r.end);
    }
    return inline ? render(r.start, r.end) : `{ ${render(r.start, r.end)} }`;
  }

  let applied = 0;
  A.walk(ast, (n, parent) => {
    if (n.nodeType !== 'IfStatement') return undefined;
    const v = decisions.get(n.src);
    if (v !== 'always_true' && v !== 'always_false') return undefined;
    const keep = v === 'always_true' ? n.trueBody : n.falseBody;
    const inline = isBlock(parent); // outside a block (e.g. `else if`) keep braces
    const r = T.nodeRange(n);

    if (keep) {
      r.end = Math.max(r.end, T.stmtRange(buf, keep).end);
    }

    edits.push({ start: r.start, end: r.end, text: () => bodyText(keep, inline) });
    applied++;
    return undefined;
  });
  return { source: T.render(buf, 0, buf.length, edits), applied };
}

module.exports = { removeDeadCode, applyDecisions };