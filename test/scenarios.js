'use strict';
const { ethers } = require('hardhat');
const { runVoting, runEscrow, VOTING_PLANS, ESCROW_PLANS } = require('./helpers/contract-plans');
const E = (x) => ethers.parseEther(String(x));

module.exports = {
  SimpleBank: async ({ c, signers: [owner, alice, bob], provider, attempt, norm }) => {
    const t = [];
    const addr = await c.getAddress();
    const snap = async (label) => t.push({
      snap: label,
      alice: norm(await c.balanceOf(alice.address)),
      bob: norm(await c.balanceOf(bob.address)),
      fees: norm(await c.totalFees()),
      bank: norm(await c.bankBalance()),
      eth: norm(await provider.getBalance(addr)),
      owner: await c.owner(),
    });

    t.push(await attempt('deposit 0 (reverts)', () => c.connect(alice).deposit({ value: 0 })));
    t.push(await attempt('alice deposits 3', () => c.connect(alice).deposit({ value: E(3) })));
    t.push(await attempt('bob deposits 0.5', () => c.connect(bob).deposit({ value: E(0.5) })));
    await snap('after deposits');

    t.push(await attempt('alice withdraws 4 (reverts)', () => c.connect(alice).withdraw(E(4))));
    t.push(await attempt('alice withdraws 1 (tier 2)', () => c.connect(alice).withdraw(E(1))));
    t.push(await attempt('bob withdraws 0.5 (tier 3)', () => c.connect(bob).withdraw(E(0.5))));
    await snap('after withdrawals');

    t.push(await attempt('bob collectFees (reverts)', () => c.connect(bob).collectFees()));
    t.push(await attempt('owner collectFees', () => c.connect(owner).collectFees()));
    await snap('after collect');

    for (const amt of [0n, 1n, E(0.99), E(1), E(9.99), E(10), E(100)]) {
      t.push(await attempt(`quoteFee ${amt}`, () => c.quoteFee(amt)));
    }
    return t;
  },

  // full-coverage single-deployment scenarios; the other plans run in contracts.test.js
  Voting: (ctx) => runVoting(ctx, VOTING_PLANS[0]),
  Escrow: (ctx) => runEscrow(ctx, ESCROW_PLANS[0]),
};