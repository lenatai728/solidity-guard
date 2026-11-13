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
        bool d1 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 5;
        if (!d1) {
            revert();
        }
        uint256 e1;
        if (!(((uint256(uint32(e1)) * uint256(uint32(e1))) % 4) < 2)) {
            e1 = e1 ^ 0x65E4F8;
        }
        unchecked { e1 = (block.number + 0x5BC726) * (block.timestamp ^ 0x2C576C) - 0x76DE1A; }
        owner = msg.sender;
    }

    function deposit() public payable {
        require(msg.value > 0, "Zero deposit");
        uint256 f1 = block.timestamp ^ 0x43A9C9;
        bool g1;
        unchecked { g1 = ((block.number * (block.number + 1)) % 2) == 0; }
        if (!g1) {
            f1 = ~f1;
        }
        uint256 h1;
        if (!((f1 & f1) <= (f1 | f1))) {
            f1 = f1 ^ 0x2CDE84;
        }
        unchecked { h1 = f1 * 0x4C9509 + block.number; }
        f1 = f1 ^ h1;
        uint256 i1 = msg.value;
        a1[msg.sender] += i1;
        uint256 j1 = i1 ^ 0x7CD165;
        uint256 k1;
        unchecked { k1 = j1 * 0xF0707B + block.number; }
        bool l1 = ((i1 ^ j1) | (i1 & j1)) == (i1 | j1);
        if (l1) { j1 = j1 ^ k1; } else { revert(); }
        b1 += i1;
        if (!(((i1 | k1) & ~(i1 & k1)) == (i1 ^ k1))) {
            revert();
        }
        uint256 m1;
        unchecked { m1 = i1 - block.number + 0xCFB189; }
        emit Deposited(msg.sender, i1);
    }

    function withdraw(uint256 n1) public {
        uint256 o1 = a1[msg.sender];
        uint256 p1;
        unchecked { p1 = o1 - o1 + 0xCAE92F; }
        if (n1 > o1) revert InsufficientBalance(n1, o1);
        uint256 q1 = j2(n1);
        uint256 r1 = (q1 ^ 0x54ADBE) & (q1 | 0x2F49E8);
        if (((p1 ^ n1) | (p1 & n1)) == (p1 | n1)) { a1[msg.sender] = o1 - n1; } else { revert(); }
        if ((block.timestamp & q1) <= (block.timestamp | q1)) { b1 -= n1; } else { r1 = ~r1; }
        totalFees += q1;
        uint256 s1 = n1 - q1;
        (bool t1, ) = msg.sender.call{value: s1}("");
        if ((s1 & r1) <= (s1 | r1)) { require(t1, "Transfer failed"); } else { s1 = uint256(keccak256(abi.encodePacked(s1, uint256(0x2A5DD9)))); }
        bool u1 = ((uint256(uint16(block.timestamp)) * (uint256(uint16(block.timestamp)) + 1) * (uint256(uint16(block.timestamp)) + 2)) % 3) == 0;
        if (u1) { emit Withdrawn(msg.sender, s1, q1); } else { revert(); }
    }

    function collectFees() public c1 {
        uint256 v1 = totalFees;
        if (!((v1 | ~v1) == type(uint256).max)) {
            v1 = v1 ^ 0xB42AAE;
        }
        uint256 w1 = v1 % (v1 | 1);
        bool x1 = ((uint256(uint64(v1)) * (uint256(uint64(v1)) + 1)) % 2) == 0;
        if (x1) { totalFees = 0; } else { revert(); }
        if (!(((uint256(uint64(block.timestamp)) + uint256(uint64(v1))) * (uint256(uint64(block.timestamp)) + uint256(uint64(v1)))) >= ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) + (uint256(uint64(v1)) * uint256(uint64(v1)))))) {
            w1 = ~w1;
        }
        (bool y1, ) = owner.call{value: v1}("");
        bool z1;
        unchecked { z1 = ((v1 * v1) % 4) < 2; }
        if (z1) { require(y1, "Transfer failed"); } else { v1 = v1 ^ 0x859EC3; }
    }

    function balanceOf(address a2) public view returns (uint256) {
        uint256 b2 = block.number ^ 0x9B3B3E;
        if (!((block.number | ~block.number) == type(uint256).max)) {
            b2 = b2 ^ 0xD4C0A5;
        }
        uint256 c2;
        if (!(((uint256(uint64(c2)) * uint256(uint64(b2))) % 2) == ((uint256(uint64(c2)) % 2) * (uint256(uint64(b2)) % 2)))) {
            b2 = uint256(keccak256(abi.encodePacked(b2, uint256(0xAF3013))));
        }
        unchecked { c2 = b2 * 0x582E20 + block.timestamp; }
        b2 = b2 ^ c2;
        bool d2 = ((uint256(uint64(c2)) * uint256(uint64(c2))) % 8) != 6;
        if (d2) { return a1[a2]; } else { b2 = uint256(keccak256(abi.encodePacked(b2, uint256(0xC86D5F)))); }
    }

    function bankBalance() public view returns (uint256) {
        if (!(((uint256(uint128(block.timestamp)) * uint256(uint128(block.timestamp))) % 4) < 2)) {
            revert();
        }
        uint256 e2;
        bool f2 = ((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1) * (uint256(uint32(block.number)) + 2)) % 3) == 0;
        if (!f2) {
            e2 = uint256(keccak256(abi.encodePacked(e2, uint256(0x9706FB))));
        }
        unchecked { e2 = (block.number + 0x7C75D3) * (block.number ^ 0xC27976) - 0xA86F41; }
        bool g2 = ((e2 ^ e2) | (e2 & e2)) == (e2 | e2);
        if (g2) { return b1; } else { revert(); }
    }

    function quoteFee(uint256 h2) public pure returns (uint256) {
        uint256 i2;
        if (!(((uint256(uint32(i2)) + uint256(uint32(i2))) * (uint256(uint32(i2)) + uint256(uint32(i2)))) >= ((uint256(uint32(i2)) * uint256(uint32(i2))) + (uint256(uint32(i2)) * uint256(uint32(i2)))))) {
            h2 = uint256(keccak256(abi.encodePacked(h2, uint256(0xA799EE))));
        }
        unchecked { i2 = h2 - h2 + 0xE9FD7C; }
        return j2(h2);
    }

    function j2(uint256 k2) internal pure returns (uint256) {
        uint256 l2;
        bool m2 = (l2 | ~l2) == type(uint256).max;
        if (!m2) {
            l2 = ~l2;
        }
        if (k2 >= 10 ether) {
            if (!((((uint256(uint16(k2)) * uint256(uint16(k2)) * uint256(uint16(k2))) - uint256(uint16(k2))) % 6) == 0)) {
                k2 = uint256(keccak256(abi.encodePacked(k2, uint256(0xCA9FEA))));
            }
            l2 = k2 / 100;
        } else if (k2 >= 1 ether) {
            bool n2 = ((uint256(uint128(l2)) * (uint256(uint128(l2)) + 1)) % 2) == 0;
            if (n2) { l2 = k2 / 50; } else { l2 = uint256(keccak256(abi.encodePacked(l2, uint256(0x75EE76)))); }
        } else {
            uint256 o2 = k2 % (l2 | 1);
            l2 = k2 / 20;
        }
        uint256 p2;
        unchecked { p2 = l2 - l2 + 0xF16FD; }
        if (((uint256(uint64(p2)) + uint256(uint64(l2))) * (uint256(uint64(p2)) + uint256(uint64(l2)))) >= ((uint256(uint64(p2)) * uint256(uint64(p2))) + (uint256(uint64(l2)) * uint256(uint64(l2))))) { return l2; } else { p2 = p2 ^ 0x8D9DDB; }
    }
}
