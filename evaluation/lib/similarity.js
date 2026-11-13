'use strict';
const A = require('./analyze');

const DECL = new Set(['VariableDeclaration', 'FunctionDefinition', 'ModifierDefinition', 'EventDefinition',
  'ErrorDefinition', 'StructDefinition', 'EnumDefinition', 'EnumValue', 'ContractDefinition']);

// Alpha-normalised preorder token sequence: names of declarations are replaced by first-occurrence indices.
function tokens(ast) {
  const ids = new Set();
  A.walk(ast, (n) => { if (typeof n.id === 'number') ids.add(n.id); });
  const alpha = new Map();
  const idx = (id) => { if (!alpha.has(id)) alpha.set(id, alpha.size); return alpha.get(id); };
  const out = [];
  A.walk(ast, (n) => {
    if (n.nodeType === 'StructuredDocumentation') return false;
    const p = [n.nodeType];
    if (DECL.has(n.nodeType)) p.push(`D${idx(n.id)}`);
    if (typeof n.referencedDeclaration === 'number' && ids.has(n.referencedDeclaration)) {
      p.push(`@${idx(n.referencedDeclaration)}`);
    } else {
      if (['Identifier', 'ElementaryTypeName', 'IdentifierPath'].includes(n.nodeType)) p.push(`n:${n.name}`);
      if (n.nodeType === 'MemberAccess') p.push(`m:${n.memberName}`);
    }
    for (const k of ['operator', 'kind', 'visibility', 'stateMutability', 'mutability', 'storageLocation']) {
      if (typeof n[k] === 'string') p.push(`${k}:${n[k]}`);
    }
    if (n.nodeType === 'Literal') p.push(`v:${n.value}`);
    out.push(p.join('|'));
    return undefined;
  });
  return out;
}

// diff-style similarity: 2 * LCS / (|a| + |b|)
function similarity(a, b) {
  if (!a.length && !b.length) return 1;
  const dict = new Map();
  const enc = (arr) => Int32Array.from(arr, (t) => { if (!dict.has(t)) dict.set(t, dict.size); return dict.get(t); });
  const x = enc(a);
  const y = enc(b);
  let prev = new Int32Array(y.length + 1);
  let cur = new Int32Array(y.length + 1);
  for (let i = 1; i <= x.length; i++) {
    for (let j = 1; j <= y.length; j++) {
      cur[j] = x[i - 1] === y[j - 1] ? prev[j - 1] + 1 : Math.max(prev[j], cur[j - 1]);
    }
    [prev, cur] = [cur, prev];
  }
  return (2 * prev[y.length]) / (a.length + b.length);
}

const sameTokens = (a, b) => a.length === b.length && a.every((t, i) => t === b[i]);

module.exports = { tokens, similarity, sameTokens };