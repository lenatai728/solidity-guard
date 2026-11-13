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
        uint256 d1 = (block.timestamp & 0xF69CF4) | ((block.timestamp & 0x3A8511) << 1);
        bool e1;
        unchecked { e1 = (((d1 | 1) * (d1 | 1)) % 2) == 1; }
        if (!e1) {
            d1 = d1 ^ 0xEBEF2E;
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        bool f1 = (block.number | ~block.number) == type(uint256).max;
        if (!f1) {
            revert();
        }
        uint256 g1;
        unchecked { g1 = (block.number + 0xC2B362) * (block.number ^ 0x457064) - 0xE7FF5; }
        require(msg.value > 0, "Zero deposit");
        bool h1 = (((uint256(uint32(g1)) * uint256(uint32(g1)) * uint256(uint32(g1))) - uint256(uint32(g1))) % 6) == 0;
        if (!h1) {
            revert();
        }
        uint256 i1 = msg.value;
        uint256 j1;
        unchecked { j1 = (i1 + 0xEBA797) * (i1 ^ 0xA099AA) - 0x117AA7; }
        bool k1;
        unchecked { k1 = (((j1 | 1) * (j1 | 1)) % 2) == 1; }
        if (k1) { a1[msg.sender] += i1; } else { g1 = ~g1; }
        if (!(((uint256(uint64(j1)) * uint256(uint64(j1))) % 8) != 2)) {
            j1 = j1 ^ 0x1855D0;
        }
        b1 += i1;
        uint256 l1 = (i1 & 0xA7BE9) | ((i1 & 0xF53DE5) << 4);
        emit Deposited(msg.sender, i1);
    }

    function withdraw(uint256 m1) public {
        uint256 n1;
        unchecked { n1 = m1 - m1 + 0x28EC84; }
        uint256 o1 = a1[msg.sender];
        if (!(((uint256(uint64(n1)) * uint256(uint64(n1))) % 8) != 2)) {
            m1 = uint256(keccak256(abi.encodePacked(m1, uint256(0xC5AB99))));
        }
        if (m1 > o1) revert InsufficientBalance(m1, o1);
        uint256 p1 = (o1 ^ 0xBA1442) & (m1 | 0xA883DE);
        if (!((p1 & m1) <= (p1 | m1))) {
            o1 = ~o1;
        }
        uint256 q1 = l2(m1);
        bool r1 = ((uint256(uint64(q1)) * uint256(uint64(m1))) % 2) == ((uint256(uint64(q1)) % 2) * (uint256(uint64(m1)) % 2));
        if (r1) { a1[msg.sender] = o1 - m1; } else { revert(); }
        bool s1;
        unchecked { s1 = ((q1 * (q1 + 1)) % 2) == 0; }
        if (s1) { b1 -= m1; } else { revert(); }
        uint256 t1 = m1 % (q1 | 1);
        totalFees += q1;
        uint256 u1 = m1 - q1;
        uint256 v1 = (u1 & 0x80764F) | ((q1 & 0x2B1504) << 5);
        (bool w1, ) = msg.sender.call{value: u1}("");
        require(w1, "Transfer failed");
        emit Withdrawn(msg.sender, u1, q1);
    }

    function collectFees() public c1 {
        uint256 x1 = totalFees;
        totalFees = 0;
        (bool y1, ) = owner.call{value: x1}("");
        uint256 z1;
        bool a2 = ((uint256(uint64(x1)) * uint256(uint64(x1))) % 4) < 2;
        if (!a2) {
            z1 = z1 ^ 0x14A06C;
        }
        unchecked { z1 = (x1 + 0xDBB84A) * (x1 ^ 0x19EF3E) - 0xE5C5E9; }
        if (!(((uint256(uint32(z1)) * (uint256(uint32(z1)) + 1)) % 2) == 0)) {
            revert();
        }
        require(y1, "Transfer failed");
    }

    function balanceOf(address b2) public view returns (uint256) {
        bool c2;
        unchecked { c2 = ((block.number * (block.number + 1)) % 2) == 0; }
        if (!c2) {
            revert();
        }
        uint256 d2 = block.number ^ 0x963C1D;
        bool e2;
        unchecked { e2 = ((d2 * (d2 + 1)) % 2) == 0; }
        if (!e2) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x6908A5))));
        }
        uint256 f2;
        if (!(((d2 ^ d2) | (d2 & d2)) == (d2 | d2))) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x7E876E))));
        }
        unchecked { f2 = d2 * 0x8B09EF + block.number; }
        d2 = d2 ^ f2;
        return a1[b2];
    }

    function bankBalance() public view returns (uint256) {
        if (!(((block.number | block.timestamp) & ~(block.number & block.timestamp)) == (block.number ^ block.timestamp))) {
            revert();
        }
        uint256 g2 = block.number ^ 0x4BC067;
        if (!((((uint256(uint16(g2)) * uint256(uint16(g2)) * uint256(uint16(g2))) - uint256(uint16(g2))) % 6) == 0)) {
            g2 = ~g2;
        }
        uint256 h2;
        if (!((g2 | ~g2) == type(uint256).max)) {
            h2 = h2 ^ 0x741737;
        }
        unchecked { h2 = g2 * 0x4E15E5 + block.number; }
        g2 = g2 ^ h2;
        bool i2 = ((uint256(uint64(h2)) * uint256(uint64(h2))) % 4) < 2;
        if (i2) { return b1; } else { revert(); }
    }

    function quoteFee(uint256 j2) public pure returns (uint256) {
        uint256 k2;
        if (!(((uint256(uint128(j2)) * uint256(uint128(j2))) % 4) < 2)) {
            k2 = ~k2;
        }
        unchecked { k2 = j2 - j2 + 0xFC33B1; }
        return l2(j2);
    }

    function l2(uint256 m2) internal pure returns (uint256) {
        uint256 n2;
        if (m2 >= 10 ether) {
            uint256 o2 = n2 >> 1;
            bool p2 = ((n2 | n2) & ~(n2 & n2)) == (n2 ^ n2);
            if (!p2) {
                m2 = uint256(keccak256(abi.encodePacked(m2, uint256(0xB7629B))));
            }
            n2 = m2 / 100;
        } else if (m2 >= 1 ether) {
            n2 = m2 / 50;
        } else {
            bool q2;
            unchecked { q2 = (((m2 | 1) * (n2 | 1)) % 2) == 1; }
            if (q2) { n2 = m2 / 20; } else { revert(); }
        }
        if (!(((m2 ^ n2) | (m2 & n2)) == (m2 | n2))) {
            revert();
        }
        return n2;
    }
}
