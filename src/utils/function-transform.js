'use strict';
const { compileAst, compileFull } = require('../compiler');
const { walk } = require('./ast-utils');
const { SourceEditor } = require('./source-editor');
const { analyzeFunction } = require('./scope-analysis');
const { countStatements } = require('./ast-stats');
const { mulberry32 } = require('./name-generator');
const { makeNamer } = require('./snippets');

const DENSITY = { low: 0.25, medium: 0.5, high: 0.9 };

function densityToRate(d) {
  if (typeof d === 'number') return d;
  if (Object.prototype.hasOwnProperty.call(DENSITY, d)) return DENSITY[d];
  const n = Number(d);
  if (Number.isFinite(n) && n > 0 && n <= 1) return n;
  throw new Error(`Unknown density "${d}" (use low | medium | high, or a number in (0,1])`);
}

function findFunctions(ast) {
  const out = [];
  walk(ast, (n, parent) => {
    if (n.nodeType === 'FunctionDefinition' && n.body) {
      out.push({ node: n, contract: parent && parent.nodeType === 'ContractDefinition' ? parent.name : null });
    }
  });
  return out;
}

function shuffle(arr, rng) {
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(rng() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

function choosePoints(points, rate, max, rng) {
  let chosen = points.filter(() => rng() < rate);
  if (chosen.length > max) {
    const keep = new Set(shuffle(chosen.map((_, i) => i), rng).slice(0, max));
    chosen = chosen.filter((_, i) => keep.has(i));
  }
  if (!chosen.length && points.length) chosen = [points[Math.floor(rng() * points.length)]];
  return chosen;
}

// An insertion = { at, text, [endAt, endText], mode }. For each insertion the prefix edit is created BEFORE the
// suffix edit, and insertions are in source order, so ties at equal offsets keep the right order.
function editsOf(ins) {
  const e = [];
  for (const i of ins) {
    e.push({ start: i.at, end: i.at, text: i.text });
    if (i.endText !== undefined) e.push({ start: i.endAt, end: i.endAt, text: i.endText });
  }
  return e;
}

function makeAttempts(ins) {
  const sizes = [...new Set([ins.length, Math.ceil(ins.length / 2), 1])].sort((a, b) => b - a);
  return sizes.map((n) => {
    const part = ins.slice(0, n);
    return { n, ins: part, edits: editsOf(part) };
  });
}

function build(source, editLists) {
  const ed = new SourceEditor(source);
  for (const list of editLists) for (const e of list) ed.replace(e.start, e.end, e.text);
  return ed.apply();
}

function tryCompile(src) {
  try { compileFull(src); return null; } catch (e) { return e; }
}

const firstLine = (e) => String((e && e.message) || e).split('\n')[0];

/**
 * Shared driver for instruction insertion and opaque predicates.
 * planFunction({fn,label,points,mutability,rng,fresh,options,indent}) -> insertions[]
 */
function transformFunctions(source, { options, planFunction }) {
  const { seed = 1, density = 'medium', insertNames = 'natural', maxPerFunction = 4 } = options;
  const rate = densityToRate(density);
  const rng = mulberry32(seed);
  const ast = compileAst(source);
  const before = countStatements(ast);
  const fresh = makeNamer(source, insertNames, rng);

  const base = new SourceEditor(source);
  const indent = (pos) => {
    let i = pos;
    while (i > 0 && base.buf[i - 1] !== 0x0a) i--;
    const ws = base.buf.subarray(i, pos).toString('utf8');
    return /^[ \t]*$/.test(ws) ? ws : '';
  };

  const skipped = [];
  const jobs = [];
  for (const f of findFunctions(ast)) {
    const label = `${f.contract || '<file>'}.${f.node.name || f.node.kind}`;
    const an = analyzeFunction(f.node, options);
    if (an.reject) { skipped.push({ kind: 'function', name: label, reason: an.reject }); continue; }
    if (!an.points.length) { skipped.push({ kind: 'function', name: label, reason: 'no safe insertion point' }); continue; }
    const chosen = choosePoints(an.points, rate, maxPerFunction, rng);
    const ins = planFunction({
      fn: f.node, label, points: chosen, mutability: f.node.stateMutability, rng, fresh, options, indent,
    });
    if (!ins.length) { skipped.push({ kind: 'function', name: label, reason: 'no point with usable variables' }); continue; }
    jobs.push({ label, attempts: makeAttempts(ins), used: null });
  }

  // ---- compile-and-rollback -----------------------------------------------------------------
  let finalSource = source;
  let rolledBack = 0;
  if (jobs.length) {
    const all = build(source, jobs.map((j) => j.attempts[0].edits));
    if (!tryCompile(all)) {
      finalSource = all;
      for (const j of jobs) j.used = j.attempts[0];
    } else {
      const acc = [];
      for (const job of jobs) {
        let lastErr = '';
        for (const att of job.attempts) {
          const err = tryCompile(build(source, [...acc.map((a) => a.edits), att.edits]));
          if (!err) { acc.push(att); job.used = att; break; }
          lastErr = firstLine(err);
        }
        if (!job.used) {
          rolledBack++;
          skipped.push({ kind: 'function', name: job.label, reason: `rolled back: ${lastErr}` });
        }
      }
      finalSource = build(source, acc.map((a) => a.edits));
    }
  }

  const done = jobs.filter((j) => j.used);
  const modes = {};
  let sites = 0;
  for (const j of done) for (const i of j.used.ins) { modes[i.mode] = (modes[i.mode] || 0) + 1; sites++; }
  const delta = done.length ? countStatements(compileAst(finalSource)) - before : 0;

  return {
    source: finalSource,
    report: {
      summary: `${sites} insertion sites in ${done.length} functions (+${delta} AST statements)` +
               (skipped.length ? `, ${skipped.length} function(s) skipped` : ''),
      insertedStatements: delta,
      sites,
      modes,
      rolledBack,
      functions: done.map((j) => ({ function: j.label, sites: j.used.n })),
      skipped,
    },
  };
}

module.exports = { transformFunctions, findFunctions, densityToRate };