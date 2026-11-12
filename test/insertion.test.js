'use strict';
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { obfuscate } = require('../src/pipeline');
const { compileFull } = require('../src/compiler');
const { makeCtx } = require('./helpers/harness');

const FIXTURE = `// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Calc {
    uint256 public total;
    function small(uint8 a, uint8 b) public pure returns (uint256) {
        uint256 r = uint256(a) * b;
        if (r > 100) { r = r - 100; } else { r = r + 7; }
        return r;
    }
    function loopSum(uint256 n) public pure returns (uint256) {
        uint256 s;
        for (uint256 i = 0; i < n; i++) {
            if (i % 2 == 0) { s += i; } else { s += 2 * i; }
        }
        return s;
    }
    function wrapSafe(uint256 x) public pure returns (uint256) {
        unchecked { x = x * 3; }
        return x;
    }
    function noVars() public view returns (bool) {
        return total == 0;
    }
    function store(uint256 v) public {
        total += v;
        require(v < 1000, "too big");
    }
    function viaAssembly(uint256 x) public pure returns (uint256 r) {
        assembly { r := add(x, 1) }
    }
}`;

async function trace(src) {
  const { c, attempt } = await makeCtx(ethers, compileFull(src).contracts.Calc);
  const t = [];
  for (const a of [0, 51, 102, 153, 204, 255]) {
    for (const b of [0, 85, 170, 255]) t.push(await attempt(`small ${a},${b}`, () => c.small(a, b)));
  }
  for (let n = 0; n <= 12; n++) t.push(await attempt(`loopSum ${n}`, () => c.loopSum(n)));
  for (const x of [0n, 1n, 2n ** 255n, 2n ** 256n - 1n]) t.push(await attempt(`wrapSafe ${x}`, () => c.wrapSafe(x)));
  for (const x of [0n, 41n, 2n ** 256n - 2n]) t.push(await attempt(`viaAssembly ${x}`, () => c.viaAssembly(x)));
  t.push(await attempt('noVars', () => c.noVars()));
  t.push(await attempt('store 5', () => c.store(5)));
  t.push(await attempt('store 2000 (reverts)', () => c.store(2000)));
  t.push(await attempt('noVars after', () => c.noVars()));
  t.push({ total: (await c.total()).toString() });
  return t;
}

describe('Instruction insertion and opaque predicates (fixture contract)', function () {
  let baseline;
  before(async function () { baseline = await trace(FIXTURE); });

  const cases = [
    { steps: ['insert'], seed: 1 },
    { steps: ['opaque'], seed: 1 },
    { steps: ['insert', 'opaque'], seed: 2 },
    { steps: ['insert', 'opaque', 'rename'], seed: 3 },
  ];

  for (const { steps, seed } of cases) {
    it(`${steps.join('+')} (seed ${seed}) compiles, keeps the ABI and behaves identically`, async function () {
      const { source, report } = obfuscate(FIXTURE, { steps, seed, density: 'high' });
      expect(report.abi).to.equal('compatible');

      for (const s of report.steps.filter((x) => x.name === 'insert' || x.name === 'opaque')) {
        expect(s.insertedStatements, `${s.name} inserted nothing`).to.be.greaterThan(0);
        const rolled = s.skipped.filter((k) => /rolled back/.test(k.reason));
        expect(rolled, `rolled back: ${JSON.stringify(rolled)}`).to.have.length(0);
        expect(s.skipped.some((k) => /viaAssembly/.test(k.name) && /assembly/.test(k.reason))).to.equal(true);
      }
      expect(source).to.include('assembly { r := add(x, 1) }'); // assembly function left untouched

      expect(await trace(source)).to.deep.equal(baseline);
    });
  }

  it('is deterministic for a fixed seed and differs between seeds', function () {
    const a = obfuscate(FIXTURE, { steps: ['insert', 'opaque'], seed: 5, density: 'high' }).source;
    const b = obfuscate(FIXTURE, { steps: ['insert', 'opaque'], seed: 5, density: 'high' }).source;
    const c = obfuscate(FIXTURE, { steps: ['insert', 'opaque'], seed: 6, density: 'high' }).source;
    expect(a).to.equal(b);
    expect(a).to.not.equal(c);
  });
});