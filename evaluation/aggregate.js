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
fs.writeFileSync(path.join(cfg.OUT, 'summary.md'), md);
console.log('wrote results.json and summary.md');