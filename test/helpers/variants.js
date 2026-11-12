'use strict';
const fs = require('fs');
const path = require('path');
const { compileFull } = require('../../src/compiler');

const ROOT = path.resolve(__dirname, '..', '..');

function contractNames() {
  return fs.readdirSync(path.join(ROOT, 'contracts', 'original'))
    .filter((f) => f.endsWith('.sol')).map((f) => path.basename(f, '.sol'));
}

/** V0 = original, plus every contracts/obfuscated/<Name>/V*.sol that exists. */
function variantList(name) {
  const list = [{ id: 'V0', file: path.join(ROOT, 'contracts', 'original', `${name}.sol`) }];
  const dir = path.join(ROOT, 'contracts', 'obfuscated', name);
  if (fs.existsSync(dir)) {
    for (const f of fs.readdirSync(dir).filter((f) => /^V\d+\.sol$/.test(f)).sort()) {
      list.push({ id: f.replace('.sol', ''), file: path.join(dir, f) });
    }
  }
  return list;
}

function buildVariant(variant, name, opts = {}) {
  const { contracts } = compileFull(fs.readFileSync(variant.file, 'utf8'), opts);
  if (!contracts[name]) throw new Error(`${variant.file} does not define contract ${name}`);
  return contracts[name];
}

module.exports = { contractNames, variantList, buildVariant, ROOT };