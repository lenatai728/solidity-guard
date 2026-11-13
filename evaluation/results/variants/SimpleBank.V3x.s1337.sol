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
        bool d1 = ((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 2;
        if (!d1) {
            revert();
        }
        uint256 e1 = block.number >> 6;
        owner = msg.sender;
    }

    function deposit() public payable {
        if (!(((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1)) % 2) == 0)) {
            revert();
        }
        uint256 f1 = block.number > block.number ? block.number : block.number;
        uint256 g1;
        uint256 h1 = 9734;
        while (true) {
            if (!(((uint256(uint32(g1)) * uint256(uint32(f1))) % 2) == ((uint256(uint32(g1)) % 2) * (uint256(uint32(f1)) % 2)))) {
                revert();
            }
            if (h1 == 1946) {
                b1 += g1;
                uint256 i1 = g1 >> 1;
                emit Deposited(msg.sender, g1);
                break;
            } else if (h1 == 9734) {
                uint256 j1 = h1 % (h1 | 1);
                require(msg.value > 0, "Zero deposit");
                uint256 k1 = h1 >> 8;
                g1 = msg.value;
                bool l1 = ((uint256(uint64(k1)) * uint256(uint64(k1))) % 8) != 2;
                if (l1) { a1[msg.sender] += g1; } else { revert(); }
                if ((k1 & h1) <= (k1 | h1)) { h1 = h1 ^ 0x219c; } else { f1 = f1 ^ 0xBE6468; }
            } else {
                break;
            }
        }
    }

    function withdraw(uint256 m1) public {
        uint256 n1 = a1[msg.sender];
        if (m1 > n1) revert InsufficientBalance(m1, n1);
        uint256 o1 = k2(m1);
        a1[msg.sender] = n1 - m1;
        uint256 p1 = n1 ^ 0xFED15E;
        uint256 q1;
        unchecked { q1 = p1 * 0x3586EE + n1; }
        if (((uint256(uint32(m1)) + uint256(uint32(o1))) * (uint256(uint32(m1)) + uint256(uint32(o1)))) >= ((uint256(uint32(m1)) * uint256(uint32(m1))) + (uint256(uint32(o1)) * uint256(uint32(o1))))) { p1 = p1 ^ q1; } else { q1 = q1 ^ 0x4BF925; }
        b1 -= m1;
        totalFees += o1;
        uint256 r1 = m1 - o1;
        uint256 s1;
        unchecked { s1 = o1 * 0xD10F91 + 0x98B8E4; }
        (bool t1, ) = msg.sender.call{value: r1}("");
        if (((r1 | n1) & ~(r1 & n1)) == (r1 ^ n1)) { require(t1, "Transfer failed"); } else { s1 = s1 ^ 0x7C8B99; }
        if (!(((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1)) % 2) == 0)) {
            o1 = uint256(keccak256(abi.encodePacked(o1, uint256(0xFF4242))));
        }
        uint256 u1;
        unchecked { u1 = m1 * 0xBEBFEE + 0xF71A02; }
        bool v1 = ((uint256(uint128(p1)) * uint256(uint128(p1))) % 4) < 2;
        if (!v1) {
            q1 = ~q1;
        }
        emit Withdrawn(msg.sender, r1, o1);
    }

    function collectFees() public c1 {
        bool w1 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(block.timestamp)) % 2) * (uint256(uint64(block.number)) % 2));
        if (!w1) {
            revert();
        }
        uint256 x1 = totalFees;
        uint256 y1;
        bool z1 = ((uint256(uint16(x1)) * (uint256(uint16(x1)) + 1) * (uint256(uint16(x1)) + 2)) % 3) == 0;
        if (!z1) {
            y1 = y1 ^ 0xB7747E;
        }
        unchecked { y1 = x1 - x1 + 0x456B61; }
        bool a2;
        unchecked { a2 = (((x1 | 1) * (y1 | 1)) % 2) == 1; }
        if (!a2) {
            x1 = x1 ^ 0x54AC5D;
        }
        totalFees = 0;
        if (!(((uint256(uint64(x1)) * uint256(uint64(x1))) % 8) != 5)) {
            y1 = ~y1;
        }
        (bool b2, ) = owner.call{value: x1}("");
        require(b2, "Transfer failed");
    }

    function balanceOf(address c2) public view returns (uint256) {
        if (!(((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(block.number)) % 2) * (uint256(uint64(block.number)) % 2)))) {
            revert();
        }
        uint256 d2 = block.number >> 5;
        bool e2;
        unchecked { e2 = ((d2 * d2) % 4) < 2; }
        if (e2) { return a1[c2]; } else { revert(); }
    }

    function bankBalance() public view returns (uint256) {
        bool f2 = ((uint256(uint32(block.timestamp)) + uint256(uint32(block.number))) * (uint256(uint32(block.timestamp)) + uint256(uint32(block.number)))) >= ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) + (uint256(uint32(block.number)) * uint256(uint32(block.number))));
        if (!f2) {
            revert();
        }
        uint256 g2 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        return b1;
    }

    function quoteFee(uint256 h2) public pure returns (uint256) {
        bool i2 = ((uint256(uint32(h2)) * (uint256(uint32(h2)) + 1)) % 2) == 0;
        if (!i2) {
            h2 = h2 ^ 0xB3121C;
        }
        uint256 j2;
        unchecked { j2 = h2 - h2 + 0x97EAA1; }
        return k2(h2);
    }

    function k2(uint256 l2) internal pure returns (uint256) {
        if (!(((uint256(uint64(l2)) * uint256(uint64(l2))) % 8) != 6)) {
            l2 = uint256(keccak256(abi.encodePacked(l2, uint256(0xB70CDE))));
        }
        uint256 m2;
        uint256 n2 = 2574;
        uint256 o2;
        unchecked { o2 = m2 - n2 + 0x2CFD22; }
        while (true) {
            if (n2 == 3835) {
                m2 = l2 / 50;
                if (((uint256(uint64(o2)) + uint256(uint64(o2))) * (uint256(uint64(o2)) + uint256(uint64(o2)))) >= ((uint256(uint64(o2)) * uint256(uint64(o2))) + (uint256(uint64(o2)) * uint256(uint64(o2))))) { n2 = n2 ^ 0xcac; } else { l2 = l2 ^ 0xACD2DB; }
            } else if (n2 == 2057) {
                uint256 p2 = l2 > n2 ? l2 : n2;
                if (l2 >= 1 ether) {
                    if (((uint256(uint64(p2)) + uint256(uint64(l2))) * (uint256(uint64(p2)) + uint256(uint64(l2)))) >= ((uint256(uint64(p2)) * uint256(uint64(p2))) + (uint256(uint64(l2)) * uint256(uint64(l2))))) { n2 = n2 ^ 0x6f2; } else { p2 = p2 ^ 0x8B6371; }
                } else {
                    n2 = n2 ^ 0x1ade;
                }
            } else if (n2 == 4823) {
                m2 = l2 / 20;
                if (!(((uint256(uint32(l2)) * uint256(uint32(n2))) % 2) == ((uint256(uint32(l2)) % 2) * (uint256(uint32(n2)) % 2)))) {
                    n2 = uint256(keccak256(abi.encodePacked(n2, uint256(0x23B9A3))));
                }
                n2 = n2 ^ 0x1080;
            } else if (n2 == 599) {
                n2 = n2 ^ 0x1082;
            } else if (n2 == 4821) {
                uint256 q2;
                unchecked { q2 = (l2 + 0x6F8F8C) * (l2 ^ 0x590F30) - 0x80BDC6; }
                return m2;
            } else if (n2 == 7622) {
                m2 = l2 / 100;
                n2 = n2 ^ 0xf13;
            } else if (n2 == 2574) {
                if (l2 >= 10 ether) {
                    uint256 r2 = (n2 & 0x7019A7) | ((m2 & 0xA79FB) << 2);
                    n2 = n2 ^ 0x17c8;
                } else {
                    n2 = n2 ^ 0x207;
                }
            } else {
                break;
            }
        }
    }
}
