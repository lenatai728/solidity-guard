'use strict';
const fs = require('fs');
const path = require('path');
const cfg = require('./config');
const { obfuscate } = require('../src/pipeline');
const { compile } = require('./lib/compile');
const A = require('./lib/analyze');
const D = require('./lib/deadcode');
const DP = require('./lib/dispatcher');
const SIM = require('./lib/similarity');

const attackDir = path.join(cfg.OUT, 'attack');
const readJson = (f) => JSON.parse(fs.readFileSync(f, 'utf8'));
const now = () => Number(process.hrtime.bigint()) / 1e6;
const clamp01 = (x) => Math.max(0, Math.min(1, x));

function profile(source) {
  const { ast } = compile(source, { astOnly: true });
  let ifs = 0;
  A.walk(ast, (n) => { if (n.nodeType === 'IfStatement') ifs++; });
  return { ast, statements: A.analyzeAst(ast).statements, ifs };
}
function loadDecisions(base) {
  const f = path.join(attackDir, 'decisions', `${base}.json`);
  if (!fs.existsSync(f)) throw new Error(`no z3 decisions for ${base}: run npm run eval:attack:extract && npm run eval:attack:z3`);
  const list = readJson(f).decisions;
  return { map: new Map(list.map((d) => [d.ifSrc, d.verdict])), list };
}
const count = (list, v) => list.filter((d) => d.verdict === v).length;

const originals = {};
for (const c of cfg.CONTRACTS) originals[c] = fs.readFileSync(path.join(cfg.ROOT, 'contracts', 'original', `${c}.sol`), 'utf8');
const index = readJson(path.join(cfg.OUT, 'variants.json'));
const staticBy = new Map(readJson(path.join(cfg.OUT, 'static.json')).map((r) => [`${r.contract}|${r.variant}|${r.seed}`, r]));

function deadOnly(src) {
  const t0 = now();
  const r = D.removeDeadCode(src);
  const ms = now() - t0;
  if (r.broke) console.warn(`  WARN dead-code removal stopped early: ${r.broke}`);
  return { statements: profile(r.source).statements, ms };
}
function combined(src, map) {
  const t0 = now();
  const stage = D.applyDecisions(src, map);

  // TODO: debug
  fs.writeFileSync(
    path.join(attackDir, 'debug-after-decisions.sol'),
    stage.source
  );

  const r = D.removeDeadCode(stage.source);

  // TODO: debug
  fs.writeFileSync(
    path.join(attackDir, 'debug-after-deadcode.sol'),
    r.source
  );

  const ms = now() - t0;
  if (r.broke) console.warn(`  WARN dead-code removal stopped early: ${r.broke}`);
  const p = profile(r.source);
  return { ...p, ms, applied: stage.applied };
}

// ---- baselines on the original contract: everything the attacks "remove" or "identify" there is a false positive
const base = {};
function baseline(contract) {
  if (base[contract]) return base[contract];
  const p = profile(originals[contract]);
  const dec = loadDecisions(`${contract}.V0.s${cfg.SEEDS[0]}`);
  const d = deadOnly(originals[contract]);
  const c = combined(originals[contract], dec.map);
  base[contract] = {
    ...p,
    tokens: SIM.tokens(p.ast),
    names: new Set(A.declaredNames(p.ast)),
    deadRemoved: p.statements - d.statements,
    combinedRemoved: p.statements - c.statements,
    decided: count(dec.list, 'always_true') + count(dec.list, 'always_false'),
  };
  console.log(`baseline ${contract}: statements ${p.statements}, false removals dead-only ${base[contract].deadRemoved}, combined ${base[contract].combinedRemoved}, falsely decided ifs ${base[contract].decided}`);
  return base[contract];
}

// ---- flatten-only reference (same seed) so that flattening overhead is not counted as "inserted"
const flatPath = path.join(attackDir, 'flat-base.json');
const flatCache = fs.existsSync(flatPath) ? readJson(flatPath) : {};
function flatBase(contract, seed, encode) {
  const key = `${contract}|${encode || 'none'}|${seed}`;
  if (!flatCache[key]) {
    const { source } = obfuscate(originals[contract], { steps: ['flatten'], seed, flattenEncode: encode });
    const p = profile(source);
    flatCache[key] = { statements: p.statements, ifs: p.ifs };
    fs.writeFileSync(flatPath, JSON.stringify(flatCache, null, 2));
  }
  return flatCache[key];
}

const rows = [];
for (const e of index) {
  const vcfg = cfg.VARIANTS.find((v) => v.id === e.variant);
  const src = fs.readFileSync(path.join(cfg.OUT, 'variants', `${e.base}.sol`), 'utf8');
  const meta = readJson(path.join(cfg.OUT, 'variants', `${e.base}.json`));
  const b = baseline(e.contract);
  const prof = profile(src);
  const tok = SIM.tokens(prof.ast);
  const row = { contract: e.contract, variant: e.variant, seed: e.seed };

  // (d) rename / structure
  row['resilience.similarity.raw'] = SIM.similarity(b.tokens, tok);
  row['resilience.similarity.alphaEq'] = SIM.sameTokens(b.tokens, tok) ? 1 : 0;
  const names = new Set(A.declaredNames(prof.ast));
  row['resilience.rename.keptNameShare'] = [...b.names].filter((n) => names.has(n)).length / b.names.size;

  // optimizer alone: share of the unoptimised overhead that survives solc's optimizer
  const v0 = staticBy.get(`${e.contract}|V0|${cfg.SEEDS[0]}`);
  const sv = staticBy.get(`${e.contract}|${e.variant}|${e.seed}`);
  if (v0 && sv) {
    for (const [name, key] of [['sizeResidual', 'size'], ['jumpiResidual', 'jumpi']]) {
      const offOver = sv[`bytecode.off.${key}`] - v0[`bytecode.off.${key}`];
      const onOver = sv[`bytecode.on.${key}`] - v0[`bytecode.on.${key}`];
      if (Number.isFinite(offOver) && Number.isFinite(onOver) && offOver > 0) row[`resilience.optimizer.${name}`] = onOver / offOver;
    }
  }

  if (vcfg.steps.includes('insert')) {
    const isFlat = vcfg.steps.includes('flatten');
    const ref = isFlat ? flatBase(e.contract, e.seed, vcfg.flattenEncode) : { statements: b.statements, ifs: b.ifs };
    const inserted = prof.statements - ref.statements;
    const opaqueIfs = prof.ifs - ref.ifs;
    row['resilience.inserted'] = inserted;

    // (b) z3 verdicts
    const dec = loadDecisions(e.base);
    const identified = count(dec.list, 'always_true') + count(dec.list, 'always_false');
    const solved = dec.list.filter((d) => d.verdict !== 'unsupported');
    row['resilience.z3.opaqueIfs'] = opaqueIfs;
    row['resilience.z3.identified'] = identified;
    row['resilience.z3.identifiedPct'] = opaqueIfs > 0 ? clamp01(Math.max(0, identified - b.decided) / opaqueIfs) : null;
    row['resilience.z3.timeouts'] = count(dec.list, 'timeout');
    row['resilience.z3.unsupported'] = count(dec.list, 'unsupported');
    row['resilience.z3.msTotal'] = solved.reduce((a, d) => a + d.ms, 0);
    row['resilience.z3.msMean'] = solved.length ? row['resilience.z3.msTotal'] / solved.length : 0;

    // (a) dead-code remover alone, then z3 + dead-code
    const d = deadOnly(src);
    row['resilience.dead.removedPct'] = inserted > 0 ? clamp01(Math.max(0, prof.statements - d.statements - b.deadRemoved) / inserted) : null;
    row['resilience.dead.ms'] = d.ms;
    try {
      const c = combined(src, dec.map);
      row['resilience.combined.removedPct'] = inserted > 0 ? clamp01(Math.max(0, prof.statements - c.statements - b.combinedRemoved) / inserted) : null;
      row['resilience.combined.ms'] = c.ms;
      row['resilience.combined.appliedIfs'] = c.applied;
      row['resilience.similarity.afterAttack'] = SIM.similarity(b.tokens, SIM.tokens(c.ast));
    } catch (err) {
      console.warn(`  WARN ${e.base}: combined attack produced invalid code: ${String(err.message).split('\n')[0]}`);
      row['resilience.combined.error'] = 1;
    }

    // (c) dispatcher recovery
    if (isFlat) {
      const flat = ((meta.report && meta.report.steps) || []).find((s) => s.name === 'flatten');
      const flattened = flat ? flat.flattened : [];
      if (flattened.some((f) => !Array.isArray(f.edgeList))) {
        throw new Error(`${e.base}: report has no edgeList. Apply the flattener patch and run: npm run eval:generate -- --fresh`);
      }
      const truth = new Set(flattened.flatMap((f) => f.edgeList.map(([a, z]) => `${a}>${z}`)));
      row['resilience.dispatch.flattened'] = flattened.length;
      row['resilience.dispatch.trueEdges'] = truth.size;
      for (const aware of [false, true]) {
        const tag = aware ? 'aware' : 'naive';
        const t0 = now();
        const r = DP.recover(prof.ast, { aware });
        row[`resilience.dispatch.${tag}.ms`] = now() - t0;
        const correct = [...r.edges].filter((x) => truth.has(x)).length;
        row['resilience.dispatch.found'] = r.dispatchers;
        row[`resilience.dispatch.${tag}.recall`] = truth.size ? correct / truth.size : null;
        row[`resilience.dispatch.${tag}.precision`] = r.edges.size ? correct / r.edges.size : null;
      }
    }
  }
  rows.push(row);
  const f = (k) => (row[k] === undefined || row[k] === null ? '-' : Number(row[k]).toFixed(2));
  console.log(`${e.base}: dead ${f('resilience.dead.removedPct')}  z3+dead ${f('resilience.combined.removedPct')}  z3 ident ${f('resilience.z3.identifiedPct')}  naive ${f('resilience.dispatch.naive.recall')}  aware ${f('resilience.dispatch.aware.recall')}  sim ${f('resilience.similarity.raw')}->${f('resilience.similarity.afterAttack')}`);
}
fs.writeFileSync(path.join(cfg.OUT, 'resilience.json'), JSON.stringify(rows, null, 2));
console.log(`wrote resilience.json (${rows.length} rows)`);