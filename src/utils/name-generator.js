'use strict';

function mulberry32(a) {
  return function () {
    a |= 0; a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

const seqName = (n) => String.fromCharCode(97 + (n % 26)) + (Math.floor(n / 26) + 1); // a1,b1,...,z1,a2
const confusable = (rng) => {
  const len = 8 + Math.floor(rng() * 5);
  let s = rng() < 0.5 ? 'I' : 'l';
  for (let i = 1; i < len; i++) s += rng() < 0.5 ? 'I' : 'l';
  return s;
};

/** Generates fresh identifiers that are guaranteed not to appear in `used`.
 *  styles: 'seq' (a1,b1..), 'hex' (_0x3fa21c), 'conf' (IlIlllIl) */
class NameGenerator {
  constructor({ style = 'seq', seed = 1, used = new Set() } = {}) {
    this.style = style;
    this.rng = mulberry32(seed);
    this.used = used;
    this.counter = 0;
  }

  next() {
    for (;;) {
      let name;
      if (this.style === 'seq') name = seqName(this.counter++);
      else if (this.style === 'hex') name = '_0x' + Math.floor(this.rng() * 0xffffff).toString(16).padStart(6, '0');
      else if (this.style === 'conf') name = confusable(this.rng);
      else throw new Error(`Unknown name style "${this.style}" (use seq | hex | conf)`);
      if (!this.used.has(name)) { this.used.add(name); return name; }
    }
  }
}

module.exports = { NameGenerator, mulberry32 };