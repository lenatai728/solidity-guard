'use strict';
// Byte-offset helpers (solc `src` offsets are UTF-8 byte offsets).
const SIMPLE = new Set(['ExpressionStatement', 'VariableDeclarationStatement', 'Return', 'Break', 'Continue', 'EmitStatement', 'RevertStatement']);
const isWs = (c) => c === 0x20 || c === 0x09 || c === 0x0a || c === 0x0d;

function nodeRange(n) {
  const [s, l] = String(n.src).split(':').map(Number);
  return { start: s, end: s + l };
}

// Range of a statement, extended past its ';' if the AST range stops before it.
function stmtRange(buf, node) {
  const r = nodeRange(node);
  if (SIMPLE.has(node.nodeType) && buf[r.end - 1] !== 0x3b) {
    let i = r.end;
    while (i < buf.length && isWs(buf[i])) i++;
    if (buf[i] === 0x3b) return { start: r.start, end: i + 1 };
  }
  return r;
}

// Renders buf[start,end) with edits applied. Edits may be nested: the text of an
// outer edit may call render() on a sub-range, which applies the inner edits.
// edit = { start, end, text: string | () => string }
function render(buf, start, end, edits) {
  const inside = edits
    .filter((e) => e.start >= start && e.end <= end)
    .sort((a, b) => a.start - b.start || b.end - a.end);
  let out = '';
  let pos = start;
  for (const e of inside) {
    if (e.start < pos) continue; // nested in an edit that was already handled
    out += buf.subarray(pos, e.start).toString('utf8');
    out += typeof e.text === 'function' ? e.text() : e.text;
    pos = e.end;
  }
  return out + buf.subarray(pos, end).toString('utf8');
}

// Non-nested edits only (right to left); overlapping ones are dropped.
function applyEdits(source, edits) {
  let out = Buffer.from(source, 'utf8');
  let limit = Infinity;
  for (const e of [...edits].sort((a, b) => b.start - a.start)) {
    if (e.end > limit) continue;
    out = Buffer.concat([out.subarray(0, e.start), Buffer.from(e.text, 'utf8'), out.subarray(e.end)]);
    limit = e.start;
  }
  return out.toString('utf8');
}

module.exports = { nodeRange, stmtRange, render, applyEdits };