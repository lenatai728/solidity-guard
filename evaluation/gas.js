'use strict';
const fs = require('fs');
const path = require('path');
const { ethers, network } = require('hardhat');
const cfg = require('../evaluation/config');

const E = (x) => ethers.parseEther(String(x));
const b32 = (s) => ethers.encodeBytes32String(s);

const PLANS = {
  SimpleBank: ([owner, alice, bob]) => [
    { fn: 'deposit', from: alice, value: E(3) },
    { fn: 'deposit', from: bob, value: E(0.5) },
    { fn: 'quoteFee', args: [E(0.5)] },
    { fn: 'quoteFee', args: [E(5)] },
    { fn: 'quoteFee', args: [E(50)] },
    { fn: 'withdraw', from: alice, args: [E(1)] },
    { fn: 'withdraw', from: bob, args: [E(0.5)] },
    { fn: 'balanceOf', args: [alice.address] },
    { fn: 'bankBalance' },
    { fn: 'collectFees', from: owner },
  ],
  Voting: ([, v0, v1, v2, v3]) => [
    { fn: 'addCandidate', args: [b32('Ada')] },
    { fn: 'addCandidate', args: [b32('Bob')] },
    { fn: 'addCandidate', args: [b32('Cy')] },
    { fn: 'registerVoter', args: [v0.address] },
    { fn: 'registerMany', args: [[v1.address, v2.address, v3.address]] },
    { fn: 'openVoting' },
    { fn: 'vote', from: v0, args: [0] },
    { fn: 'vote', from: v1, args: [0] },
    { fn: 'vote', from: v2, args: [1] },
    { fn: 'vote', from: v3, args: [2] },
    { fn: 'closeVoting' },
    { fn: 'winner' },
    { fn: 'outcome' },
    { fn: 'turnout' },
    { fn: 'tallyOf', args: [0] },
    { fn: 'candidateName', args: [0] },
    { fn: 'hasVoted', args: [v0.address] },
  ],
  Escrow: ([, seller, arbiter]) => [
    { fn: 'assign', args: [seller.address, arbiter.address] },
    { fn: 'fund', value: E(5) },
    { fn: 'confirmDelivery' },
    { fn: 'quoteFee', args: [E(5)] },
    { fn: 'release' },
    { fn: 'withdraw', from: seller },
    { fn: 'withdraw', from: arbiter },
    { fn: 'codeSize', args: [arbiter.address] },
  ],
};

async function runSteps(c, steps) {
  const out = [];
  for (const st of steps) {
    const ctr = st.from ? c.connect(st.from) : c;
    const overrides = st.value ? { value: st.value } : {};
    const tx = await ctr.getFunction(st.fn).send(...(st.args || []), overrides);
    const r = await tx.wait();
    out.push({ fn: st.fn, gas: Number(r.gasUsed) });
  }
  return out;
}

async function main() {
  const signers = await ethers.getSigners();
  const index = JSON.parse(fs.readFileSync(path.join(cfg.OUT, 'variants.json'), 'utf8'));
  const rows = [];
  for (const e of index) {
    for (const opt of ['off', 'on']) {
      const f = path.join(cfg.OUT, 'artifacts', `${e.base}.${opt}.json`);
      if (!fs.existsSync(f)) { console.warn(`skip ${e.base} (${opt}): no artifact`); continue; }
      const { abi, bytecode } = JSON.parse(fs.readFileSync(f, 'utf8'));
      const snap = await network.provider.send('evm_snapshot');
      try {
        const c = await new ethers.ContractFactory(abi, `0x${bytecode}`, signers[0]).deploy();
        const deploy = Number((await c.deploymentTransaction().wait()).gasUsed);
        const calls = await runSteps(c, PLANS[e.contract](signers));
        const byFn = {};
        for (const k of calls) (byFn[k.fn] ||= []).push(k.gas);
        const fn = {};
        for (const [k, v] of Object.entries(byFn)) fn[k] = v.reduce((a, b) => a + b, 0) / v.length;
        rows.push({
          contract: e.contract, variant: e.variant, seed: e.seed, opt,
          deploy, sequence: calls.reduce((a, k) => a + k.gas, 0), fn,
        });
        console.log(`gas ${e.base} (${opt}): deploy ${deploy}`);
      } catch (err) {
        console.warn(`FAILED ${e.base} (${opt}): ${err.message}`);
      } finally {
        await network.provider.send('evm_revert', [snap]);
      }
    }
  }
  fs.writeFileSync(path.join(cfg.OUT, 'gas.json'), JSON.stringify(rows, null, 2));
}
main().catch((e) => { console.error(e); process.exit(1); });