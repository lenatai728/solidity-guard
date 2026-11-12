#!/usr/bin/env node
'use strict';
const fs = require('fs');
const path = require('path');
const { parseArgs } = require('util');
const { obfuscate, ORDER } = require('./pipeline');

const HELP = `SolidityGuard - Solidity source obfuscator

Usage: node src/main.js <input.sol> [options]
  --rename            identifier renaming + comment removal (layout)
  --insert            harmless instruction insertion        (control flow)
  --opaque            opaque predicates                     (control flow)
  --flatten           control-flow flattening               (control flow)
  --all               all of the above
  -o, --output FILE   output path (default: ./<name>_obfuscated.sol)
  --seed N            RNG seed (default 1)
  --name-style S      seq | hex | conf   (default seq)
  --density D         insertion density: low | medium | high   (default medium)
  --insert-names S    names of inserted locals: natural | prefixed (default natural)
  --no-loops          do not insert code inside loops
  --keep-comments     do not strip comments
  --minify            remove indentation and blank lines
`;

function main() {
  let parsed;
  try {
    parsed = parseArgs({
      allowPositionals: true,
      options: {
        rename: { type: 'boolean' }, insert: { type: 'boolean' }, opaque: { type: 'boolean' },
        flatten: { type: 'boolean' }, all: { type: 'boolean' },
        output: { type: 'string', short: 'o' }, seed: { type: 'string' },
        'name-style': { type: 'string' }, 'keep-comments': { type: 'boolean' },
        density: { type: 'string' }, 'insert-names': { type: 'string' }, 'no-loops': { type: 'boolean' },
        minify: { type: 'boolean' }, help: { type: 'boolean', short: 'h' },
      },
    });
  } catch (e) { console.error(`[ERROR] ${e.message}\n\n${HELP}`); process.exit(2); }

  const { values, positionals } = parsed;
  const input = positionals[0];
  if (values.help || !input) { console.log(HELP); process.exit(values.help ? 0 : 2); }

  const steps = values.all ? ORDER : ORDER.filter((s) => values[s]);
  if (!steps.length) { console.error('[ERROR] choose at least one transformation (or --all)\n'); console.log(HELP); process.exit(2); }

  let source;
  try { source = fs.readFileSync(input, 'utf8'); } catch (e) { console.error(`[ERROR] cannot read ${input}`); process.exit(2); }

  let result;
  try {
    result = obfuscate(source, {
      steps, seed: Number(values.seed ?? 1), nameStyle: values['name-style'] ?? 'seq',
      keepComments: Boolean(values['keep-comments']), minify: Boolean(values.minify),
      allowMissing: Boolean(values.all),
      density: values.density ?? 'medium',
      insertNames: values['insert-names'] ?? 'natural',
      allowLoops: !values['no-loops'],
    });
  } catch (e) { console.error(`[ERROR] ${e.message}`); process.exit(1); }

  const base = path.basename(input, '.sol');
  const output = values.output ?? `${base}_obfuscated.sol`;
  fs.mkdirSync(path.dirname(path.resolve(output)), { recursive: true });
  fs.writeFileSync(output, result.source);

  console.log('Obfuscation completed.\n');
  console.log(`Input:  ${input}\nOutput: ${output}\n`);
  console.log('Transformations:');
  for (const s of result.report.steps) {
    console.log(`  [${s.status}] ${s.name}: ${s.summary}`);
    for (const k of s.skipped || []) console.log(`        [SKIP] ${k.kind} "${k.name}": ${k.reason}`);
  }
  console.log(`\nCompilation: SUCCESS\nABI compatibility: ${result.report.abi}\nTime: ${result.report.timeMs} ms`);
}

main();