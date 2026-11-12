// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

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
        if (!(((block.timestamp ^ block.timestamp) | (block.timestamp & block.timestamp)) == (block.timestamp | block.timestamp))) {
            revert();
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        if (!(((uint256(uint16(block.number)) * (uint256(uint16(block.number)) + 1) * (uint256(uint16(block.number)) + 2)) % 3) == 0)) {
            revert();
        }
        require(msg.value > 0, "Zero deposit");
        uint256 amount = msg.value;
        if (!(((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1)) % 2) == 0)) {
            revert();
        }
        balances[msg.sender] += amount;
        totalDeposits += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) public {
        if (!((amount & amount) <= (amount | amount))) {
            revert();
        }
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
        bool delta3;
        unchecked { delta3 = ((block.number * (block.number + 1)) % 2) == 0; }
        if (!delta3) {
            revert();
        }
        uint256 f = totalFees;
        totalFees = 0;
        (bool ok, ) = owner.call{value: f}("");
        require(ok, "Transfer failed");
    }

    function balanceOf(address user) public view returns (uint256) {
        if (!(((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 6)) {
            revert();
        }
        return balances[user];
    }

    function bankBalance() public view returns (uint256) {
        if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1)) % 2) == 0)) {
            revert();
        }
        return totalDeposits;
    }

    function quoteFee(uint256 amount) public pure returns (uint256) {
        if (!(((amount ^ amount) | (amount & amount)) == (amount | amount))) {
            amount = amount ^ 0x4B2C0A;
        }
        return computeFee(amount);
    }

    function computeFee(uint256 amount) internal pure returns (uint256) {
        bool delta2;
        unchecked { delta2 = (((amount | 1) * (amount | 1)) % 2) == 1; }
        if (!delta2) {
            amount = amount ^ 0x8628D0;
        }
        uint256 fee;
        if (!((fee | ~fee) == type(uint256).max)) {
            revert();
        }
        if (amount >= 10 ether) {
            fee = amount / 100;
        } else if (amount >= 1 ether) {
            fee = amount / 50;
        } else {
            bool delta6 = (fee | ~fee) == type(uint256).max;
            if (!delta6) {
                revert();
            }
            fee = amount / 20;
        }
        if (!(((uint256(uint64(fee)) + uint256(uint64(amount))) * (uint256(uint64(fee)) + uint256(uint64(amount)))) >= ((uint256(uint64(fee)) * uint256(uint64(fee))) + (uint256(uint64(amount)) * uint256(uint64(amount)))))) {
            fee = uint256(keccak256(abi.encodePacked(fee, uint256(0x6C3AD))));
        }
        return fee;
    }
}
