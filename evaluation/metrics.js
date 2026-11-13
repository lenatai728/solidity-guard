'use strict';
const fs = require('fs');
const path = require('path');
const cfg = require('./config');
const { compile } = require('./lib/compile');
const A = require('./lib/analyze');

const art = path.join(cfg.OUT, 'artifacts');
fs.mkdirSync(art, { recursive: true });
const index = JSON.parse(fs.readFileSync(path.join(cfg.OUT, 'variants.json'), 'utf8'));
const mean = (xs) => (xs.length ? xs.reduce((a, b) => a + b, 0) / xs.length : 0);

// reference corpus: every .sol in evaluation/reference
const refDir = path.join(__dirname, 'reference');
const refHist = new Map();
for (const f of fs.readdirSync(refDir).filter((x) => x.endsWith('.sol'))) {
  A.addHistogram(refHist, A.histogram(compile(fs.readFileSync(path.join(refDir, f), 'utf8')).ast));
  console.log(`reference: ${f}`);
}

// baselines from the originals
const base = {};
for (const c of cfg.CONTRACTS) {
  const { ast } = compile(fs.readFileSync(path.join(cfg.ROOT, 'contracts', 'original', `${c}.sol`), 'utf8'));
  base[c] = { names: new Set(A.declaredNames(ast)), statements: A.analyzeAst(ast).statements, hist: A.histogram(ast) };
}

const rows = [];
for (const e of index) {
  const src = fs.readFileSync(path.join(cfg.OUT, 'variants', `${e.base}.sol`), 'utf8');
  const off = compile(src, { optimize: false, runs: cfg.RUNS });
  const a = A.analyzeAst(off.ast);
  const names = A.declaredNames(off.ast);
  const b = base[e.contract];

  const row = {
    contract: e.contract, variant: e.variant, seed: e.seed,
    'cost.obfMs': e.ms,
    'report.rolledBack': e.rolledBack, 'report.flattened': e.flattened, 'report.skipped': e.skipped,

    'potency.loc': A.codeLines(src),
    'potency.statements': a.statements,
    'potency.branches': a.branches,
    'potency.cyclomaticTotal': a.cyclomaticTotal,
    'potency.cyclomaticMax': a.cyclomaticMax,
    'potency.cyclomaticMean': a.cyclomaticMean,
    'potency.maxNesting': a.maxNesting,
    'potency.identifierUses': a.identifierUses,
    'potency.declarations': names.length,

    'stealth.generatedShare': names.length ? names.filter((n) => !b.names.has(n)).length / names.length : 0,
    'stealth.meanNameLength': mean(names.map((n) => n.length)),
    'stealth.nameEntropy': A.entropy(names.join('')),
    'stealth.insertedShare': a.statements ? Math.max(0, (a.statements - b.statements) / a.statements) : 0,
    'stealth.jsdOriginal': A.jsd(A.histogram(off.ast), b.hist),
    'stealth.jsdReference': A.jsd(A.histogram(off.ast), refHist),
  };

  for (const [tag, opt] of [['off', false], ['on', true]]) {
    try {
      const out = tag === 'off' ? off : compile(src, { optimize: opt, runs: cfg.RUNS });
      const k = out.contracts[e.contract];
      const bc = A.opcodeStats(k.evm.deployedBytecode.object);
      row[`bytecode.${tag}.size`] = bc.size;
      row[`bytecode.${tag}.jumpdest`] = bc.jumpdest;
      row[`bytecode.${tag}.jumpi`] = bc.jumpi;
      fs.writeFileSync(path.join(art, `${e.base}.${tag}.json`), JSON.stringify({ abi: k.abi, bytecode: k.evm.bytecode.object }));
    } catch (err) {
      console.warn(`  WARN ${e.base} optimizer ${tag}: ${String(err.message).split('\n')[0]}`);
    }
  }
  rows.push(row);
  console.log(`measured ${e.base}`);
}
fs.writeFileSync(path.join(cfg.OUT, 'static.json'), JSON.stringify(rows, null, 2));