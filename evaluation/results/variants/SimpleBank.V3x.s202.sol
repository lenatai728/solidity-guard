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
        uint256 d1 = block.number % (block.number | 1);
        if (!(((uint256(uint32(d1)) * (uint256(uint32(d1)) + 1)) % 2) == 0)) {
            revert();
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        bool e1 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 6;
        if (!e1) {
            revert();
        }
        uint256 f1;
        uint256 g1 = 3715;
        while (true) {
            if (g1 == 7519) {
                if (!((((uint256(uint16(f1)) * uint256(uint16(f1)) * uint256(uint16(f1))) - uint256(uint16(f1))) % 6) == 0)) {
                    g1 = uint256(keccak256(abi.encodePacked(g1, uint256(0xE2194))));
                }
                uint256 h1 = f1 ^ 0x28C338;
                if (!((block.number & f1) <= (block.number | f1))) {
                    g1 = uint256(keccak256(abi.encodePacked(g1, uint256(0xD8B69B))));
                }
                uint256 i1;
                unchecked { i1 = h1 * 0xD9E33E + f1; }
                h1 = h1 ^ i1;
                b1 += f1;
                uint256 j1 = g1 ^ 0x40E995;
                uint256 k1;
                unchecked { k1 = j1 * 0xFAB802 + g1; }
                j1 = j1 ^ k1;
                emit Deposited(msg.sender, f1);
                break;
            } else if (g1 == 3715) {
                require(msg.value > 0, "Zero deposit");
                bool l1 = (g1 & g1) <= (g1 | g1);
                if (!l1) {
                    f1 = ~f1;
                }
                f1 = msg.value;
                uint256 m1;
                unchecked { m1 = g1 - g1 + 0xFAA010; }
                a1[msg.sender] += f1;
                uint256 n1 = (f1 ^ 0x60BBD5) & (g1 | 0xAF5177);
                g1 = g1 ^ 0x13dc;
            } else {
                break;
            }
        }
    }

    function withdraw(uint256 o1) public {
        uint256 p1 = a1[msg.sender];
        if (o1 > p1) revert InsufficientBalance(o1, p1);
        uint256 q1 = l2(o1);
        if (((block.number | p1) & ~(block.number & p1)) == (block.number ^ p1)) { a1[msg.sender] = p1 - o1; } else { revert(); }
        uint256 r1 = o1 > q1 ? o1 : q1;
        b1 -= o1;
        uint256 s1 = p1 > o1 ? p1 : o1;
        totalFees += q1;
        uint256 t1;
        unchecked { t1 = q1 - p1 + 0xBF2DE6; }
        bool u1 = ((uint256(uint128(block.timestamp)) * uint256(uint128(block.timestamp))) % 4) < 2;
        if (!u1) {
            r1 = r1 ^ 0x5F7985;
        }
        uint256 v1 = o1 - q1;
        (bool w1, ) = msg.sender.call{value: v1}("");
        uint256 x1 = v1 % (o1 | 1);
        if (!(((uint256(uint32(t1)) * (uint256(uint32(t1)) + 1) * (uint256(uint32(t1)) + 2)) % 3) == 0)) {
            t1 = ~t1;
        }
        require(w1, "Transfer failed");
        bool y1 = ((o1 ^ x1) | (o1 & x1)) == (o1 | x1);
        if (y1) { emit Withdrawn(msg.sender, v1, q1); } else { revert(); }
    }

    function collectFees() public c1 {
        uint256 z1 = totalFees;
        uint256 a2 = (z1 ^ 0x216254) & (block.number | 0x54EDE6);
        totalFees = 0;
        (bool b2, ) = owner.call{value: z1}("");
        uint256 c2;
        unchecked { c2 = z1 - z1 + 0x6CA19C; }
        if (!(((uint256(uint64(z1)) * uint256(uint64(z1))) % 2) == ((uint256(uint64(z1)) % 2) * (uint256(uint64(z1)) % 2)))) {
            a2 = uint256(keccak256(abi.encodePacked(a2, uint256(0xAE2137))));
        }
        require(b2, "Transfer failed");
    }

    function balanceOf(address d2) public view returns (uint256) {
        uint256 e2;
        bool f2;
        unchecked { f2 = ((e2 * e2) % 4) < 2; }
        if (!f2) {
            e2 = e2 ^ 0xF06670;
        }
        unchecked { e2 = block.timestamp * 0x7B4672 + 0x4A00F3; }
        return a1[d2];
    }

    function bankBalance() public view returns (uint256) {
        uint256 g2;
        if (!(((uint256(uint64(g2)) * (uint256(uint64(g2)) + 1) * (uint256(uint64(g2)) + 2)) % 3) == 0)) {
            g2 = uint256(keccak256(abi.encodePacked(g2, uint256(0xF7B220))));
        }
        unchecked { g2 = (block.timestamp + 0x18DBC4) * (block.timestamp ^ 0x777D) - 0xEEBA5C; }
        bool h2;
        unchecked { h2 = ((g2 * (g2 + 1)) % 2) == 0; }
        if (!h2) {
            g2 = uint256(keccak256(abi.encodePacked(g2, uint256(0x50F38))));
        }
        return b1;
    }

    function quoteFee(uint256 i2) public pure returns (uint256) {
        bool j2 = ((uint256(uint64(i2)) * uint256(uint64(i2))) % 8) != 6;
        if (!j2) {
            revert();
        }
        uint256 k2 = (i2 & 0x407D27) | ((i2 & 0xB707D6) << 5);
        return l2(i2);
    }

    function l2(uint256 m2) internal pure returns (uint256) {
        uint256 n2;
        uint256 o2 = 3536;
        uint256 p2;
        unchecked { p2 = (m2 + 0x87B8C4) * (m2 ^ 0x7725A3) - 0x90EBAD; }
        while (true) {
            if (o2 == 7844) {
                bool q2 = (o2 | ~o2) == type(uint256).max;
                if (q2) { return n2; } else { m2 = ~m2; }
            } else if (o2 == 3323) {
                n2 = m2 / 100;
                if (!(((uint256(uint64(p2)) * uint256(uint64(p2))) % 8) != 6)) {
                    o2 = ~o2;
                }
                uint256 r2;
                unchecked { r2 = o2 * 0x236D5A + 0xFC2F66; }
                o2 = o2 ^ 0x125f;
            } else if (o2 == 8481) {
                if (m2 >= 1 ether) {
                    o2 = o2 ^ 0x2d16;
                } else {
                    o2 = o2 ^ 0x3af9;
                }
            } else if (o2 == 7459) {
                uint256 s2;
                unchecked { s2 = m2 * 0x37E8FB + 0x36163C; }
                bool t2 = ((uint256(uint128(p2)) * uint256(uint128(p2))) % 4) < 2;
                if (t2) { o2 = o2 ^ 0x387; } else { p2 = uint256(keccak256(abi.encodePacked(p2, uint256(0xAC8B78)))); }
            } else if (o2 == 3536) {
                if (!(((o2 | m2) & ~(o2 & m2)) == (o2 ^ m2))) {
                    o2 = o2 ^ 0x3DB377;
                }
                if (m2 >= 10 ether) {
                    o2 = o2 ^ 0x12b;
                } else {
                    o2 = o2 ^ 0x2cf1;
                }
            } else if (o2 == 3127) {
                n2 = m2 / 50;
                o2 = o2 ^ 0x1114;
            } else if (o2 == 7128) {
                uint256 u2 = n2 ^ 0x17738;
                uint256 v2;
                unchecked { v2 = u2 * 0x1FBCBC + n2; }
                u2 = u2 ^ v2;
                n2 = m2 / 20;
                o2 = o2 ^ 0x6fb;
            } else {
                break;
            }
        }
    }
}
