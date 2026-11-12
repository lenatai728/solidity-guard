'use strict';

/** Applies non-overlapping edits to a source file, using BYTE offsets
 *  (solc AST offsets are byte offsets, not JS string indices). */
class SourceEditor {
  constructor(source) {
    this.buf = Buffer.from(source, 'utf8');
    this.edits = [];
  }

  get length() { return this.buf.length; }

  slice(start, end) { return this.buf.subarray(start, end).toString('utf8'); }

  replace(start, end, text) {
    if (!(start >= 0 && end >= start && end <= this.buf.length)) {
      throw new RangeError(`Bad edit range ${start}..${end}`);
    }
    this.edits.push({ start, end, text });
  }

  insert(pos, text) { this.replace(pos, pos, text); }

  _sorted() {
    const s = this.edits
      .map((e, i) => ({ ...e, i }))
      .sort((a, b) => a.start - b.start || a.end - b.end || a.i - b.i);
    for (let k = 1; k < s.length; k++) {
      if (s[k].start < s[k - 1].end) {
        throw new Error(`Overlapping edits: [${s[k - 1].start},${s[k - 1].end}) and [${s[k].start},${s[k].end})`);
      }
    }
    return s;
  }

  apply() {
    const parts = [];
    let cursor = 0;
    for (const e of this._sorted()) {
      parts.push(this.buf.subarray(cursor, e.start), Buffer.from(e.text, 'utf8'));
      cursor = e.end;
    }
    parts.push(this.buf.subarray(cursor));
    return Buffer.concat(parts).toString('utf8');
  }

  /** Text of [start,end) with all edits lying inside that range applied.
   *  (Needed by flattening: copy a statement while renaming identifiers in it.)
   *  Zero-length edits at the boundaries count as inside. */
  sliceWithEdits(start, end) {
    const inside = [];
    for (const e of this.edits) {
      const isInside = e.start >= start && e.end <= end;
      const overlaps = e.start < end && e.end > start;
      if (isInside) inside.push(e);
      else if (overlaps) throw new Error(`Edit [${e.start},${e.end}) partially overlaps slice [${start},${end})`);
    }
    inside.sort((a, b) => a.start - b.start || a.end - b.end);
    const parts = [];
    let cursor = start;
    for (const e of inside) {
      parts.push(this.buf.subarray(cursor, e.start), Buffer.from(e.text, 'utf8'));
      cursor = e.end;
    }
    parts.push(this.buf.subarray(cursor, end));
    return Buffer.concat(parts).toString('utf8');
  }
}

module.exports = { SourceEditor };