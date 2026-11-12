// src/variants.js  -- the V0..V4 ladder. Extend as transformations get implemented.
module.exports = {
  LADDER: {
    V1: ['rename'],
    // V2: ['insert', 'opaque', 'rename'],
    // V3: ['flatten', 'insert', 'opaque', 'rename'],
    // V4: ['flatten', 'insert', 'opaque', 'rename'] + data obfuscation (optional)
  },
  SEED: 1337,
};