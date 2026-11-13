'use strict';
const fs = require('fs');
const path = require('path');
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { obfuscate } = require('../src/pipeline');
const { compileFull } = require('../src/compiler');
const { makeCtx } = require('./helpers/harness');

const ETH = (s) => ethers.parseEther(s);
const b32 = (s) => ethers.encodeBytes32String(s);

// ------------------------------------------------------------------ Voting
async function runVoting(compiled, { votes, full }) {
  const [owner, ...others] = await ethers.getSigners();
  const voters = others.slice(0, 4);
  const extra = others.slice(4, 6).map((s) => s.address);
  const outsider = others[10];
  const { c, attempt } = await makeCtx(ethers, compiled);
  expect(await c.owner(), 'harness must deploy from the first signer').to.equal(owner.address);

  const t = [];
  const run = async (label, fn) => { t.push(await attempt(label, fn)); };
  const as = (s) => c.connect(s);

  await run('outcome before end', () => c.outcome());
  if (full) {
    await run('winner too early', () => as(outsider).winner());
    await run('addCandidate by non-owner', () => as(voters[0]).addCandidate(b32('Zed')));
    await run('closeVoting before open', () => c.closeVoting());
  }

  await run('add Ada', () => c.addCandidate(b32('Ada')));
  if (full) await run('open with one candidate', () => c.openVoting());
  await run('add Bob', () => c.addCandidate(b32('Bob')));
  await run('add Cy', () => c.addCandidate(b32('Cy')));
  if (full) {
    for (const n of ['Dee', 'Eve', 'Fay', 'Gus', 'Hal']) await run(`add ${n}`, () => c.addCandidate(b32(n)));
    await run('add ninth candidate', () => c.addCandidate(b32('Ivy')));
  }

  await run('register voter 0', () => c.registerVoter(voters[0].address));
  await run('register many 1..3', () => c.registerMany(voters.slice(1).map((v) => v.address)));
  if (full) {
    await run('register by non-owner', () => as(outsider).registerVoter(outsider.address));
    await run('register duplicate', () => c.registerVoter(voters[0].address));
    await run('registerMany with a duplicate (atomic)', () => c.registerMany([extra[0], voters[1].address]));
    await run('extra[0] still unregistered', () => c.isRegistered(extra[0]));
    await run('vote before open', () => as(voters[0]).vote(0));
  }
  await run('register many extra', () => c.registerMany(extra));

  await run('open voting', () => c.openVoting());
  if (full) {
    await run('add candidate after open', () => c.addCandidate(b32('Late')));
    await run('open twice', () => c.openVoting());
    await run('vote by outsider', () => as(outsider).vote(0));
    await run('vote unknown candidate', () => as(voters[0]).vote(99));
  }
  for (let i = 0; i < votes.length; i++) {
    await run(`voter ${i} votes ${votes[i]}`, () => as(voters[i]).vote(votes[i]));
  }
  if (full) {
    if (votes.length > 0) await run('double vote', () => as(voters[0]).vote(1));
    await run('winner while open', () => c.winner());
    await run('close by non-owner', () => as(voters[0]).closeVoting());
  }
  await run('close voting', () => c.closeVoting());
  if (full) {
    await run('vote after close', () => as(voters[3]).vote(0));
    await run('close twice', () => c.closeVoting());
    await run('register after finish', () => c.registerVoter(outsider.address));
  }

  await run('winner', () => c.winner());
  await run('outcome', () => c.outcome());
  await run('turnout', () => c.turnout());
  const n = Number(await c.candidateCount());
  for (let id = 0; id <= n; id++) {
    await run(`tallyOf ${id}`, () => c.tallyOf(id));
    await run(`candidateName ${id}`, () => c.candidateName(id));
  }
  for (let i = 0; i < voters.length; i++) await run(`hasVoted ${i}`, () => c.hasVoted(voters[i].address));
  await run('isRegistered outsider', () => c.isRegistered(outsider.address));
  t.push({
    totalVotes: (await c.totalVotes()).toString(),
    registeredCount: (await c.registeredCount()).toString(),
    open: await c.votingOpen(),
    finished: await c.finished(),
  });
  return t;
}

const VOTING_PLANS = [
  { id: 'full lifecycle, plurality', votes: [0, 0, 1, 2], full: true },
  { id: 'tie', votes: [0, 1], full: false },
  { id: 'majority', votes: [1, 1, 1, 0], full: false },
  { id: 'no votes', votes: [], full: false },
];

// ------------------------------------------------------------------ Escrow
async function runEscrow(compiled, { amount, flow, full }) {
  const [buyer, seller, arbiter, stranger] = await ethers.getSigners();
  const { c, attempt } = await makeCtx(ethers, compiled);
  expect(await c.buyer(), 'harness must deploy from the first signer').to.equal(buyer.address);

  const t = [];
  const run = async (label, fn) => { t.push(await attempt(label, fn)); };
  const as = (s) => c.connect(s);
  const snapshot = async (label) => {
    t.push({
      label,
      contract: (await ethers.provider.getBalance(c.target)).toString(),
      owed: (await Promise.all([buyer, seller, arbiter, stranger].map((s) => c.owed(s.address)))).map(String),
      state: (await c.state()).toString(),
      amount: (await c.amount()).toString(),
    });
  };

  if (full) {
    for (const v of [0n, 1n, 2000n, 2001n, 20000n, 999999999999999999n, ETH('1'), ETH('10') - 1n, ETH('10'),
      ETH('100') - 1n, ETH('100'), 2n ** 250n]) {
      await run(`quoteFee ${v}`, () => c.quoteFee(v));
    }
    await run('codeSize of an EOA', () => c.codeSize(arbiter.address));
    await run('fund before parties', () => c.fund({ value: amount }));
    await run('assign by stranger', () => as(stranger).assign(seller.address, arbiter.address));
    await run('assign zero seller', () => c.assign(ethers.ZeroAddress, arbiter.address));
    await run('assign buyer as seller', () => c.assign(buyer.address, arbiter.address));
    await run('assign same seller and arbiter', () => c.assign(seller.address, seller.address));
    await run('confirm before fund', () => c.confirmDelivery());
    await run('release too early', () => c.release());
    await run('refund too early', () => c.refund());
    await run('dispute too early', () => c.dispute());
    await run('dispute by stranger', () => as(stranger).dispute());
  }

  await run('assign', () => c.assign(seller.address, arbiter.address));
  if (full) {
    await run('fund by seller', () => as(seller).fund({ value: amount }));
    await run('fund zero', () => c.fund({ value: 0 }));
  }
  await run('fund', () => c.fund({ value: amount }));
  await snapshot('after fund');
  if (full) {
    await run('fund twice', () => c.fund({ value: amount }));
    await run('assign after fund', () => c.assign(seller.address, arbiter.address));
  }

  switch (flow) {
    case 'release':
      if (full) {
        await run('confirm by seller', () => as(seller).confirmDelivery());
        await run('refund by buyer', () => c.refund());
        await run('release while funded', () => c.release());
      }
      await run('confirm', () => c.confirmDelivery());
      if (full) {
        await run('confirm twice', () => c.confirmDelivery());
        await run('release by seller', () => as(seller).release());
        await run('release by stranger', () => as(stranger).release());
        await run('dispute by stranger (delivered)', () => as(stranger).dispute());
      }
      await run('release by buyer', () => c.release());
      break;
    case 'arbiterRelease':
      await run('confirm', () => c.confirmDelivery());
      await run('release by arbiter', () => as(arbiter).release());
      break;
    case 'sellerRefund':
      await run('refund by buyer', () => c.refund());
      await run('refund by seller', () => as(seller).refund());
      break;
    case 'disputeRefund':
      await run('dispute by buyer', () => c.dispute());
      await run('refund by buyer (disputed)', () => c.refund());
      await run('release by seller (disputed)', () => as(seller).release());
      await run('confirm while disputed', () => c.confirmDelivery());
      await run('refund by arbiter', () => as(arbiter).refund());
      break;
    case 'disputeRelease':
      await run('confirm', () => c.confirmDelivery());
      await run('dispute by seller', () => as(seller).dispute());
      await run('release by arbiter (disputed)', () => as(arbiter).release());
      break;
    default:
      throw new Error(`unknown flow ${flow}`);
  }

  await snapshot('after settlement');
  await run('release again', () => c.release());
  await run('refund again', () => c.refund());
  await run('dispute again', () => c.dispute());

  await run('withdraw seller', () => as(seller).withdraw());
  await run('withdraw seller again', () => as(seller).withdraw());
  await run('withdraw buyer', () => c.withdraw());
  await run('withdraw arbiter', () => as(arbiter).withdraw());
  await run('withdraw stranger', () => as(stranger).withdraw());
  await snapshot('after withdrawals');
  return t;
}

const ESCROW_PLANS = [
  { id: 'buyer releases (2% tier)', amount: ETH('5'), flow: 'release', full: true },
  { id: 'arbiter releases (3% tier)', amount: ETH('0.5'), flow: 'arbiterRelease', full: false },
  { id: 'seller refunds (0.5% tier)', amount: ETH('150'), flow: 'sellerRefund', full: false },
  { id: 'dispute, arbiter refunds (1% tier)', amount: ETH('50'), flow: 'disputeRefund', full: false },
  { id: 'dispute, arbiter releases (minimum fee)', amount: 20000n, flow: 'disputeRelease', full: false },
];

// ------------------------------------------------------------------ driver
async function runAll(name, source) {
  const compiled = compileFull(source).contracts[name];
  const out = {};
  if (name === 'Voting') for (const p of VOTING_PLANS) out[p.id] = await runVoting(compiled, p);
  else for (const p of ESCROW_PLANS) out[p.id] = await runEscrow(compiled, p);
  return out;
}

const VARIANTS = [
  { id: 'V1 rename', steps: ['rename'], seed: 1337 },
  { id: 'V2 insert+opaque+rename', steps: ['insert', 'opaque', 'rename'], seed: 1337 },
  { id: 'V3 flatten+insert+opaque+rename', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 1337 },
  { id: 'V3 xor, seed 7, density high', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 7, density: 'high', encode: 'xor' },
  { id: 'V3 xor, seed 99, density low', steps: ['flatten', 'insert', 'opaque', 'rename'], seed: 99, density: 'low', encode: 'xor' },
  { id: 'flatten only (xor)', steps: ['flatten'], seed: 3, encode: 'xor' },
];

const MUST_FLATTEN = {
  Voting: ['addCandidate', 'registerVoter', 'registerMany', 'openVoting', 'vote', 'closeVoting', '_leader', 'outcome'],
  Escrow: ['assign', 'fund', 'dispute', 'release', 'refund', 'withdraw', 'quoteFee'],
};

describe('Voting and Escrow: all variants behave like the original', function () {
  this.timeout(600000);

  for (const name of ['Voting', 'Escrow']) {
    describe(name, function () {
      let original;
      let baseline;
      before(async function () {
        original = fs.readFileSync(path.join(__dirname, '..', 'contracts', 'original', `${name}.sol`), 'utf8');
        baseline = await runAll(name, original);
      });

      it('V0 baseline is non-trivial (reverts and events appear in the trace)', function () {
        const text = JSON.stringify(baseline);
        // If this fails only because attempt() formats errors/events differently, delete this assertion.
        expect(text).to.match(/NotOwner|NotBuyer/);
        expect(text).to.match(/VoteCast|PaymentReleased/);
        expect(text.length).to.be.greaterThan(5000);
      });

      for (const v of VARIANTS) {
        it(`${v.id}: compiles, keeps the ABI, behaves identically`, async function () {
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