'use strict';
const { walk, parseSrc } = require('./ast-utils');

const U_RE = /^uint\d+$/;

function varInfo(d) {
  const type = (d.typeDescriptions && d.typeDescriptions.typeString) || '';
  const isU256 = type === 'uint256';
  return {
    id: d.id,
    name: d.name,
    type,
    isUint: U_RE.test(type),
    isU256,
    expr256: isU256 ? d.name : `uint256(${d.name})`, // always a uint256-typed expression
  };
}

/**
 * Finds statements that we may insert code in FRONT of, with the variables visible at that point.
 *  - Only statements in Block.statements are points (never unbraced if/else bodies).
 *  - Nothing inside `unchecked` blocks (nested unchecked is a compile error).
 *  - Functions containing inline assembly are rejected.
 * Returns { reject: reason } or { points: [{stmt, at, end, vars, inLoop}] }  (at/end = byte offsets)
 */
function analyzeFunction(fn, { allowLoops = true } = {}) {
  if (!fn.body) return { reject: 'no body' };
  let asm = false;
  walk(fn.body, (n) => { if (n.nodeType === 'InlineAssembly') asm = true; });
  if (asm) return { reject: 'contains inline assembly' };

  const base = [];
  for (const p of [...fn.parameters.parameters, ...fn.returnParameters.parameters]) {
    if (p && p.name) base.push(varInfo(p));
  }

  const points = [];
  const addDecls = (declStmt, scope) => {
    for (const d of declStmt.declarations) if (d && d.name) scope.push(varInfo(d));
  };

  const visitStmt = (st, scope, inLoop) => {
    if (!st) return;
    switch (st.nodeType) {
      case 'Block':
        visitBlock(st, scope, inLoop);
        break;
      case 'IfStatement':
        visitStmt(st.trueBody, scope, inLoop);
        visitStmt(st.falseBody, scope, inLoop);
        break;
      case 'ForStatement': {
        const inner = scope.slice();
        const init = st.initializationExpression;
        if (init && init.nodeType === 'VariableDeclarationStatement') addDecls(init, inner);
        visitStmt(st.body, inner, true);
        break;
      }
      case 'WhileStatement':
      case 'DoWhileStatement':
        visitStmt(st.body, scope, true);
        break;
      case 'TryStatement':
        for (const c of st.clauses) {
          const inner = scope.slice();
          if (c.parameters) for (const p of c.parameters.parameters) if (p.name) inner.push(varInfo(p));
          visitStmt(c.block, inner, inLoop);
        }
        break;
      default: // UncheckedBlock (deliberately not entered) and simple statements
    }
  };

  const visitBlock = (block, scope, inLoop) => {
    const local = scope.slice();
    for (const st of block.statements || []) {
      const r = parseSrc(st.src);
      points.push({ stmt: st, at: r.start, end: r.end, vars: local.slice(), inLoop });
      visitStmt(st, local, inLoop);
      if (st.nodeType === 'VariableDeclarationStatement') addDecls(st, local); // visible AFTER the statement
    }
  };

  visitBlock(fn.body, base, false);
  return { points: allowLoops ? points : points.filter((p) => !p.inLoop) };
}

const PSEUDO = [{ expr256: 'block.number' }, { expr256: 'block.timestamp' }];

/**
 * Turns the visible variables into a pool we may READ (any uintN) and WRITE (uint256 only, used in dead code).
 * Shadowing: later (inner) declarations win; if the winner isn't a uint it is dropped.
 */
function makePool(vars, mutability, rng) {
  const byName = new Map();
  for (const v of vars) byName.set(v.name, v);
  const real = [...byName.values()].filter((v) => v.isUint);
  const writable = real.filter((v) => v.isU256);
  const pseudo = mutability === 'pure' ? [] : PSEUDO; // block.* is not allowed in pure functions
  return {
    writable,
    hasVars: () => real.length + pseudo.length > 0,
    /** returns a uint256-typed expression string, or null if nothing is readable */
    pick() {
      const usePseudo = pseudo.length > 0 && (real.length === 0 || rng() < 0.15);
      const arr = usePseudo ? pseudo : real;
      return arr.length ? arr[Math.floor(rng() * arr.length)].expr256 : null;
    },
  };
}

module.exports = { analyzeFunction, makePool, varInfo };