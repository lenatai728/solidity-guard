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
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 amount;
        uint256 _s = 5509;
        while (true) {
            if (_s == 4649) {
                totalDeposits += amount;
                emit Deposited(msg.sender, amount);
                break;
            } else if (_s == 5509) {
                require(msg.value > 0, "Zero deposit");
                amount = msg.value;
                balances[msg.sender] += amount;
                _s = _s ^ 0x7ac;
            } else {
                break;
            }
        }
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
        uint256 _s_1 = 5241;
        while (true) {
            if (_s_1 == 4806) {
                _s_1 = _s_1 ^ 0x21e;
            } else if (_s_1 == 8903) {
                fee = amount / 100;
                _s_1 = _s_1 ^ 0x321f;
            } else if (_s_1 == 7001) {
                fee = amount / 20;
                _s_1 = _s_1 ^ 0x99f;
            } else if (_s_1 == 4758) {
                fee = amount / 50;
                _s_1 = _s_1 ^ 0x50;
            } else if (_s_1 == 7054) {
                if (amount >= 1 ether) {
                    _s_1 = _s_1 ^ 0x918;
                } else {
                    _s_1 = _s_1 ^ 0xd7;
                }
            } else if (_s_1 == 4312) {
                return fee;
            } else if (_s_1 == 5241) {
                if (amount >= 10 ether) {
                    _s_1 = _s_1 ^ 0x36be;
                } else {
                    _s_1 = _s_1 ^ 0xff7;
                }
            } else {
                break;
            }
        }
    }
}
