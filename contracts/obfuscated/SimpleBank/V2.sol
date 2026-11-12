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
        uint256 d1 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        if ((d1 | ~d1) == type(uint256).max) { owner = msg.sender; } else { revert(); }
    }

    function deposit() public payable {
        uint256 e1;
        unchecked { e1 = block.number * 0x6505C6 + 0xC46131; }
        require(msg.value > 0, "Zero deposit");
        bool f1 = (((uint256(uint32(e1)) * uint256(uint32(e1)) * uint256(uint32(e1))) - uint256(uint32(e1))) % 6) == 0;
        if (!f1) {
            e1 = e1 ^ 0x1869BA;
        }
        uint256 g1 = msg.value;
        uint256 h1 = (g1 & 0x3499AB) | ((block.number & 0xA87B2F) << 5);
        bool i1;
        unchecked { i1 = (((g1 | 1) * (h1 | 1)) % 2) == 1; }
        if (i1) { a1[msg.sender] += g1; } else { e1 = uint256(keccak256(abi.encodePacked(e1, uint256(0xE95DCE)))); }
        uint256 j1 = g1 % (g1 | 1);
        if (!(((uint256(uint64(h1)) + uint256(uint64(e1))) * (uint256(uint64(h1)) + uint256(uint64(e1)))) >= ((uint256(uint64(h1)) * uint256(uint64(h1))) + (uint256(uint64(e1)) * uint256(uint64(e1)))))) {
            j1 = uint256(keccak256(abi.encodePacked(j1, uint256(0x8C48BF))));
        }
        b1 += g1;
        uint256 k1 = g1 >> 2;
        bool l1;
        unchecked { l1 = ((e1 * e1) % 4) < 2; }
        if (!l1) {
            h1 = uint256(keccak256(abi.encodePacked(h1, uint256(0xDE0C6A))));
        }
        emit Deposited(msg.sender, g1);
    }

    function withdraw(uint256 m1) public {
        uint256 n1;
        unchecked { n1 = m1 - block.number + 0xEF96C4; }
        uint256 o1 = a1[msg.sender];
        uint256 p1;
        if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1)) % 2) == 0)) {
            revert();
        }
        unchecked { p1 = m1 * 0x66B7D6 + 0x5306F5; }
        if (m1 > o1) revert InsufficientBalance(m1, o1);
        uint256 q1 = l2(m1);
        a1[msg.sender] = o1 - m1;
        uint256 r1;
        unchecked { r1 = o1 - m1 + 0xE4DB7D; }
        bool s1;
        unchecked { s1 = (((p1 | 1) * (r1 | 1)) % 2) == 1; }
        if (!s1) {
            o1 = o1 ^ 0x116DA9;
        }
        b1 -= m1;
        totalFees += q1;
        bool t1 = (((uint256(uint32(n1)) * uint256(uint32(n1)) * uint256(uint32(n1))) - uint256(uint32(n1))) % 6) == 0;
        if (!t1) {
            p1 = p1 ^ 0x342C5D;
        }
        uint256 u1 = m1 - q1;
        uint256 v1 = m1 >> 1;
        bool w1;
        unchecked { w1 = (((o1 | 1) * (r1 | 1)) % 2) == 1; }
        if (!w1) {
            v1 = ~v1;
        }
        (bool x1, ) = msg.sender.call{value: u1}("");
        require(x1, "Transfer failed");
        emit Withdrawn(msg.sender, u1, q1);
    }

    function collectFees() public c1 {
        bool y1 = ((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1)) % 2) == 0;
        if (!y1) {
            revert();
        }
        uint256 z1;
        if (!((z1 & z1) <= (z1 | z1))) {
            z1 = uint256(keccak256(abi.encodePacked(z1, uint256(0xEA138))));
        }
        unchecked { z1 = block.timestamp * 0xF2F6 + 0x2ED731; }
        uint256 a2 = totalFees;
        totalFees = 0;
        (bool b2, ) = owner.call{value: a2}("");
        uint256 c2;
        if (!(((uint256(uint64(a2)) + uint256(uint64(a2))) * (uint256(uint64(a2)) + uint256(uint64(a2)))) >= ((uint256(uint64(a2)) * uint256(uint64(a2))) + (uint256(uint64(a2)) * uint256(uint64(a2)))))) {
            a2 = uint256(keccak256(abi.encodePacked(a2, uint256(0x96A223))));
        }
        unchecked { c2 = block.timestamp - a2 + 0x3886C2; }
        if (!(((block.timestamp ^ block.number) | (block.timestamp & block.number)) == (block.timestamp | block.number))) {
            z1 = uint256(keccak256(abi.encodePacked(z1, uint256(0x1ADAB1))));
        }
        require(b2, "Transfer failed");
    }

    function balanceOf(address d2) public view returns (uint256) {
        uint256 e2 = block.number ^ 0xAB47BB;
        if (!((e2 & block.number) <= (e2 | block.number))) {
            e2 = e2 ^ 0xA345E6;
        }
        uint256 f2;
        bool g2 = (((uint256(uint64(block.number)) * uint256(uint64(block.number)) * uint256(uint64(block.number))) - uint256(uint64(block.number))) % 6) == 0;
        if (!g2) {
            e2 = e2 ^ 0xD937DB;
        }
        unchecked { f2 = e2 * 0x3C0BEB + block.number; }
        e2 = e2 ^ f2;
        return a1[d2];
    }

    function bankBalance() public view returns (uint256) {
        if (!(((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2)) {
            revert();
        }
        uint256 h2 = block.number >> 3;
        if (((h2 ^ h2) | (h2 & h2)) == (h2 | h2)) { return b1; } else { h2 = ~h2; }
    }

    function quoteFee(uint256 i2) public pure returns (uint256) {
        if (!(((uint256(uint64(i2)) * uint256(uint64(i2))) % 4) < 2)) {
            i2 = i2 ^ 0xCCAD64;
        }
        uint256 j2;
        if (!(((j2 | i2) & ~(j2 & i2)) == (j2 ^ i2))) {
            i2 = ~i2;
        }
        unchecked { j2 = (i2 + 0xD238DC) * (i2 ^ 0x4ED5BD) - 0xE476FE; }
        bool k2 = ((uint256(uint32(j2)) * (uint256(uint32(j2)) + 1)) % 2) == 0;
        if (!k2) {
            i2 = i2 ^ 0x40CDDE;
        }
        return l2(i2);
    }

    function l2(uint256 m2) internal pure returns (uint256) {
        uint256 n2;
        uint256 o2 = (n2 ^ 0x6DDE08) & (n2 | 0xDF22ED);
        if (m2 >= 10 ether) {
            bool p2 = ((o2 | o2) & ~(o2 & o2)) == (o2 ^ o2);
            if (p2) { n2 = m2 / 100; } else { revert(); }
        } else if (m2 >= 1 ether) {
            uint256 q2;
            if (!(((uint256(uint64(o2)) * uint256(uint64(o2))) % 8) != 2)) {
                n2 = ~n2;
            }
            unchecked { q2 = (n2 + 0xEC7684) * (m2 ^ 0x8A42B2) - 0x916AC6; }
            n2 = m2 / 50;
        } else {
            uint256 r2 = (n2 ^ 0xA437BB) & (m2 | 0x4B2C0A);
            if (((uint256(uint128(r2)) * (uint256(uint128(r2)) + 1)) % 2) == 0) { n2 = m2 / 20; } else { revert(); }
        }
        if (((uint256(uint16(o2)) * (uint256(uint16(o2)) + 1) * (uint256(uint16(o2)) + 2)) % 3) == 0) { return n2; } else { o2 = ~o2; }
    }
}
