'use strict';
const solc = require('solc');

class CompileError extends Error {
  constructor(errors) {
    super(errors.map((e) => e.formattedMessage || e.message).join('\n'));
    this.name = 'CompileError';
    this.errors = errors;
  }
}

function run(source, outputSelection, { optimizer = false, runs = 200, fileName = 'Input.sol' } = {}) {
  const input = {
    language: 'Solidity',
    sources: { [fileName]: { content: source } },
    settings: { optimizer: { enabled: optimizer, runs }, outputSelection },
  };
  const out = JSON.parse(solc.compile(JSON.stringify(input)));
  const all = out.errors || [];
  const errors = all.filter((e) => e.severity === 'error');
  if (errors.length) throw new CompileError(errors);
  return { out, fileName, warnings: all.filter((e) => e.severity === 'warning') };
}

/** Fast: type-checks and returns the AST only (no bytecode). */
function compileAst(source, opts) {
  const { out, fileName } = run(source, { '*': { '': ['ast'] } }, opts);
  return out.sources[fileName].ast;
}

/** Full: ABI + bytecode (this also detects "Stack too deep") + AST. */
function compileFull(source, opts = {}) {
  const { out, fileName, warnings } = run(
    source,
    { '*': { '*': ['abi', 'evm.bytecode.object', 'evm.deployedBytecode.object'], '': ['ast'] } },
    opts
  );
  return {
    contracts: (out.contracts && out.contracts[fileName]) || {},
    ast: out.sources[fileName].ast,
    warnings,
  };
}

module.exports = { compileAst, compileFull, CompileError, solcVersion: () => solc.version() };