'use strict';
const { expect } = require('chai');
const { ethers } = require('hardhat');
const { contractNames, variantList, buildVariant } = require('./helpers/variants');
const { makeCtx } = require('./helpers/harness');
const scenarios = require('./scenarios');

describe('Functional equivalence: V0 (original) vs obfuscated variants', function () {
  for (const name of contractNames()) {
    describe(name, function () {
      const scenario = scenarios[name];
      if (!scenario) { it.skip(`no scenario defined for ${name}`); return; }
      const variants = variantList(name);
      const traces = {};
      const traceOf = async (v) => {
        if (!traces[v.id]) traces[v.id] = await scenario(await makeCtx(ethers, buildVariant(v, name)));
        return traces[v.id];
      };

      it('V0 baseline is non-trivial (has reverts and events)', async function () {
        const base = await traceOf(variants[0]);
        expect(base.some((s) => s.ok === false), 'no reverting step').to.equal(true);
        expect(base.some((s) => s.events && s.events.length > 0), 'no event step').to.equal(true);
      });

      for (const v of variants.slice(1)) {
        it(`${v.id} behaves exactly like V0`, async function () {
          expect(await traceOf(v)).to.deep.equal(await traceOf(variants[0]));
        });
      }
    });
  }
});