'use strict';
// Scenario plans for Voting and Escrow. Each runner takes a ctx from makeCtx
// ({ c, signers, provider, attempt, norm }) and returns a trace array.
const { ethers } = require('hardhat');

const ETH = (s) => ethers.parseEther(s);
const b32 = (s) => ethers.encodeBytes32String(s);

// ------------------------------------------------------------------ Voting
async function runVoting(ctx, { votes, full }) {
  const { c, attempt, signers } = ctx;
  if (signers.length < 12) throw new Error('Voting scenario needs at least 12 signers');
  const [owner, ...others] = signers;
  const voters = others.slice(0, 4);
  const extra = others.slice(4, 6).map((s) => s.address);
  const outsider = others[10];
  if ((await c.owner()) !== owner.address) throw new Error('harness must deploy from signers[0]');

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
    snap: 'final',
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
async function runEscrow(ctx, { amount, flow, full }) {
  const { c, attempt, signers } = ctx;
  const [buyer, seller, arbiter, stranger] = signers;
  if ((await c.buyer()) !== buyer.address) throw new Error('harness must deploy from signers[0]');

  const t = [];
  const run = async (label, fn) => { t.push(await attempt(label, fn)); };
  const as = (s) => c.connect(s);
  const snapshot = async (label) => {
    t.push({
      snap: label,
      contract: (await ctx.provider.getBalance(c.target)).toString(),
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

module.exports = { runVoting, runEscrow, VOTING_PLANS, ESCROW_PLANS };