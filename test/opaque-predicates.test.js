'use strict';
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { compileFull } = require('../src/compiler');
const { PREDICATES } = require('../src/utils/predicates');
const { mulberry32 } = require('../src/utils/name-generator');

const MAX = (1n << 256n) - 1n;
const EDGE = [0n, 1n, 2n, 3n, 7n, (1n << 16n) - 1n, 1n << 16n, (1n << 32n) - 1n, 1n << 32n,
  (1n << 64n) - 1n, 1n << 64n, (1n << 128n) - 1n, 1n << 128n, 1n << 255n, MAX - 1n, MAX];

function randomPairs(n) {
  const rng = mulberry32(2024);
  const r256 = () => { let v = 0n; for (let i = 0; i < 8; i++) v = (v << 32n) | BigInt(Math.floor(rng() * 2 ** 32)); return v; };
  return Array.from({ length: n }, () => [r256(), r256()]);
}

function buildContract() {
  const names = [];
  let src = '// SPDX-License-Identifier: MIT\npragma solidity ^0.8.20;\ncontract P {\n';
  for (const def of PREDICATES) {
    def.params.forEach((p, k) => {
      const name = `f_${def.id.replace(/-/g, '_')}_${k}`;
      const expr = def.build('a', 'b', p);
      const body = def.unchecked ? `bool r; unchecked { r = ${expr}; } return r;` : `return ${expr};`;
      src += `  function ${name}(uint256 a, uint256 b) public pure returns (bool) { ${body} }\n`;
      names.push(name);
    });
  }
  return { src: src + '}\n', names };
}

describe('opaque predicate library (executed on the EVM)', function () {
  it('every predicate is true and never reverts for edge-case and random 256-bit inputs', async function () {
    const { src, names } = buildContract();
    const art = compileFull(src).contracts.P;
    const [signer] = await ethers.getSigners();
    const f = new ethers.ContractFactory(art.abi, '0x' + art.evm.bytecode.object, signer);
    const c = await f.deploy();
    await c.waitForDeployment();

    const pairs = [];
    for (const a of EDGE) for (const b of EDGE) pairs.push([a, b]);
    pairs.push(...randomPairs(30));

    for (const name of names) {
      for (const [a, b] of pairs) {
        let v;
        try { v = await c[name](a, b); } catch (e) { throw new Error(`${name}(${a}, ${b}) reverted: ${e.message}`); }
        if (v !== true) throw new Error(`${name}(${a}, ${b}) returned ${v}`);
      }
    }
    expect(names.length).to.be.greaterThan(20);
  });
});