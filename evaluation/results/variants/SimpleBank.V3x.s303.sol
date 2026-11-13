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
        uint256 d1 = (block.number & 0xA71461) | ((block.timestamp & 0x2BB844) << 4);
        if (!(((uint256(uint64(d1)) * (uint256(uint64(d1)) + 1)) % 2) == 0)) {
            d1 = d1 ^ 0x1220E1;
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        bool e1 = ((block.timestamp | block.timestamp) & ~(block.timestamp & block.timestamp)) == (block.timestamp ^ block.timestamp);
        if (!e1) {
            revert();
        }
        uint256 f1 = block.timestamp ^ 0x631844;
        uint256 g1;
        unchecked { g1 = f1 * 0xA89D0A + block.number; }
        f1 = f1 ^ g1;
        bool h1;
        unchecked { h1 = (((g1 | 1) * (g1 | 1)) % 2) == 1; }
        if (!h1) {
            g1 = uint256(keccak256(abi.encodePacked(g1, uint256(0xC0CCE2))));
        }
        uint256 i1;
        uint256 j1 = 8857;
        if (!(((uint256(uint32(f1)) * (uint256(uint32(f1)) + 1)) % 2) == 0)) {
            revert();
        }
        while (true) {
            if (j1 == 7917) {
                uint256 k1 = i1 >> 4;
                b1 += i1;
                emit Deposited(msg.sender, i1);
                uint256 l1 = (j1 & 0x9EC177) | ((j1 & 0x6A5B0A) << 2);
                break;
            } else if (j1 == 8857) {
                uint256 m1;
                unchecked { m1 = i1 * 0xDD459C + 0xA51AF1; }
                require(msg.value > 0, "Zero deposit");
                if (!(((uint256(uint128(g1)) * (uint256(uint128(g1)) + 1)) % 2) == 0)) {
                    revert();
                }
                i1 = msg.value;
                a1[msg.sender] += i1;
                j1 = j1 ^ 0x3c74;
            } else {
                break;
            }
        }
    }

    function withdraw(uint256 n1) public {
        uint256 o1 = (n1 ^ 0xDF198C) & (n1 | 0x715DA0);
        bool p1 = ((uint256(uint32(n1)) * uint256(uint32(n1))) % 4) < 2;
        if (!p1) {
            revert();
        }
        uint256 q1 = a1[msg.sender];
        uint256 r1 = (block.number & 0x97B86E) | ((n1 & 0xAB1EA6) << 1);
        if (n1 > q1) revert InsufficientBalance(n1, q1);
        uint256 s1 = block.timestamp % (q1 | 1);
        bool t1 = ((uint256(uint64(o1)) + uint256(uint64(r1))) * (uint256(uint64(o1)) + uint256(uint64(r1)))) >= ((uint256(uint64(o1)) * uint256(uint64(o1))) + (uint256(uint64(r1)) * uint256(uint64(r1))));
        if (!t1) {
            q1 = ~q1;
        }
        uint256 u1 = o2(n1);
        a1[msg.sender] = q1 - n1;
        b1 -= n1;
        if ((block.number | ~block.number) == type(uint256).max) { totalFees += u1; } else { r1 = ~r1; }
        uint256 v1 = n1 - u1;
        if (!(((uint256(uint32(s1)) * uint256(uint32(s1))) % 2) == ((uint256(uint32(s1)) % 2) * (uint256(uint32(s1)) % 2)))) {
            n1 = n1 ^ 0x4EF25D;
        }
        (bool w1, ) = msg.sender.call{value: v1}("");
        require(w1, "Transfer failed");
        uint256 x1 = (n1 ^ 0xCFF822) & (block.number | 0x478BCF);
        emit Withdrawn(msg.sender, v1, u1);
    }

    function collectFees() public c1 {
        uint256 y1 = totalFees;
        uint256 z1 = y1 > y1 ? y1 : y1;
        if (!((z1 & z1) <= (z1 | z1))) {
            y1 = uint256(keccak256(abi.encodePacked(y1, uint256(0x45F922))));
        }
        totalFees = 0;
        if (!(((y1 ^ z1) | (y1 & z1)) == (y1 | z1))) {
            z1 = ~z1;
        }
        uint256 a2;
        bool b2;
        unchecked { b2 = (((y1 | 1) * (y1 | 1)) % 2) == 1; }
        if (!b2) {
            y1 = uint256(keccak256(abi.encodePacked(y1, uint256(0x982A4F))));
        }
        unchecked { a2 = y1 * 0xF81004 + 0xEDE235; }
        (bool c2, ) = owner.call{value: y1}("");
        bool d2;
        unchecked { d2 = ((z1 * z1) % 4) < 2; }
        if (!d2) {
            y1 = ~y1;
        }
        uint256 e2 = block.number >> 1;
        require(c2, "Transfer failed");
    }

    function balanceOf(address f2) public view returns (uint256) {
        bool g2;
        unchecked { g2 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!g2) {
            revert();
        }
        uint256 h2;
        unchecked { h2 = block.number * 0xD3A348 + 0x533C7; }
        bool i2;
        unchecked { i2 = (((block.number | 1) * (h2 | 1)) % 2) == 1; }
        if (!i2) {
            h2 = ~h2;
        }
        return a1[f2];
    }

    function bankBalance() public view returns (uint256) {
        if (!((block.timestamp | ~block.timestamp) == type(uint256).max)) {
            revert();
        }
        uint256 j2 = (block.timestamp & 0xF062D2) | ((block.number & 0x8CDCD3) << 2);
        if (!(((uint256(uint64(j2)) * uint256(uint64(j2))) % 8) != 3)) {
            revert();
        }
        return b1;
    }

    function quoteFee(uint256 k2) public pure returns (uint256) {
        bool l2;
        unchecked { l2 = ((k2 * k2) % 4) < 2; }
        if (!l2) {
            revert();
        }
        uint256 m2;
        if (!((m2 | ~m2) == type(uint256).max)) {
            revert();
        }
        unchecked { m2 = k2 * 0x8D6FB6 + 0x92CBA7; }
        bool n2;
        unchecked { n2 = ((m2 * m2) % 4) < 2; }
        if (!n2) {
            m2 = m2 ^ 0x190104;
        }
        return o2(k2);
    }

    function o2(uint256 p2) internal pure returns (uint256) {
        uint256 q2;
        unchecked { q2 = (p2 + 0xD2B10B) * (p2 ^ 0x4BEE5B) - 0xFBF384; }
        uint256 r2;
        uint256 s2 = 2559;
        while (true) {
            if (s2 == 2817) {
                if (p2 >= 1 ether) {
                    if (!((((uint256(uint32(s2)) * uint256(uint32(s2)) * uint256(uint32(s2))) - uint256(uint32(s2))) % 6) == 0)) {
                        p2 = ~p2;
                    }
                    s2 = s2 ^ 0x1e9c;
                } else {
                    s2 = s2 ^ 0x2f1;
                }
            } else if (s2 == 581) {
                r2 = p2 / 100;
                uint256 t2 = r2 % (s2 | 1);
                s2 = s2 ^ 0x185;
            } else if (s2 == 2559) {
                if (p2 >= 10 ether) {
                    uint256 u2;
                    unchecked { u2 = s2 * 0xF0A593 + 0xA28E4C; }
                    bool v2;
                    unchecked { v2 = ((u2 * u2) % 4) < 2; }
                    if (!v2) {
                        revert();
                    }
                    s2 = s2 ^ 0xbba;
                } else {
                    s2 = s2 ^ 0x2fe;
                }
            } else if (s2 == 960) {
                if (((uint256(uint64(r2)) * (uint256(uint64(r2)) + 1)) % 2) == 0) { return r2; } else { r2 = uint256(keccak256(abi.encodePacked(r2, uint256(0xC18C81)))); }
            } else if (s2 == 5533) {
                r2 = p2 / 50;
                s2 = s2 ^ 0x3bc;
            } else if (s2 == 2544) {
                r2 = p2 / 20;
                s2 = s2 ^ 0x1fd1;
            } else if (s2 == 5665) {
                s2 = s2 ^ 0x15e1;
            } else {
                bool w2;
                unchecked { w2 = (((q2 | 1) * (p2 | 1)) % 2) == 1; }
                if (!w2) {
                    q2 = uint256(keccak256(abi.encodePacked(q2, uint256(0xBE560D))));
                }
                uint256 x2 = r2 > r2 ? r2 : r2;
                break;
            }
        }
    }
}
