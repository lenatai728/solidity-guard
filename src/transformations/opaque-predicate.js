'use strict';
const { transformFunctions } = require('../utils/function-transform');
const { makePool } = require('../utils/scope-analysis');
const { buildPredicate, deadCode } = require('../utils/predicates');

// statements that can be wrapped in a block without changing variable scope
const WRAPPABLE = new Set(['ExpressionStatement', 'EmitStatement', 'RevertStatement', 'Return', 'Break', 'Continue']);

// A generated statement must end in ';' or '}'.
function terminate(s) {
  const t = String(s).trimEnd();
  return /[;}]$/.test(t) ? t : t + ';';
}

// If the AST range of a statement stops before its ';', extend it past the ';'.
// Does nothing when the range already ends in ';' or '}', or when no ';' follows.
function endIncludingSemicolon(buf, end) {
  if (!buf || end <= 0 || end > buf.length) return end;
  const last = buf[end - 1];
  if (last === 0x3b || last === 0x7d) return end;
  let i = end;
  while (i < buf.length && (buf[i] === 0x20 || buf[i] === 0x09 || buf[i] === 0x0a || buf[i] === 0x0d)) i++;
  return buf[i] === 0x3b ? i + 1 : end;
}

function planFunction({ points, mutability, rng, fresh, options, indent, buf }) {
  const wrapRate = options.wrapRate ?? 0.5;
  const out = [];
  for (const p of points) {
    const pool = makePool(p.vars, mutability, rng);
    if (!pool.hasVars()) continue; // nothing to build a predicate from
    const pred = buildPredicate(pool, rng);
    const dead = terminate(deadCode({ pool, rng }));
    const nl = '\n' + indent(p.at);

    let head = '';
    let pos = pred.expr;
    let neg = `!(${pred.expr})`;
    if (pred.unchecked || rng() < 0.3) {
      const P = fresh('p');
      head = pred.unchecked
        ? `bool ${P};${nl}unchecked { ${P} = ${pred.expr}; }${nl}`
        : `bool ${P} = ${pred.expr};${nl}`;
      pos = P;
      neg = `!${P}`;
    }

    if (WRAPPABLE.has(p.stmt.nodeType) && rng() < wrapRate) {
      out.push({
        at: p.at,
        text: `${head}if (${pos}) { `,
        endAt: endIncludingSemicolon(buf, p.end),
        endText: ` } else { ${dead} }`,
        mode: 'wrap',
      });
    } else {
      out.push({ at: p.at, text: `${head}if (${neg}) {${nl}    ${dead}${nl}}${nl}`, mode: 'bogus' });
    }
  }
  return out;
}

module.exports = {
  name: 'opaque',
  apply: (source, options = {}) => {
    const buf = Buffer.from(source, 'utf8'); // solc offsets are UTF-8 byte offsets
    return transformFunctions(source, {
      options,
      planFunction: (args) => planFunction({ ...args, buf }),
    });
  },
};