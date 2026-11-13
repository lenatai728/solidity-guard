// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleBank {
    address public owner;
    uint256 public totalFees;
    mapping(address => uint256) private a1;
    uint256 private b1;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 payout, uint256 fee);
    error InsufficientBalance(uint256 requested, uint256 available);
    error NotOwner();

    modifier c1() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function deposit() public payable {
        require(msg.value > 0, "Zero deposit");
        uint256 d1 = msg.value;
        a1[msg.sender] += d1;
        b1 += d1;
        emit Deposited(msg.sender, d1);
    }

    function withdraw(uint256 e1) public {
        uint256 f1 = a1[msg.sender];
        if (e1 > f1) revert InsufficientBalance(e1, f1);
        uint256 g1 = n1(e1);
        a1[msg.sender] = f1 - e1;
        b1 -= e1;
        totalFees += g1;
        uint256 h1 = e1 - g1;
        (bool i1, ) = msg.sender.call{value: h1}("");
        require(i1, "Transfer failed");
        emit Withdrawn(msg.sender, h1, g1);
    }

    function collectFees() public c1 {
        uint256 j1 = totalFees;
        totalFees = 0;
        (bool k1, ) = owner.call{value: j1}("");
        require(k1, "Transfer failed");
    }

    function balanceOf(address l1) public view returns (uint256) {
        return a1[l1];
    }

    function bankBalance() public view returns (uint256) {
        return b1;
    }

    function quoteFee(uint256 m1) public pure returns (uint256) {
        return n1(m1);
    }

    function n1(uint256 o1) internal pure returns (uint256) {
        uint256 p1;
        if (o1 >= 10 ether) {
            p1 = o1 / 100;
        } else if (o1 >= 1 ether) {
            p1 = o1 / 50;
        } else {
            p1 = o1 / 20;
        }
        return p1;
    }
}
