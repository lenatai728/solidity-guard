require('@nomicfoundation/hardhat-toolbox');

/** Hardhat is used only as a local EVM + test runner.
 *  Contracts are compiled by our own solc-js wrapper (src/compiler.js). */
module.exports = {
  solidity: '0.8.24',
  paths: { sources: './hh-sources', tests: './test' },
  networks: { hardhat: { allowUnlimitedContractSize: true } },
  mocha: { timeout: 600000 },
};