// scripts/make-variants.js
'use strict';
const fs = require('fs');
const path = require('path');
const { obfuscate } = require('../src/pipeline');
const { LADDER, SEED } = require('../src/variants');

const ROOT = path.resolve(__dirname, '..');
const origDir = path.join(ROOT, 'contracts', 'original');

for (const file of fs.readdirSync(origDir).filter((f) => f.endsWith('.sol'))) {
  const name = path.basename(file, '.sol');
  const src = fs.readFileSync(path.join(origDir, file), 'utf8');
  const outDir = path.join(ROOT, 'contracts', 'obfuscated', name);
  fs.mkdirSync(outDir, { recursive: true });
  for (const [id, steps] of Object.entries(LADDER)) {
    try {
      const { source, report } = obfuscate(src, { steps, seed: SEED, nameStyle: 'seq' });
      fs.writeFileSync(path.join(outDir, `${id}.sol`), source);
      fs.writeFileSync(path.join(outDir, `${id}.report.json`), JSON.stringify(report, null, 2));
      console.log(`[OK]   ${name}/${id}  (${steps.join('+')}, ${report.timeMs} ms)`);
    } catch (e) {
      console.error(`[FAIL] ${name}/${id}: ${e.message.split('\n')[0]}`);
      process.exitCode = 1;
    }
  }
}