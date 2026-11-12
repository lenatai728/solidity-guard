'use strict';
const { walk } = require('./ast-utils');

/** What we count as a "statement" (Block is structure, UncheckedBlock counts as one statement). */
const STATEMENT_TYPES = new Set([
  'ExpressionStatement', 'VariableDeclarationStatement', 'IfStatement', 'ForStatement',
  'WhileStatement', 'DoWhileStatement', 'Return', 'Break', 'Continue', 'EmitStatement',
  'RevertStatement', 'TryStatement', 'InlineAssembly', 'UncheckedBlock', 'PlaceholderStatement',
]);

function statementHistogram(ast) {
  const h = {};
  walk(ast, (n) => {
    if (STATEMENT_TYPES.has(n.nodeType)) h[n.nodeType] = (h[n.nodeType] || 0) + 1;
  });
  return h;
}

const countStatements = (ast) => Object.values(statementHistogram(ast)).reduce((a, b) => a + b, 0);

module.exports = { STATEMENT_TYPES, statementHistogram, countStatements };