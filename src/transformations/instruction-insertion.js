'use strict';
const { transformFunctions } = require('../utils/function-transform');
const { makePool } = require('../utils/scope-analysis');
const { garbage } = require('../utils/snippets');

function planFunction({ points, mutability, rng, fresh, options, indent }) {
  return points.map((p) => {
    const pool = makePool(p.vars, mutability, rng);
    const ind = indent(p.at);
    const lines = garbage({ pool, fresh, rng, scoped: Boolean(options.scopeGarbage) });
    return { at: p.at, text: lines.join('\n' + ind) + '\n' + ind, mode: 'garbage' };
  });
}

module.exports = {
  name: 'insert',
  apply: (source, options = {}) => transformFunctions(source, { options, planFunction }),
};