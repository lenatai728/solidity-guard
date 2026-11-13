'use strict';
const fs = require('fs');
const path = require('path');
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { obfuscate } = require('../src/pipeline');
const { compileFull } = require('../src/compiler');
const { makeCtx } = require('./helpers/harness');
const { runVoting, runEscrow, VOTING_PLANS, ESCROW_PLANS } = require('./helpers/contract-plans');

// every plan gets a fresh deployment
async function runAll(name, source) {
  const compiled = compileFull(source).contracts[name];
  const plans = name === 'Voting' ? VOTING_PLANS : ESCROW_PLANS;
  const runner = name === 'Voting' ? runVoting : runEscrow;
  const out = {};
  for (const p of plans) out[p.id] = await runner(await makeCtx(ethers, compiled), p);
  return out;
}

const VARIANTS = [
  { id: 'V3 default (seed 1337)', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 1337 },
  { id: 'V3 xor, seed 7, density high', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 7, density: 'high', encode: 'xor' },
  { id: 'V3 xor, seed 99, density low', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 99, density: 'low', encode: 'xor' },
  { id: 'flatten only (xor)', steps: ['flatten'], seed: 3, encode: 'xor' },
];

const MUST_FLATTEN = {
  Voting: ['addCandidate', 'registerVoter', 'registerMany', 'openVoting', 'vote', 'closeVoting', '_leader', 'outcome'],
  Escrow: ['assign', 'fund', 'dispute', 'release', 'refund', 'withdraw', 'quoteFee'],
};

describe('Voting and Escrow: all plans, extra seeds and options', function () {
  this.timeout(600000);

  for (const name of ['Voting', 'Escrow']) {
    describe(name, function () {
      let original;
      let baseline;
      before(async function () {
        original = fs.readFileSync(path.join(__dirname, '..', 'contracts', 'original', `${name}.sol`), 'utf8');
        baseline = await runAll(name, original);
      });

      it('V0 baseline is non-trivial (reverts and events appear in the traces)', function () {
        const steps = Object.values(baseline).flat();
        expect(steps.some((s) => s.ok === false), 'no reverting step').to.equal(true);
        expect(steps.some((s) => s.events && s.events.length > 0), 'no event step').to.equal(true);
        expect(steps.length).to.be.greaterThan(100);
      });

      for (const v of VARIANTS) {
        it(`${v.id}: compiles, keeps the ABI, behaves identically on every plan`, async function () {
          const opts = { steps: v.steps, seed: v.seed };
          if (v.density) opts.density = v.density;
          if (v.encode) opts.flattenEncode = v.encode;
          const { source, report } = obfuscate(original, opts);
          expect(report.abi).to.equal('compatible');

          const notes = [];
          for (const s of report.steps) {
            for (const k of s.skipped || []) {
              expect(k.reason, `${s.name}: internal error in ${k.name}`).to.not.match(/internal error/);
              if (/rolled back/.test(k.reason)) notes.push(`${s.name} ${k.name}: ${k.reason}`);
            }
          }
          if (notes.length) console.log(`      [${name} / ${v.id}] safe rollbacks:\n        ${notes.join('\n        ')}`);

          for (const s of report.steps.filter((x) => x.name === 'insert' || x.name === 'opaque')) {
            expect(s.insertedStatements, `${s.name} inserted nothing`).to.be.greaterThan(0);
            if (name === 'Escrow') {
              expect(s.skipped.some((k) => /codeSize/.test(k.name) && /assembly/.test(k.reason)),
                `${s.name} should report codeSize as skipped (assembly)`).to.equal(true);
            }
          }

          const flat = report.steps.find((x) => x.name === 'flatten');
          if (flat) {
            const done = flat.flattened.map((f) => f.name);
            for (const fnName of MUST_FLATTEN[name]) {
              const why = (flat.skipped.find((k) => k.name === `${name}.${fnName}`) || {}).reason;
              expect(done, `${name}.${fnName} should be flattened (skip reason: ${why})`).to.include(`${name}.${fnName}`);
            }
            if (name === 'Escrow') {
              const why = (flat.skipped.find((k) => k.name === 'Escrow.codeSize') || {}).reason || '';
              expect(why).to.match(/assembly/);
            }
            console.log(`      [${name} / ${v.id}] flattened ${done.length} functions, skipped ${flat.skipped.length}`);
          }
          if (name === 'Escrow') expect(source).to.match(/assembly\s*\{[^}]*extcodesize/);

          expect(await runAll(name, source)).to.deep.equal(baseline);
        });
      }
    });
  }
});