'use strict';
const solc = require('solc');

// Returns { ast, contracts } for a single-file source. Throws on compile errors.
// astOnly: skip ABI/bytecode (faster; used by the attack scripts).
function compile(source, { optimize = false, runs = 200, astOnly = false } = {}) {
  const input = {
    language: 'Solidity',
    sources: { 'input.sol': { content: source } },
    settings: {
      optimizer: { enabled: optimize, runs },
      metadata: { bytecodeHash: 'none' },
      outputSelection: {
        '*': astOnly
          ? { '': ['ast'] }
          : { '': ['ast'], '*': ['abi', 'evm.bytecode.object', 'evm.deployedBytecode.object'] },
      },
    },
  };
  const out = JSON.parse(solc.compile(JSON.stringify(input)));
  const errors = (out.errors || []).filter((e) => e.severity === 'error');
  if (errors.length) throw new Error(errors.map((e) => e.formattedMessage).join('\n').slice(0, 800));
  return { ast: out.sources['input.sol'].ast, contracts: (out.contracts || {})['input.sol'] };
}

module.exports = { compile };