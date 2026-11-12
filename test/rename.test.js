'use strict';
const { expect } = require('chai');
const { obfuscate } = require('../src/pipeline');

const FIXTURE = `// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Shadow {
    uint256 private count;
    uint256 public visible;
    function bump(uint256 value) public returns (uint256) {
        count += value;
        { uint256 temp = value + 1; visible += temp; }
        { uint256 temp = value + 2; visible += temp; }
        return helper(value);
    }
    function helper(uint256 value) internal view returns (uint256) {
        uint256 count = value * 2;
        return count + visible;
    }
}`;

describe('Identifier renaming (hard cases)', function () {
  it('renames shadowed / duplicate names, keeps the public interface, stays ABI-compatible', function () {
    const { source, report } = obfuscate(FIXTURE, { steps: ['rename'], seed: 7 });
    expect(source).to.not.match(/\bhelper\b/);
    expect(source).to.not.match(/\btemp\b/);
    expect(source).to.not.match(/\bcount\b/);
    expect(source).to.match(/function bump\(/);
    expect(source).to.match(/uint256 public visible/);
    expect(report.abi).to.equal('compatible');
  });
});