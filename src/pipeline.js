'use strict';
const { compileFull } = require('./compiler');
const { stripComments, normalizeWhitespace } = require('./utils/text-utils');
const { abiCompatible } = require('./utils/abi-compat');

// Fixed order. Rename is LAST so that it also hides names introduced by earlier steps.
const ORDER = ['flatten', 'insert', 'opaque', 'rename'];
const LOADERS = {
  flatten: () => require('./transformations/control-flow-flattening'),
  insert: () => require('./transformations/instruction-insertion'),
  opaque: () => require('./transformations/opaque-predicate'),
  rename: () => require('./transformations/identifier-renaming'),
};

function load(name) {
  try {
    return LOADERS[name]();
  } catch (e) {
    if (e.code === 'MODULE_NOT_FOUND' && /transformations/.test(e.message)) {
      const err = new Error(`Transformation "${name}" is not implemented yet`);
      err.notImplemented = true;
      throw err;
    }
    throw e;
  }
}

/** obfuscate(source, { steps, seed, nameStyle, keepComments, minify, allowMissing }) */
function obfuscate(source, opts = {}) {
  const { steps = ['rename'], seed = 1, nameStyle = 'seq', keepComments = false, minify = false,
          allowMissing = false } = opts;
  const t0 = Date.now();
  const report = { steps: [], abi: null, timeMs: 0 };

  const original = compileFull(source).contracts; // throws if the INPUT is invalid

  let cur = source;
  if (!keepComments) {
    cur = stripComments(cur);
    report.steps.push({ name: 'strip-comments', status: 'OK', summary: 'comments removed' });
  }

  ORDER.filter((s) => steps.includes(s)).forEach((name, i) => {
    let t;
    try { t = load(name); } catch (e) {
      if (e.notImplemented && allowMissing) {
        report.steps.push({ name, status: 'SKIP', summary: 'not implemented yet' });
        return;
      }
      throw e;
    }
    const res = t.apply(cur, { ...opts, seed: seed + i, nameStyle });
    try { compileFull(res.source); } catch (e) {
      throw new Error(`Transformation "${name}" produced code that does not compile:\n${e.message}`);
    }
    cur = res.source;
    report.steps.push({ name, status: 'OK', ...res.report });
  });

  cur = normalizeWhitespace(cur, { minify });

  let finalC;
  try { finalC = compileFull(cur).contracts; } catch (e) {
    throw new Error(`Final output does not compile:\n${e.message}`);
  }
  const problems = [];
  for (const [cname, art] of Object.entries(original)) {
    if (!finalC[cname]) { problems.push(`contract ${cname} missing in output`); continue; }
    const cmp = abiCompatible(art.abi, finalC[cname].abi);
    if (!cmp.ok) problems.push(`ABI of ${cname} changed: -${cmp.missing.length} +${cmp.extra.length}`);
  }
  if (problems.length) throw new Error(`ABI check failed:\n${problems.join('\n')}`);
  report.abi = 'compatible';
  report.timeMs = Date.now() - t0;
  return { source: cur, report };
}

module.exports = { obfuscate, ORDER };