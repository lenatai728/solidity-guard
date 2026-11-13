'use strict';
const fs = require('fs');
const path = require('path');
const cfg = require('./config');

const read = (f) => JSON.parse(fs.readFileSync(path.join(cfg.OUT, f), 'utf8'));
const statics = read('static.json');
const gas = fs.existsSync(path.join(cfg.OUT, 'gas.json')) ? read('gas.json') : [];

const key = (r) => `${r.contract}|${r.variant}|${r.seed}`;
const rows = new Map(statics.map((r) => [key(r), { ...r }]));
for (const g of gas) {
  const row = rows.get(key(g));
  if (!row) continue;
  row[`gas.${g.opt}.deploy`] = g.deploy;
  row[`gas.${g.opt}.sequence`] = g.sequence;
  for (const [fn, v] of Object.entries(g.fn)) row[`gas.${g.opt}.fn.${fn}`] = v;

  const resilience = fs.existsSync(path.join(cfg.OUT, 'resilience.json')) ? read('resilience.json') : [];
  for (const g of resilience) {
    const row = rows.get(key(g));
    if (!row) continue;
    for (const [k, v] of Object.entries(g)) if (k.startsWith('resilience.')) row[k] = v;
  }
}

function stats(xs) {
  const n = xs.length;
  const mean = xs.reduce((a, b) => a + b, 0) / n;
  const sd = n > 1 ? Math.sqrt(xs.reduce((a, b) => a + (b - mean) ** 2, 0) / (n - 1)) : 0;
  return { mean, sd, min: Math.min(...xs), max: Math.max(...xs), n };
}

const summary = {};
for (const c of cfg.CONTRACTS) {
  summary[c] = {};
  for (const v of cfg.VARIANTS) {
    const rs = [...rows.values()].filter((r) => r.contract === c && r.variant === v.id);
    const keys = new Set(rs.flatMap((r) => Object.keys(r)).filter((k) => !['contract', 'variant', 'seed'].includes(k)));
    summary[c][v.id] = {};
    for (const k of keys) {
      const xs = rs.map((r) => r[k]).filter((x) => typeof x === 'number' && Number.isFinite(x));
      if (xs.length) summary[c][v.id][k] = stats(xs);
    }
  }
}

let solcVersion = 'unknown';
try { solcVersion = require('solc/package.json').version; } catch (_) { /* ignore */ }

fs.writeFileSync(path.join(cfg.OUT, 'results.json'), JSON.stringify({
  meta: {
    generated: new Date().toISOString(), solc: solcVersion, seeds: cfg.SEEDS, optimizerRuns: cfg.RUNS,
    contracts: cfg.CONTRACTS, variants: cfg.VARIANTS.map((v) => v.id),
  },
  rows: [...rows.values()],
  summary,
}, null, 2));

// ---- markdown tables for the report
const COLS = [
  ['potency.statements', 'stmts', 0], ['potency.cyclomaticTotal', 'CC total', 0], ['potency.maxNesting', 'nest', 1],
  ['bytecode.off.jumpdest', 'JUMPDEST off', 0], ['bytecode.off.size', 'size off', 0], ['bytecode.on.size', 'size on', 0],
  ['gas.off.deploy', 'deploy gas off', 0], ['gas.on.deploy', 'deploy gas on', 0],
  ['gas.off.sequence', 'run gas off', 0], ['gas.on.sequence', 'run gas on', 0],
  ['cost.obfMs', 'obf ms', 0], ['stealth.generatedShare', 'gen. names', 2], ['stealth.jsdReference', 'JSD ref', 3],
];
let md = `# SolidityGuard evaluation summary\n\nseeds: ${cfg.SEEDS.join(', ')}; values are mean ± sd over seeds (V0 is deterministic, n=1).\n`;
for (const c of cfg.CONTRACTS) {
  md += `\n## ${c}\n\n| variant | ${COLS.map((x) => x[1]).join(' | ')} |\n|---|${COLS.map(() => '---').join('|')}|\n`;
  for (const v of cfg.VARIANTS) {
    const s = summary[c][v.id];
    const cells = COLS.map(([k, , d]) => (s[k] ? `${s[k].mean.toFixed(d)} ± ${s[k].sd.toFixed(d)}` : '-'));
    md += `| ${v.id} | ${cells.join(' | ')} |\n`;
  }
}
const RCOLS = [
  ['resilience.dead.removedPct', 'dead-only removed', 2], ['resilience.combined.removedPct', 'z3+dead removed', 2],
  ['resilience.z3.identifiedPct', 'z3 identified', 2], ['resilience.z3.timeouts', 'z3 timeouts', 1],
  ['resilience.dispatch.naive.recall', 'naive recall', 2], ['resilience.dispatch.aware.recall', 'aware recall', 2],
  ['resilience.similarity.raw', 'sim raw', 3], ['resilience.similarity.afterAttack', 'sim after attack', 3],
  ['resilience.optimizer.sizeResidual', 'opt. size residual', 2], ['resilience.optimizer.jumpiResidual', 'opt. JUMPI residual', 2],
];
md += '\n# Resilience (automated attacks)\n';
for (const c of cfg.CONTRACTS) {
  md += `\n## ${c}\n\n| variant | ${RCOLS.map((x) => x[1]).join(' | ')} |\n|---|${RCOLS.map(() => '---').join('|')}|\n`;
  for (const v of cfg.VARIANTS) {
    const s = summary[c][v.id];
    md += `| ${v.id} | ${RCOLS.map(([k, , d]) => (s[k] ? `${s[k].mean.toFixed(d)} ± ${s[k].sd.toFixed(d)}` : '-')).join(' | ')} |\n`;
  }
}
fs.writeFileSync(path.join(cfg.OUT, 'summary.md'), md);
console.log('wrote results.json and summary.md');