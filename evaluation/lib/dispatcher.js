'use strict';
const A = require('./analyze');

function num(x) {
  if (!x || x.nodeType !== 'Literal' || x.kind !== 'number') return null;
  try { return BigInt(String(x.value).replace(/_/g, '')); } catch (_) { return null; }
}
function strip(x) {
  while (x && x.nodeType === 'TupleExpression' && x.components && x.components.length === 1) x = x.components[0];
  return x;
}
function stateCompare(cond) {
  if (!cond || cond.nodeType !== 'BinaryOperation' || cond.operator !== '==') return null;
  const l = strip(cond.leftExpression);
  const r = strip(cond.rightExpression);
  if (l.nodeType === 'Identifier' && num(r) !== null) return { id: l.referencedDeclaration, value: num(r) };
  if (r.nodeType === 'Identifier' && num(l) !== null) return { id: r.referencedDeclaration, value: num(l) };
  return null;
}
// naive: only literal targets. aware: also `s ^ C`, using the known value of s inside its case.
function nextState(rhs, here, stateId, aware) {
  const x = strip(rhs);
  const v = num(x);
  if (v !== null) return v;
  if (aware && x.nodeType === 'BinaryOperation' && x.operator === '^') {
    const l = strip(x.leftExpression);
    const r = strip(x.rightExpression);
    if (l.nodeType === 'Identifier' && l.referencedDeclaration === stateId && num(r) !== null) return here ^ num(r);
    if (r.nodeType === 'Identifier' && r.referencedDeclaration === stateId && num(l) !== null) return here ^ num(l);
  }
  return null;
}

// Finds `while (true) { ... if (s == K) {...} else if (s == K2) {...} ... }` and reads the transitions.
function recover(ast, { aware }) {
  const edges = new Set();
  let dispatchers = 0;
  let assignments = 0;
  A.walk(ast, (fn) => {
    if (fn.nodeType !== 'FunctionDefinition' || !fn.body) return undefined;
    A.walk(fn.body, (w) => {
      if (w.nodeType !== 'WhileStatement') return undefined;
      const c = w.condition;
      if (!(c && c.nodeType === 'Literal' && c.kind === 'bool' && c.value === 'true')) return undefined;
      const stmts = w.body.nodeType === 'Block' ? w.body.statements : [w.body];
      const first = stmts.find((s) => s.nodeType === 'IfStatement' && stateCompare(s.condition));
      if (!first) return undefined;
      const cases = [];
      let stateId = null;
      for (let node = first; node && node.nodeType === 'IfStatement'; node = node.falseBody) {
        const sc = stateCompare(node.condition);
        if (!sc || (stateId !== null && sc.id !== stateId)) break;
        stateId = sc.id;
        cases.push({ value: sc.value, body: node.trueBody });
      }
      if (cases.length < 2) return undefined;
      dispatchers++;
      for (const cs of cases) {
        A.walk(cs.body, (m) => {
          if (m.nodeType === 'Assignment' && m.operator === '=' && m.leftHandSide.nodeType === 'Identifier'
            && m.leftHandSide.referencedDeclaration === stateId) {
            assignments++;
            const to = nextState(m.rightHandSide, cs.value, stateId, aware);
            if (to !== null) edges.add(`${cs.value}>${to}`);
          }
          return undefined;
        });
      }
      return false;
    });
    return false;
  });
  return { dispatchers, assignments, edges };
}

module.exports = { recover };