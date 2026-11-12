'use strict';
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { obfuscate } = require('../src/pipeline');
const { compileFull } = require('../src/compiler');
const { makeCtx } = require('./helpers/harness');

const FIXTURE = `// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Flat {
    struct Item { uint256 a; uint256 b; }
    event Reset(uint256 v);
    Item[] public items;
    uint256 public total;
    uint256 internal shadow = 3;

    function add(uint256 a, uint256 b) public {
        require(a < 1000, "big");
        items.push(Item(a, b));
        total += a;
    }
    function branches(uint256 x) public pure returns (uint256) {
        if (x < 10) { return x + 1; }
        else if (x < 100) { uint256 y = x * 2; return y; }
        else { uint256 y = x / 2; if (y > 1000) { return y - 1000; } }
        return 7;
    }
    function loops(uint256 n) public pure returns (uint256 acc) {
        for (uint256 i = 0; i < n; i++) {
            if (i % 3 == 0) { continue; }
            if (i > 50) { break; }
            acc += i;
        }
        uint256 j = 0;
        while (j < n) { j += 2; acc += 1; }
        uint256 k = n % 5;
        do { acc += 3; k++; } while (k < 5);
        for (uint256 i = 0; i < 3; i++) { acc += i; }
    }
    function uninit(uint256 n) public pure returns (uint256 r) {
        for (uint256 i = 0; i < n; i++) {
            uint256 t;
            if (i % 2 == 1) { t = i; }
            r += t;
        }
    }
    function shadowState(uint256 x) public view returns (uint256) {
        uint256 base = shadow + x;
        if (x > 5) {
            uint256 shadow = x * 2;
            return shadow + base;
        }
        return shadow + base;
    }
    function find(uint256 target) public view returns (int256) {
        for (uint256 i = 0; i < items.length; i++) {
            if (items[i].a == target) { return int256(i); }
        }
        return -1;
    }
    function wrap(uint256 x) public pure returns (uint256) {
        uint256 r = x;
        if (x > 5) { unchecked { uint256 z = x * 3; r = z * 2; } } else { r = 1; }
        return r;
    }
    function guarded(uint256 v) public returns (uint256) {
        require(v != 13, "unlucky");
        total += v;
        if (total > 100) { total = 0; emit Reset(total); }
        return total;
    }
    function longLine(uint256 x) public pure returns (uint256) {
        uint256 a = x % 1000;
        uint256 b = a * 2;
        uint256 c = b + a;
        uint256 d = c * c;
        uint256 e = d - a;
        uint256 f = e % 97;
        return f + a;
    }
    function ext(uint256 x) external pure returns (uint256) { return x + 1; }
    function tryIt(uint256 x) public view returns (uint256 r) {
        try this.ext(x) returns (uint256 y) { r = y; } catch { r = 0; }
    }
    function viaAsm(uint256 x) public pure returns (uint256 r) {
        assembly { r := add(x, 1) }
    }
    function two(uint256 x) internal pure returns (uint256, uint256) { return (x, x / 2); }
    function pairMax(uint256 x) public pure returns (uint256) {
        (uint256 a, uint256 b) = two(x);
        if (a > b) { return a; }
        return b;
    }
    function storagePtr(uint256 i) public view returns (uint256) {
        if (i >= items.length) { return 0; }
        Item storage it = items[i];
        if (it.a > it.b) { return it.a; }
        return it.b;
    }
}`;

async function trace(src) {
  const { c, attempt } = await makeCtx(ethers, compileFull(src).contracts.Flat);
  const t = [];
  for (const x of [0, 5, 9, 10, 11, 99, 100, 101, 1999, 2000, 2001, 2002, 5000]) t.push(await attempt(`branches ${x}`, () => c.branches(x)));
  for (const n of [0, 1, 2, 3, 4, 5, 7, 12, 30, 60, 100]) t.push(await attempt(`loops ${n}`, () => c.loops(n)));
  for (const n of [0, 1, 2, 5, 8]) t.push(await attempt(`uninit ${n}`, () => c.uninit(n)));
  for (const x of [0, 5, 6, 100]) t.push(await attempt(`shadowState ${x}`, () => c.shadowState(x)));
  for (const x of [0n, 5n, 6n, 2n ** 255n, 2n ** 256n - 1n]) t.push(await attempt(`wrap ${x}`, () => c.wrap(x)));
  for (const x of [0, 1, 7, 999, 1000, 123456]) t.push(await attempt(`longLine ${x}`, () => c.longLine(x)));
  for (const x of [0, 1, 2, 40]) t.push(await attempt(`tryIt ${x}`, () => c.tryIt(x)));
  for (const x of [0, 9]) t.push(await attempt(`viaAsm ${x}`, () => c.viaAsm(x)));
  for (const x of [0, 1, 10]) t.push(await attempt(`pairMax ${x}`, () => c.pairMax(x)));

  t.push(await attempt('find (empty)', () => c.find(5)));
  t.push(await attempt('storagePtr (empty)', () => c.storagePtr(0)));
  for (const [a, b] of [[5, 9], [7, 2], [900, 1], [2000, 1]]) t.push(await attempt(`add ${a},${b}`, () => c.add(a, b)));
  for (const x of [5, 7, 900, 1]) t.push(await attempt(`find ${x}`, () => c.find(x)));
  for (const i of [0, 1, 2, 3]) t.push(await attempt(`storagePtr ${i}`, () => c.storagePtr(i)));
  for (const v of [5, 13, 60, 70, 3]) t.push(await attempt(`guarded ${v}`, () => c.guarded(v)));
  t.push({ total: (await c.total()).toString() });
  return t;
}

describe('Control-flow flattening (fixture contract)', function () {
  let baseline;
  before(async function () { baseline = await trace(FIXTURE); });

  const cases = [
    { steps: ['flatten'], seed: 1, enc: 'none' },
    { steps: ['flatten'], seed: 2, enc: 'xor' },
    { steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 4, enc: 'xor' },
  ];

  for (const { steps, seed, enc } of cases) {
    it(`${steps.join('+')} (seed ${seed}, encode ${enc}) compiles, keeps the ABI and behaves identically`, async function () {
      const { source, report } = obfuscate(FIXTURE, { steps, seed, flattenEncode: enc });
      expect(report.abi).to.equal('compatible');

      const step = report.steps.find((x) => x.name === 'flatten');
      expect(step, 'flatten step missing from report').to.not.equal(undefined);

      const rolled = step.skipped.filter((k) => /rolled back|internal error/.test(k.reason));
      expect(rolled, `rolled back: ${JSON.stringify(rolled)}`).to.have.length(0);

      const done = step.flattened.map((f) => f.name);
      for (const n of ['branches', 'loops', 'uninit', 'shadowState', 'find', 'wrap', 'guarded', 'longLine']) {
        expect(done, `Flat.${n} should be flattened`).to.include(`Flat.${n}`);
      }
      const why = (n) => (step.skipped.find((k) => k.name === `Flat.${n}`) || {}).reason || '';
      expect(why('tryIt')).to.match(/try\/catch/);
      expect(why('viaAsm')).to.match(/assembly/);
      expect(why('pairMax')).to.match(/tuple/);
      expect(why('storagePtr')).to.match(/storage/);
      expect(why('two')).to.match(/nothing to flatten/);

      expect(source).to.match(/while \(true\)/);
      if (enc === 'xor') expect(source).to.match(/\^\s*0x[0-9a-f]+/);
      else expect(source).to.not.match(/\^\s*0x/);
      if (!steps.includes('rename')) expect(source).to.include('assembly { r := add(x, 1) }');

      expect(await trace(source)).to.deep.equal(baseline);
    });
  }

  it('is deterministic for a fixed seed and differs between seeds', function () {
    const a = obfuscate(FIXTURE, { steps: ['flatten'], seed: 5 }).source;
    const b = obfuscate(FIXTURE, { steps: ['flatten'], seed: 5 }).source;
    const c = obfuscate(FIXTURE, { steps: ['flatten'], seed: 6 }).source;
    expect(a).to.equal(b);
    expect(a).to.not.equal(c);
  });
});