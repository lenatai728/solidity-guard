'use strict';

/** Depth-first walk over every AST node (objects with a string `nodeType`).
 *  visit(node, parentNode) may return false to skip the node's children. */
function walk(node, visit, parent = null) {
  if (Array.isArray(node)) {
    for (const n of node) walk(n, visit, parent);
    return;
  }
  if (!node || typeof node !== 'object') return;
  let nextParent = parent;
  if (typeof node.nodeType === 'string') {
    if (visit(node, parent) === false) return;
    nextParent = node;
  }
  for (const key of Object.keys(node)) {
    const v = node[key];
    if (v && typeof v === 'object') walk(v, visit, nextParent);
  }
}

/** solc "start:length:fileIndex" -> {start, end}. Offsets are BYTES (UTF-8). */
function parseSrc(src) {
  const [s, l] = src.split(':').map(Number);
  return { start: s, end: s + l };
}

const byteLen = (str) => Buffer.byteLength(str, 'utf8');

module.exports = { walk, parseSrc, byteLen };