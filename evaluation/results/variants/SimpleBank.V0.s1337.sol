// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SimpleBank - deposits, withdrawals with tiered fee
contract SimpleBank {
    address public owner;
    uint256 public totalFees;
    mapping(address => uint256) private balances;
    uint256 private totalDeposits;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 payout, uint256 fee);
    error InsufficientBalance(uint256 requested, uint256 available);
    error NotOwner();

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function deposit() public payable {
        require(msg.value > 0, "Zero deposit");
        uint256 amount = msg.value;
        balances[msg.sender] += amount;
        totalDeposits += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) public {
        uint256 available = balances[msg.sender];
        if (amount > available) revert InsufficientBalance(amount, available);
        uint256 fee = computeFee(amount);
        balances[msg.sender] = available - amount;
        totalDeposits -= amount;
        totalFees += fee;
        uint256 payout = amount - fee;
        (bool ok, ) = msg.sender.call{value: payout}("");
        require(ok, "Transfer failed");
        emit Withdrawn(msg.sender, payout, fee);
    }

    function collectFees() public onlyOwner {
        uint256 f = totalFees;
        totalFees = 0;
        (bool ok, ) = owner.call{value: f}("");
        require(ok, "Transfer failed");
    }

    function balanceOf(address user) public view returns (uint256) {
        return balances[user];
    }

    function bankBalance() public view returns (uint256) {
        return totalDeposits;
    }

    function quoteFee(uint256 amount) public pure returns (uint256) {
        return computeFee(amount);
    }

    function computeFee(uint256 amount) internal pure returns (uint256) {
        uint256 fee;
        if (amount >= 10 ether) {
            fee = amount / 100;
        } else if (amount >= 1 ether) {
            fee = amount / 50;
        } else {
            fee = amount / 20;
        }
        return fee;
    }
}