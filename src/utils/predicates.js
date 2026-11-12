'use strict';
const { hex } = require('./snippets');

// Narrow to `bits` bits, then widen back to uint256 so later arithmetic happens in 256 bits (no overflow).
const nar = (e, bits) => `uint256(uint${bits}(${e}))`;

/**
 * Each predicate: a boolean Solidity expression that is TRUE for every uint256 input.
 *  unchecked:true  -> must be evaluated inside `unchecked {}` and its truth relies only on facts that survive
 *                     mod-2^256 wraparound (parity, mod 4: 2 and 4 divide 2^256).
 *  unchecked:false -> bitwise-only, or narrowed so no intermediate value can exceed 2^256 (never reverts).
 * Forbidden here: divisibility by 3,5,7,... of full 256-bit values (broken by wraparound) and
 * "no integer solutions" identities such as 7y^2 - 1 != x^2.
 */
const PREDICATES = [
  { id: 'or-xor-and', unchecked: false, params: [{}],
    build: (a, b) => `((${a} ^ ${b}) | (${a} & ${b})) == (${a} | ${b})` },
  { id: 'xor-or-and-not', unchecked: false, params: [{}],
    build: (a, b) => `((${a} | ${b}) & ~(${a} & ${b})) == (${a} ^ ${b})` },
  { id: 'and-le-or', unchecked: false, params: [{}],
    build: (a, b) => `(${a} & ${b}) <= (${a} | ${b})` },
  { id: 'or-not-max', unchecked: false, params: [{}],
    build: (a) => `(${a} | ~${a}) == type(uint256).max` },

  // n(n+1) is even. T < 2^128 so T*(T+1) < 2^256.
  { id: 'consecutive-even', unchecked: false, params: [{ bits: 32 }, { bits: 64 }, { bits: 128 }],
    build: (a, b, p) => { const T = nar(a, p.bits); return `((${T} * (${T} + 1)) % 2) == 0`; } },
  // three consecutive integers contain a multiple of 3. T < 2^64 so the product < 2^193.
  { id: 'three-consecutive-mod3', unchecked: false, params: [{ bits: 16 }, { bits: 32 }, { bits: 64 }],
    build: (a, b, p) => { const T = nar(a, p.bits); return `((${T} * (${T} + 1) * (${T} + 2)) % 3) == 0`; } },
  // (T-1)T(T+1) is divisible by 6; T^3 >= T so the subtraction cannot underflow.
  { id: 'cube-minus-self-mod6', unchecked: false, params: [{ bits: 16 }, { bits: 32 }, { bits: 64 }],
    build: (a, b, p) => { const T = nar(a, p.bits); return `(((${T} * ${T} * ${T}) - ${T}) % 6) == 0`; } },
  // squares are 0 or 1 mod 4; T < 2^128 so T*T < 2^256.
  { id: 'square-mod4', unchecked: false, params: [{ bits: 32 }, { bits: 64 }, { bits: 128 }],
    build: (a, b, p) => { const T = nar(a, p.bits); return `((${T} * ${T}) % 4) < 2`; } },
  // squares are 0, 1 or 4 mod 8, so never 2,3,5,6,7.
  { id: 'square-mod8', unchecked: false, params: [{ k: 2 }, { k: 3 }, { k: 5 }, { k: 6 }, { k: 7 }],
    build: (a, b, p) => { const T = nar(a, 64); return `((${T} * ${T}) % 8) != ${p.k}`; } },
  // (u+v)^2 = u^2 + 2uv + v^2 >= u^2 + v^2; u,v < 2^64 so everything < 2^131.
  { id: 'sum-square-ge', unchecked: false, params: [{ bits: 32 }, { bits: 64 }],
    build: (a, b, p) => {
      const U = nar(a, p.bits); const V = nar(b, p.bits);
      return `((${U} + ${V}) * (${U} + ${V})) >= ((${U} * ${U}) + (${V} * ${V}))`;
    } },
  // parity of a product = product of parities.
  { id: 'product-parity', unchecked: false, params: [{ bits: 32 }, { bits: 64 }],
    build: (a, b, p) => {
      const U = nar(a, p.bits); const V = nar(b, p.bits);
      return `((${U} * ${V}) % 2) == ((${U} % 2) * (${V} % 2))`;
    } },

  // ---- wraparound-based (evaluate inside unchecked): only parity / mod 4, since 2 | 2^256 and 4 | 2^256 ----
  { id: 'u-parity', unchecked: true, params: [{}],
    build: (a) => `((${a} * (${a} + 1)) % 2) == 0` },
  { id: 'u-square-mod4', unchecked: true, params: [{}],
    build: (a) => `((${a} * ${a}) % 4) < 2` },
  { id: 'u-odd-product', unchecked: true, params: [{}],
    build: (a, b) => `(((${a} | 1) * (${b} | 1)) % 2) == 1` },
];

function buildPredicate(pool, rng) {
  const def = PREDICATES[Math.floor(rng() * PREDICATES.length)];
  const p = def.params[Math.floor(rng() * def.params.length)];
  const a = pool.pick();
  const b = pool.pick();
  return { id: def.id, unchecked: def.unchecked, expr: def.build(a, b, p) };
}

/** Code for a branch that never executes. Only writes to uint256 locals/params already in scope. */
function deadCode({ pool, rng }) {
  const K = () => hex(rng);
  const options = [() => 'revert();'];
  if (pool.writable.length) {
    const w = pool.writable[Math.floor(rng() * pool.writable.length)].name;
    options.push(
      () => `${w} = ~${w};`,
      () => `${w} = ${w} ^ ${K()};`,
      // note: number literals are not allowed in abi.encodePacked, hence the explicit cast
      () => `${w} = uint256(keccak256(abi.encodePacked(${w}, uint256(${K()}))));`
    );
  }
  return options[Math.floor(rng() * options.length)]();
}

module.exports = { PREDICATES, buildPredicate, deadCode };