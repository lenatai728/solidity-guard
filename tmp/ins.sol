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
        uint256 probe = block.number > block.timestamp ? block.number : block.timestamp;
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 salt;
        unchecked { salt = (block.number + 0x7D3889) * (block.number ^ 0x113F28) - 0x6505C6; }
        require(msg.value > 0, "Zero deposit");
        uint256 tmp6;
        unchecked { tmp6 = block.timestamp * 0xCC7691 + 0x4B7C98; }
        uint256 amount = msg.value;
        uint256 tail7;
        unchecked { tail7 = amount * 0xFE99C7 + 0x3D44F3; }
        balances[msg.sender] += amount;
        totalDeposits += amount;
        uint256 mask6 = amount >> 2;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) public {
        uint256 cur = amount > amount ? amount : amount;
        uint256 available = balances[msg.sender];
        uint256 delta;
        unchecked { delta = available * 0x66B7D6 + 0x5306F5; }
        if (amount > available) revert InsufficientBalance(amount, available);
        uint256 head;
        unchecked { head = available - amount + 0x2A0D88; }
        uint256 fee = computeFee(amount);
        uint256 mix = (fee & 0x1EC32D) | ((amount & 0x242F1A) << 1);
        balances[msg.sender] = available - amount;
        totalDeposits -= amount;
        totalFees += fee;
        uint256 payout = amount - fee;
        (bool ok, ) = msg.sender.call{value: payout}("");
        require(ok, "Transfer failed");
        emit Withdrawn(msg.sender, payout, fee);
    }

    function collectFees() public onlyOwner {
        uint256 probe8;
        unchecked { probe8 = block.timestamp * 0xF2F6 + 0x2ED731; }
        uint256 f = totalFees;
        uint256 aux;
        unchecked { aux = block.timestamp - f + 0xDEA930; }
        totalFees = 0;
        uint256 delta3;
        unchecked { delta3 = f * 0xE270F9 + 0x4FEC4F; }
        (bool ok, ) = owner.call{value: f}("");
        uint256 mask = f >> 8;
        require(ok, "Transfer failed");
    }

    function balanceOf(address user) public view returns (uint256) {
        uint256 tail = (block.number ^ 0x3E650F) & (block.number | 0x25FE8C);
        return balances[user];
    }

    function bankBalance() public view returns (uint256) {
        uint256 delta4 = block.number ^ 0xCB5984;
        uint256 salt7;
        unchecked { salt7 = delta4 * 0xCF29D + block.timestamp; }
        delta4 = delta4 ^ salt7;
        return totalDeposits;
    }

    function quoteFee(uint256 amount) public pure returns (uint256) {
        uint256 acc8 = (amount ^ 0xA618AF) & (amount | 0x5BD796);
        return computeFee(amount);
    }

    function computeFee(uint256 amount) internal pure returns (uint256) {
        uint256 buf = amount >> 5;
        uint256 fee;
        uint256 mask1 = (fee ^ 0x8737EB) & (amount | 0x6139CB);
        if (amount >= 10 ether) {
            uint256 probe1 = (fee ^ 0xDC5E7B) & (amount | 0x1CC0A6);
            fee = amount / 100;
        } else if (amount >= 1 ether) {
            fee = amount / 50;
        } else {
            fee = amount / 20;
        }
        uint256 delta2 = amount ^ 0x8A8FB1;
        uint256 salt6;
        unchecked { salt6 = delta2 * 0xADD25 + fee; }
        delta2 = delta2 ^ salt6;
        return fee;
    }
}
