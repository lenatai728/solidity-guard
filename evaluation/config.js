'use strict';
const path = require('path');
const ROOT = path.resolve(__dirname, '..');
const ALL_SEEDS = [1337, 101, 202, 303, 404];
const n = Number(process.env.EVAL_SEEDS || ALL_SEEDS.length); // EVAL_SEEDS=1 for a quick smoke test

module.exports = {
  ROOT,
  OUT: path.join(ROOT, 'evaluation', 'results'),
  CONTRACTS: ['SimpleBank', 'Voting', 'Escrow'],
  SEEDS: ALL_SEEDS.slice(0, n),
  RUNS: 200, // optimizer runs
  VARIANTS: [
    { id: 'V0', steps: [] },
    { id: 'V1', steps: ['rename'] },
    { id: 'V2', steps: ['insert', 'opaque', 'rename'] },
    { id: 'V3', steps: ['flatten', 'insert', 'opaque', 'rename'] },
    { id: 'V3x', steps: ['flatten', 'insert', 'opaque', 'rename'], flattenEncode: 'xor' },
  ],
};