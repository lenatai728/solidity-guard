'use strict';

function stripComments(src) {
  let out = '';
  let i = 0;
  const n = src.length;
  while (i < n) {
    const c = src[i];
    const d = src[i + 1];
    if (c === '/' && d === '/') {
      let j = src.indexOf('\n', i);
      if (j === -1) j = n;
      const text = src.slice(i, j);
      if (/SPDX-License-Identifier/.test(text)) out += text;
      i = j;
      continue;
    }
    if (c === '/' && d === '*') {
      const j = src.indexOf('*/', i + 2);
      if (j === -1) throw new Error('Unterminated block comment');
      out += ' ';
      i = j + 2;
      continue;
    }
    if (c === '"' || c === "'") {
      let j = i + 1;
      while (j < n && src[j] !== c) { if (src[j] === '\\') j++; j++; }
      out += src.slice(i, j + 1);
      i = j + 1;
      continue;
    }
    out += c;
    i++;
  }
  return out;
}

/** Layout normalisation. Default: trim trailing spaces, collapse blank lines.
 *  minify: also drop indentation and all blank lines (safe: Solidity strings cannot span lines). */
function normalizeWhitespace(src, { minify = false } = {}) {
  const out = [];
  for (const raw of src.split(/\r?\n/)) {
    const l = minify ? raw.trim() : raw.replace(/\s+$/, '');
    if (l === '') {
      if (minify) continue;
      if (out.length && out[out.length - 1] === '') continue;
    }
    out.push(l);
  }
  return out.join('\n').trim() + '\n';
}

module.exports = { stripComments, normalizeWhitespace };