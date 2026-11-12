'use strict';

/** Canonical ABI signature. Parameter NAMES of functions are ignored
 *  (renaming them does not change selectors or encoding); event/error names are kept. */
function canon(abi) {
  return abi
    .map((e) => {
      const dropNames = e.type === 'function' || e.type === 'constructor';
      const params = (ps) =>
        (ps || []).map((p) => ({
          ...(dropNames ? {} : { name: p.name }),
          type: p.type,
          indexed: p.indexed,
          components: p.components ? params(p.components) : undefined,
        }));
      return JSON.stringify({
        type: e.type, name: e.name, stateMutability: e.stateMutability, anonymous: e.anonymous,
        inputs: params(e.inputs), outputs: params(e.outputs),
      });
    })
    .sort();
}

function abiCompatible(a, b) {
  const x = canon(a), y = canon(b);
  const missing = x.filter((e) => !y.includes(e));
  const extra = y.filter((e) => !x.includes(e));
  return { ok: !missing.length && !extra.length, missing, extra };
}

module.exports = { abiCompatible };