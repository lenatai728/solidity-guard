'use strict';

const WORDS = ['tmp', 'aux', 'mask', 'salt', 'acc', 'delta', 'chk', 'mix', 'buf', 'cur', 'tail', 'head', 'scratch', 'probe'];

/** Fresh identifier generator for inserted locals.
 *  style 'natural'  -> plausible names (tmp, mask3, ...)   style 'prefixed' -> _g1, _p2 ... */
function makeNamer(source, style = 'natural', rng = Math.random) {
  if (style !== 'natural' && style !== 'prefixed') {
    throw new Error(`Unknown insert-names style "${style}" (use natural | prefixed)`);
  }
  const used = new Set(source.match(/[A-Za-z_$][A-Za-z0-9_$]*/g) || []);
  let counter = 0;
  return (kind = 'g') => {
    for (let tries = 0; ; tries++) {
      let name;
      if (style === 'prefixed') name = `_${kind}${++counter}`;
      else {
        const w = WORDS[Math.floor(rng() * WORDS.length)];
        name = tries < 30 ? w + (rng() < 0.4 ? '' : String(1 + Math.floor(rng() * 9))) : `${w}${100 + counter++}`;
      }
      if (!used.has(name)) { used.add(name); return name; }
    }
  };
}

/** random hex literal in [1, max] (<= 0xFFFFFF so literals never overflow anything) */
const hex = (rng, max = 0xffffff) => '0x' + (1 + Math.floor(rng() * max)).toString(16).toUpperCase();

/**
 * Stage A: harmless redundant computation. Returns an array of source lines.
 * Reads only the pool (locals/params/block.*), writes only fresh locals; arithmetic that could overflow is
 * wrapped in `unchecked`, so it can never revert. `%` always has a non-zero divisor (`b | 1`).
 */
function garbage({ pool, fresh, rng, scoped = false }) {
  const K = () => hex(rng);
  const S = () => 1 + Math.floor(rng() * 8);
  const A = pool.pick();
  const B = pool.pick();
  let lines;

  if (A === null) {
    const g = fresh('g');
    lines = [`uint256 ${g} = uint256(${K()}) * ${K()} + ${K()};`]; // <= 2^48, cannot overflow
  } else {
    const templates = [
      () => { const g = fresh('g'); return [`uint256 ${g} = (${A} ^ ${K()}) & (${B} | ${K()});`]; },
      () => { const g = fresh('g'); return [`uint256 ${g};`, `unchecked { ${g} = ${A} * ${K()} + ${K()}; }`]; },
      () => { const g = fresh('g'); return [`uint256 ${g} = ${A} >> ${S()};`]; },
      () => { const g = fresh('g'); return [`uint256 ${g};`, `unchecked { ${g} = (${A} + ${K()}) * (${B} ^ ${K()}) - ${K()}; }`]; },
      () => {
        const g = fresh('g'); const h = fresh('g');
        return [`uint256 ${g} = ${A} ^ ${K()};`, `uint256 ${h};`,
                `unchecked { ${h} = ${g} * ${K()} + ${B}; }`, `${g} = ${g} ^ ${h};`];
      },
      () => { const g = fresh('g'); return [`uint256 ${g} = (${A} & ${K()}) | ((${B} & ${K()}) << ${S()});`]; },
      () => { const g = fresh('g'); return [`uint256 ${g} = ${A} % (${B} | 1);`]; },
      () => { const g = fresh('g'); return [`uint256 ${g};`, `unchecked { ${g} = ${A} - ${B} + ${K()}; }`]; },
      () => { const g = fresh('g'); return [`uint256 ${g} = ${A} > ${B} ? ${A} : ${B};`]; },
    ];
    lines = templates[Math.floor(rng() * templates.length)]();
  }
  return scoped ? [`{ ${lines.join(' ')} }`] : lines; // scoped: frees stack slots at the closing brace
}

module.exports = { makeNamer, garbage, hex };