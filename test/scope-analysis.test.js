'use strict';
const { expect } = require('chai');
const { compileAst } = require('../src/compiler');
const { findFunctions } = require('../src/utils/function-transform');
const { analyzeFunction, makePool } = require('../src/utils/scope-analysis');

const FIX = `// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract S {
    function f(uint8 a, address b) public pure returns (uint256 r) {
        uint256 x = a;
        { address x2 = b; uint256 y = x; r = y; }
        unchecked { r += 1; }
        for (uint256 i = 0; i < 3; i++) { r += i; }
    }
    function g(uint256 q) public pure returns (uint256 z) {
        assembly { z := q }
    }
}`;

describe('scope analysis', function () {
  const fns = findFunctions(compileAst(FIX));
  const f = fns.find((x) => x.node.name === 'f').node;
  const g = fns.find((x) => x.node.name === 'g').node;

  it('finds 8 points (4 top level + 3 in the inner block + 1 in the loop body); none inside unchecked', function () {
    const { points } = analyzeFunction(f);
    expect(points).to.have.length(8);
    expect(analyzeFunction(f, { allowLoops: false }).points).to.have.length(7);
  });

  it('only exposes variables declared before the point', function () {
    const { points } = analyzeFunction(f);
    const first = points[0].vars.map((v) => v.name);
    expect(first).to.deep.equal(['a', 'b', 'r']);
    const atAssign = points.find((p) => p.stmt.nodeType === 'ExpressionStatement' && p.vars.some((v) => v.name === 'y'));
    const names = atAssign.vars.map((v) => v.name);
    expect(names).to.include.members(['a', 'b', 'r', 'x', 'x2', 'y']);
    expect(atAssign.vars.find((v) => v.name === 'x2').isUint).to.equal(false); // address is not readable
  });

  it('loop counter is visible inside the loop body and flagged inLoop', function () {
    const { points } = analyzeFunction(f);
    const inLoop = points.filter((p) => p.inLoop);
    expect(inLoop).to.have.length(1);
    expect(inLoop[0].vars.map((v) => v.name)).to.include('i');
  });

  it('rejects functions with inline assembly', function () {
    expect(analyzeFunction(g).reject).to.match(/assembly/);
  });

  it('pool excludes block.* for pure functions and non-uint types', function () {
    const { points } = analyzeFunction(f);
    const rng = () => 0.5;
    const pure = makePool(points[0].vars, 'pure', rng);
    expect(pure.pick()).to.match(/^(a|uint256\(a\)|r)$/);
    expect(pure.writable.map((v) => v.name)).to.deep.equal(['r']);
  });
});