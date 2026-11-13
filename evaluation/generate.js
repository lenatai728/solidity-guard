'use strict';
const fs = require('fs');
const path = require('path');
const { obfuscate } = require('../src/pipeline');
const cfg = require('./config');

const fresh = process.argv.includes('--fresh');
const dir = path.join(cfg.OUT, 'variants');
fs.mkdirSync(dir, { recursive: true });

const index = [];
for (const contract of cfg.CONTRACTS) {
  const original = fs.readFileSync(path.join(cfg.ROOT, 'contracts', 'original', `${contract}.sol`), 'utf8');
  for (const v of cfg.VARIANTS) {
    const seeds = v.steps.length ? cfg.SEEDS : [cfg.SEEDS[0]];
    for (const seed of seeds) {
      const base = `${contract}.${v.id}.s${seed}`;
      const file = path.join(dir, `${base}.sol`);
      const metaFile = path.join(dir, `${base}.json`);
      let meta;
      if (!fresh && fs.existsSync(file) && fs.existsSync(metaFile)) {
        meta = JSON.parse(fs.readFileSync(metaFile, 'utf8'));
      } else if (v.steps.length === 0) {
        fs.writeFileSync(file, original);
        meta = { ms: 0, rolledBack: 0, flattened: 0, skipped: 0 };
        fs.writeFileSync(metaFile, JSON.stringify(meta));
      } else {
        const t0 = process.hrtime.bigint();
        const res = obfuscate(original, { steps: v.steps, seed, flattenEncode: v.flattenEncode });
        const ms = Number(process.hrtime.bigint() - t0) / 1e6;
        if (res.report.abi !== 'compatible') throw new Error(`${base}: ABI not compatible`);
        const sum = (f) => res.report.steps.reduce((a, s) => a + f(s), 0);
        meta = {
          ms,
          rolledBack: sum((s) => (s.rolledBack || []).length),
          flattened: sum((s) => (s.flattened || []).length),
          skipped: sum((s) => (s.skipped || []).length),
        };
        fs.writeFileSync(file, res.source);
        fs.writeFileSync(metaFile, JSON.stringify({ ...meta, report: res.report }, null, 2));
      }
      index.push({ contract, variant: v.id, seed, base, ...meta, report: undefined });
      console.log(`${base}  ${Math.round(meta.ms)} ms`);
    }
  }
}
fs.writeFileSync(path.join(cfg.OUT, 'variants.json'), JSON.stringify(index, null, 2));
console.log(`\n${index.length} variant files in ${dir}`);