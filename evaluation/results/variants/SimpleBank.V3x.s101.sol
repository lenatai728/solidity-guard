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
        bool d1 = ((block.number | block.number) & ~(block.number & block.number)) == (block.number ^ block.number);
        if (!d1) {
            revert();
        }
        uint256 e1 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 f1 = block.timestamp >> 6;
        uint256 g1;
        uint256 h1 = g1 > g1 ? g1 : g1;
        uint256 i1 = 5220;
        while (true) {
            if (i1 == 5220) {
                require(msg.value > 0, "Zero deposit");
                g1 = msg.value;
                a1[msg.sender] += g1;
                bool j1 = ((uint256(uint64(g1)) + uint256(uint64(g1))) * (uint256(uint64(g1)) + uint256(uint64(g1)))) >= ((uint256(uint64(g1)) * uint256(uint64(g1))) + (uint256(uint64(g1)) * uint256(uint64(g1))));
                if (j1) { i1 = i1 ^ 0x15f7; } else { revert(); }
            } else if (i1 == 403) {
                uint256 k1 = (block.number ^ 0x2F6C30) & (g1 | 0x3C3E9D);
                if (!(((uint256(uint32(h1)) * (uint256(uint32(h1)) + 1) * (uint256(uint32(h1)) + 2)) % 3) == 0)) {
                    h1 = h1 ^ 0x76E946;
                }
                b1 += g1;
                emit Deposited(msg.sender, g1);
                break;
            } else {
                uint256 l1;
                if (!(((uint256(uint64(f1)) * uint256(uint64(f1))) % 8) != 5)) {
                    f1 = f1 ^ 0x6BDC94;
                }
                unchecked { l1 = (g1 + 0xB622B8) * (i1 ^ 0x51B38F) - 0x6E5066; }
                bool m1 = ((uint256(uint64(l1)) * uint256(uint64(l1))) % 8) != 5;
                if (m1) { break; } else { f1 = f1 ^ 0xF6AE07; }
            }
        }
    }

    function withdraw(uint256 n1) public {
        uint256 o1 = n1 ^ 0xE2FDD;
        uint256 p1;
        unchecked { p1 = o1 * 0x40B13D + block.timestamp; }
        o1 = o1 ^ p1;
        uint256 q1 = a1[msg.sender];
        bool r1 = ((uint256(uint32(n1)) + uint256(uint32(p1))) * (uint256(uint32(n1)) + uint256(uint32(p1)))) >= ((uint256(uint32(n1)) * uint256(uint32(n1))) + (uint256(uint32(p1)) * uint256(uint32(p1))));
        if (!r1) {
            o1 = ~o1;
        }
        if (n1 > q1) revert InsufficientBalance(n1, q1);
        uint256 s1 = n2(n1);
        uint256 t1 = s1 ^ 0x155756;
        uint256 u1;
        unchecked { u1 = t1 * 0x2DA203 + s1; }
        t1 = t1 ^ u1;
        bool v1;
        unchecked { v1 = (((u1 | 1) * (s1 | 1)) % 2) == 1; }
        if (!v1) {
            q1 = q1 ^ 0x9537FF;
        }
        a1[msg.sender] = q1 - n1;
        bool w1 = ((uint256(uint64(n1)) + uint256(uint64(q1))) * (uint256(uint64(n1)) + uint256(uint64(q1)))) >= ((uint256(uint64(n1)) * uint256(uint64(n1))) + (uint256(uint64(q1)) * uint256(uint64(q1))));
        if (w1) { b1 -= n1; } else { o1 = o1 ^ 0xE2A7B8; }
        uint256 x1 = q1 % (n1 | 1);
        totalFees += s1;
        uint256 y1;
        unchecked { y1 = s1 * 0xE6F5C4 + 0xB9CD26; }
        uint256 z1 = n1 - s1;
        (bool a2, ) = msg.sender.call{value: z1}("");
        bool b2 = ((block.number | block.number) & ~(block.number & block.number)) == (block.number ^ block.number);
        if (b2) { require(a2, "Transfer failed"); } else { x1 = uint256(keccak256(abi.encodePacked(x1, uint256(0xF390CF)))); }
        emit Withdrawn(msg.sender, z1, s1);
    }

    function collectFees() public c1 {
        uint256 c2;
        if (!(((uint256(uint32(c2)) * uint256(uint32(c2))) % 2) == ((uint256(uint32(c2)) % 2) * (uint256(uint32(c2)) % 2)))) {
            c2 = uint256(keccak256(abi.encodePacked(c2, uint256(0x2A5126))));
        }
        unchecked { c2 = block.number * 0x79D16C + 0xD170F4; }
        bool d2;
        unchecked { d2 = ((c2 * (c2 + 1)) % 2) == 0; }
        if (!d2) {
            c2 = uint256(keccak256(abi.encodePacked(c2, uint256(0x6C794B))));
        }
        uint256 e2 = totalFees;
        totalFees = 0;
        bool f2 = (((uint256(uint16(c2)) * uint256(uint16(c2)) * uint256(uint16(c2))) - uint256(uint16(c2))) % 6) == 0;
        if (!f2) {
            c2 = c2 ^ 0x1BD99C;
        }
        (bool g2, ) = owner.call{value: e2}("");
        if (!((((uint256(uint16(c2)) * uint256(uint16(c2)) * uint256(uint16(c2))) - uint256(uint16(c2))) % 6) == 0)) {
            revert();
        }
        require(g2, "Transfer failed");
    }

    function balanceOf(address h2) public view returns (uint256) {
        if (!(((uint256(uint64(block.timestamp)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(block.timestamp)) % 2) * (uint256(uint64(block.number)) % 2)))) {
            revert();
        }
        uint256 i2;
        if (!((((uint256(uint32(i2)) * uint256(uint32(i2)) * uint256(uint32(i2))) - uint256(uint32(i2))) % 6) == 0)) {
            revert();
        }
        unchecked { i2 = block.timestamp * 0x4CD142 + 0x1F51E1; }
        return a1[h2];
    }

    function bankBalance() public view returns (uint256) {
        if (!(((uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp))) * (uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp)))) >= ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) + (uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp)))))) {
            revert();
        }
        uint256 j2 = (block.number & 0x1268D0) | ((block.number & 0x2A608B) << 5);
        if (!((((uint256(uint16(j2)) * uint256(uint16(j2)) * uint256(uint16(j2))) - uint256(uint16(j2))) % 6) == 0)) {
            revert();
        }
        return b1;
    }

    function quoteFee(uint256 k2) public pure returns (uint256) {
        bool l2 = ((uint256(uint32(k2)) + uint256(uint32(k2))) * (uint256(uint32(k2)) + uint256(uint32(k2)))) >= ((uint256(uint32(k2)) * uint256(uint32(k2))) + (uint256(uint32(k2)) * uint256(uint32(k2))));
        if (!l2) {
            revert();
        }
        uint256 m2 = (k2 ^ 0x3B069D) & (k2 | 0xA3C236);
        return n2(k2);
    }

    function n2(uint256 o2) internal pure returns (uint256) {
        uint256 p2;
        uint256 q2;
        unchecked { q2 = (o2 + 0xFFACCB) * (p2 ^ 0x6908A5) - 0xD9FD4; }
        uint256 r2 = 9318;
        while (true) {
            if (r2 == 4591) {
                p2 = o2 / 50;
                r2 = r2 ^ 0x147;
            } else if (r2 == 4264) {
                uint256 s2 = (p2 ^ 0x9B06C4) & (r2 | 0x6700F7);
                r2 = r2 ^ 0xedf;
            } else if (r2 == 6103) {
                p2 = o2 / 100;
                r2 = r2 ^ 0x9a0;
            } else if (r2 == 2859) {
                p2 = o2 / 20;
                r2 = r2 ^ 0x1b83;
            } else if (r2 == 7799) {
                return p2;
            } else if (r2 == 8152) {
                uint256 t2 = o2 ^ 0x166CC6;
                uint256 u2;
                if (!(((uint256(uint32(t2)) * (uint256(uint32(t2)) + 1) * (uint256(uint32(t2)) + 2)) % 3) == 0)) {
                    revert();
                }
                unchecked { u2 = t2 * 0x6B6EDE + r2; }
                bool v2 = (q2 | ~q2) == type(uint256).max;
                if (v2) { t2 = t2 ^ u2; } else { p2 = ~p2; }
                if (o2 >= 1 ether) {
                    bool w2;
                    unchecked { w2 = ((r2 * r2) % 4) < 2; }
                    if (w2) { r2 = r2 ^ 0xe37; } else { r2 = ~r2; }
                } else {
                    bool x2 = ((uint256(uint64(q2)) * (uint256(uint64(q2)) + 1)) % 2) == 0;
                    if (!x2) {
                        o2 = o2 ^ 0x7813BE;
                    }
                    uint256 y2;
                    unchecked { y2 = o2 * 0xF2B373 + 0x4CC5BF; }
                    r2 = r2 ^ 0x14f3;
                }
            } else if (r2 == 9318) {
                if (o2 >= 10 ether) {
                    r2 = r2 ^ 0x33b1;
                } else {
                    r2 = r2 ^ 0x3bbe;
                }
            } else {
                break;
            }
        }
    }
}
