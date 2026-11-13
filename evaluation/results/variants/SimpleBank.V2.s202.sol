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
        uint256 d1 = block.timestamp ^ 0x46328D;
        bool e1;
        unchecked { e1 = (((d1 | 1) * (d1 | 1)) % 2) == 1; }
        if (!e1) {
            d1 = ~d1;
        }
        uint256 f1;
        bool g1;
        unchecked { g1 = ((d1 * (d1 + 1)) % 2) == 0; }
        if (!g1) {
            revert();
        }
        unchecked { f1 = d1 * 0x1BA1FF + block.number; }
        bool h1;
        unchecked { h1 = (((d1 | 1) * (d1 | 1)) % 2) == 1; }
        if (!h1) {
            f1 = uint256(keccak256(abi.encodePacked(f1, uint256(0xF66A79))));
        }
        d1 = d1 ^ f1;
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 i1 = block.timestamp > block.number ? block.timestamp : block.number;
        require(msg.value > 0, "Zero deposit");
        uint256 j1 = msg.value;
        a1[msg.sender] += j1;
        b1 += j1;
        if (!(((uint256(uint128(j1)) * uint256(uint128(j1))) % 4) < 2)) {
            j1 = j1 ^ 0xD5F217;
        }
        uint256 k1 = j1 % (j1 | 1);
        if (((uint256(uint128(i1)) * (uint256(uint128(i1)) + 1)) % 2) == 0) { emit Deposited(msg.sender, j1); } else { revert(); }
    }

    function withdraw(uint256 l1) public {
        uint256 m1 = a1[msg.sender];
        if (l1 > m1) revert InsufficientBalance(l1, m1);
        uint256 n1 = l1 > m1 ? l1 : m1;
        uint256 o1 = o2(l1);
        bool p1;
        unchecked { p1 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!p1) {
            l1 = uint256(keccak256(abi.encodePacked(l1, uint256(0xD6B825))));
        }
        a1[msg.sender] = m1 - l1;
        uint256 q1;
        bool r1 = ((uint256(uint64(n1)) + uint256(uint64(o1))) * (uint256(uint64(n1)) + uint256(uint64(o1)))) >= ((uint256(uint64(n1)) * uint256(uint64(n1))) + (uint256(uint64(o1)) * uint256(uint64(o1))));
        if (!r1) {
            n1 = uint256(keccak256(abi.encodePacked(n1, uint256(0x531311))));
        }
        unchecked { q1 = (l1 + 0xC6BC6A) * (m1 ^ 0x971C74) - 0x514412; }
        b1 -= l1;
        totalFees += o1;
        uint256 s1;
        bool t1;
        unchecked { t1 = ((m1 * m1) % 4) < 2; }
        if (!t1) {
            revert();
        }
        unchecked { s1 = (o1 + 0xC58EBA) * (o1 ^ 0xAAE565) - 0xDECFFE; }
        uint256 u1 = l1 - o1;
        uint256 v1 = (o1 & 0x47D60B) | ((block.timestamp & 0xBB06FA) << 8);
        (bool w1, ) = msg.sender.call{value: u1}("");
        bool x1 = ((uint256(uint32(v1)) * (uint256(uint32(v1)) + 1)) % 2) == 0;
        if (x1) { require(w1, "Transfer failed"); } else { m1 = uint256(keccak256(abi.encodePacked(m1, uint256(0x64FA6)))); }
        emit Withdrawn(msg.sender, u1, o1);
    }

    function collectFees() public c1 {
        if (!(((block.timestamp ^ block.timestamp) | (block.timestamp & block.timestamp)) == (block.timestamp | block.timestamp))) {
            revert();
        }
        uint256 y1 = totalFees;
        uint256 z1 = (y1 & 0x6FE7C2) | ((y1 & 0x723F5) << 2);
        bool a2 = ((uint256(uint64(z1)) * uint256(uint64(z1))) % 8) != 7;
        if (a2) { totalFees = 0; } else { z1 = z1 ^ 0x30D55C; }
        (bool b2, ) = owner.call{value: y1}("");
        if (!(((block.number ^ y1) | (block.number & y1)) == (block.number | y1))) {
            y1 = ~y1;
        }
        uint256 c2;
        if (!(((uint256(uint32(z1)) * uint256(uint32(z1))) % 2) == ((uint256(uint32(z1)) % 2) * (uint256(uint32(z1)) % 2)))) {
            revert();
        }
        unchecked { c2 = (y1 + 0x912CC0) * (y1 ^ 0x4DBF8C) - 0x784B61; }
        require(b2, "Transfer failed");
    }

    function balanceOf(address d2) public view returns (uint256) {
        uint256 e2 = block.number ^ 0x30A6EE;
        bool f2 = ((uint256(uint64(e2)) * (uint256(uint64(e2)) + 1) * (uint256(uint64(e2)) + 2)) % 3) == 0;
        if (!f2) {
            e2 = uint256(keccak256(abi.encodePacked(e2, uint256(0x50B3BB))));
        }
        uint256 g2;
        unchecked { g2 = e2 * 0x48FA4F + block.timestamp; }
        if (!(((block.number | g2) & ~(block.number & g2)) == (block.number ^ g2))) {
            e2 = ~e2;
        }
        e2 = e2 ^ g2;
        if (!((e2 | ~e2) == type(uint256).max)) {
            g2 = g2 ^ 0xF7DAAA;
        }
        return a1[d2];
    }

    function bankBalance() public view returns (uint256) {
        uint256 h2 = block.timestamp ^ 0xDF6DB2;
        bool i2;
        unchecked { i2 = ((h2 * h2) % 4) < 2; }
        if (!i2) {
            h2 = h2 ^ 0x17D881;
        }
        uint256 j2;
        if (!((h2 & h2) <= (h2 | h2))) {
            j2 = j2 ^ 0x123825;
        }
        unchecked { j2 = h2 * 0xB2CE2B + block.number; }
        bool k2;
        unchecked { k2 = ((j2 * (j2 + 1)) % 2) == 0; }
        if (!k2) {
            j2 = ~j2;
        }
        h2 = h2 ^ j2;
        if (!(((uint256(uint64(j2)) * uint256(uint64(j2))) % 8) != 6)) {
            revert();
        }
        return b1;
    }

    function quoteFee(uint256 l2) public pure returns (uint256) {
        uint256 m2 = (l2 & 0xED5B69) | ((l2 & 0xEF6730) << 3);
        bool n2 = (l2 | ~l2) == type(uint256).max;
        if (n2) { return o2(l2); } else { l2 = uint256(keccak256(abi.encodePacked(l2, uint256(0x43D300)))); }
    }

    function o2(uint256 p2) internal pure returns (uint256) {
        uint256 q2;
        bool r2;
        unchecked { r2 = (((q2 | 1) * (p2 | 1)) % 2) == 1; }
        if (!r2) {
            q2 = uint256(keccak256(abi.encodePacked(q2, uint256(0x206C80))));
        }
        uint256 s2 = q2 > q2 ? q2 : q2;
        if (!(((s2 ^ s2) | (s2 & s2)) == (s2 | s2))) {
            p2 = ~p2;
        }
        if (p2 >= 10 ether) {
            uint256 t2;
            unchecked { t2 = (q2 + 0x3A2DB8) * (p2 ^ 0xBA85AC) - 0x49DB54; }
            q2 = p2 / 100;
        } else if (p2 >= 1 ether) {
            if (!(((uint256(uint64(p2)) * (uint256(uint64(p2)) + 1)) % 2) == 0)) {
                s2 = s2 ^ 0x644BDF;
            }
            uint256 u2 = (p2 & 0xFE64F9) | ((q2 & 0x2E088C) << 2);
            q2 = p2 / 50;
        } else {
            q2 = p2 / 20;
        }
        return q2;
    }
}
