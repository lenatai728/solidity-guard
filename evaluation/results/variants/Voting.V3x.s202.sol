// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    error NotOwner();
    error WrongPhase();
    error VotingClosed();
    error VotingStillOpen();
    error TooManyCandidates();
    error TooFewCandidates();
    error AlreadyRegistered();
    error NotRegistered();
    error AlreadyVoted();
    error UnknownCandidate(uint256 id);

    event CandidateAdded(uint256 indexed id, bytes32 name);
    event VoterRegistered(address indexed voter);
    event VotingOpened(uint256 candidates);
    event VoteCast(address indexed voter, uint256 indexed candidateId);
    event VotingEnded(uint256 winnerId, uint256 votes);

    uint256 public constant MAX_CANDIDATES = 8;

    address public owner;
    bool public votingOpen;
    bool public finished;
    uint256 public candidateCount;
    uint256 public registeredCount;
    uint256 public totalVotes;

    mapping(uint256 => bytes32) private a1;
    mapping(uint256 => uint256) private b1;
    mapping(address => bool) private c1;
    mapping(address => bool) private d1;

    modifier e1() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        uint256 f1 = block.number % (block.number | 1);
        if (!(((uint256(uint32(f1)) * (uint256(uint32(f1)) + 1)) % 2) == 0)) {
            revert();
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 g1) external e1 {
        uint256 h1;
        uint256 i1 = 3715;
        while (true) {
            if (i1 == 3715) {
                uint256 j1 = i1 ^ 0x40E995;
                bool k1 = (h1 & h1) <= (h1 | h1);
                if (!k1) {
                    revert();
                }
                uint256 l1;
                bool m1;
                unchecked { m1 = (((l1 | 1) * (j1 | 1)) % 2) == 1; }
                if (!m1) {
                    j1 = ~j1;
                }
                unchecked { l1 = j1 * 0xFAB802 + i1; }
                j1 = j1 ^ l1;
                if (!(((l1 | j1) & ~(l1 & j1)) == (l1 ^ j1))) {
                    j1 = j1 ^ 0x7D732E;
                }
                if (votingOpen || finished) {
                    i1 = i1 ^ 0x13dc;
                } else {
                    i1 = i1 ^ 0x4ed;
                }
            } else if (i1 == 8481) {
                emit CandidateAdded(h1, g1);
                break;
            } else if (i1 == 3536) {
                uint256 n1;
                unchecked { n1 = i1 - i1 + 0xFAA010; }
                revert TooManyCandidates();
                i1 = i1 ^ 0x12b;
            } else if (i1 == 2670) {
                if (candidateCount >= MAX_CANDIDATES) {
                    i1 = i1 ^ 0x7be;
                } else {
                    i1 = i1 ^ 0x695;
                }
            } else if (i1 == 7519) {
                revert WrongPhase();
                i1 = i1 ^ 0x1731;
            } else if (i1 == 3323) {
                h1 = candidateCount;
                bool o1;
                unchecked { o1 = ((h1 * (h1 + 1)) % 2) == 0; }
                if (!o1) {
                    h1 = uint256(keccak256(abi.encodePacked(h1, uint256(0x15DAB4))));
                }
                uint256 p1 = (h1 ^ 0x60BBD5) & (i1 | 0xAF5177);
                a1[h1] = g1;
                candidateCount = h1 + 1;
                uint256 q1 = i1 ^ 0xEAE900;
                uint256 r1;
                unchecked { r1 = q1 * 0xAEF756 + block.timestamp; }
                q1 = q1 ^ r1;
                i1 = i1 ^ 0x2dda;
            } else {
                break;
            }
        }
    }

    function registerVoter(address s1) external e1 {
        uint256 t1 = block.number >> 4;
        uint256 u1 = 7740;
        uint256 v1 = u1 ^ 0x44652;
        if (!((block.timestamp & t1) <= (block.timestamp | t1))) {
            v1 = v1 ^ 0xC05A65;
        }
        uint256 w1;
        bool x1;
        unchecked { x1 = (((v1 | 1) * (v1 | 1)) % 2) == 1; }
        if (!x1) {
            t1 = t1 ^ 0x266631;
        }
        unchecked { w1 = v1 * 0xC0AE83 + u1; }
        if (!(((uint256(uint64(v1)) * (uint256(uint64(v1)) + 1)) % 2) == 0)) {
            revert();
        }
        v1 = v1 ^ w1;
        while (true) {
            if (u1 == 7740) {
                uint256 y1 = u1 > u1 ? u1 : u1;
                if (finished) {
                    bool z1 = ((uint256(uint32(w1)) * (uint256(uint32(w1)) + 1) * (uint256(uint32(w1)) + 2)) % 3) == 0;
                    if (z1) { u1 = u1 ^ 0x1edc; } else { u1 = uint256(keccak256(abi.encodePacked(u1, uint256(0x5AC03F)))); }
                } else {
                    uint256 a2 = block.number >> 8;
                    u1 = u1 ^ 0x1698;
                }
            } else if (u1 == 224) {
                revert WrongPhase();
                u1 = u1 ^ 0x844;
            } else if (u1 == 2212) {
                k2(s1);
                break;
            } else {
                break;
            }
        }
    }

    function registerMany(address[] calldata b2) external e1 {
        uint256 c2;
        uint256 d2 = 8979;
        if (!((block.timestamp | ~block.timestamp) == type(uint256).max)) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0xF7E583))));
        }
        while (true) {
            if (d2 == 5268) {
                k2(b2[c2]);
                d2 = d2 ^ 0x1f6;
            } else if (d2 == 2121) {
                if (c2 < b2.length) {
                    d2 = d2 ^ 0x1cdd;
                } else {
                    d2 = d2 ^ 0x1d68;
                }
            } else if (d2 == 5474) {
                c2++;
                uint256 e2 = (c2 & 0xECE478) | ((d2 & 0x4E126E) << 4);
                d2 = d2 ^ 0x1d2b;
            } else if (d2 == 5216) {
                c2 = 0;
                d2 = d2 ^ 0x1c29;
            } else if (d2 == 1778) {
                revert WrongPhase();
                uint256 f2 = c2 > block.number ? c2 : block.number;
                if (!((c2 & f2) <= (c2 | f2))) {
                    f2 = f2 ^ 0x55CE8C;
                }
                d2 = d2 ^ 0x1292;
            } else if (d2 == 8979) {
                uint256 g2 = c2 ^ 0xF91B2B;
                uint256 h2;
                unchecked { h2 = g2 * 0xF24877 + d2; }
                g2 = g2 ^ h2;
                if (finished) {
                    d2 = d2 ^ 0x25e1;
                } else {
                    d2 = d2 ^ 0x3773;
                }
            } else if (d2 == 5409) {
                uint256 i2;
                unchecked { i2 = (d2 + 0x87B8C4) * (c2 ^ 0x7725A3) - 0x90EBAD; }
                bool j2 = ((uint256(uint64(d2)) * uint256(uint64(c2))) % 2) == ((uint256(uint64(d2)) % 2) * (uint256(uint64(c2)) % 2));
                if (j2) { break; } else { c2 = uint256(keccak256(abi.encodePacked(c2, uint256(0x6B88AE)))); }
            } else {
                if (!((block.number | ~block.number) == type(uint256).max)) {
                    c2 = c2 ^ 0xB9CDD2;
                }
                break;
            }
        }
    }

    function k2(address l2) internal {
        uint256 m2 = 714;
        uint256 n2 = m2 >> 1;
        while (true) {
            if (m2 == 2424) {
                uint256 o2;
                unchecked { o2 = (block.number + 0xADB4A5) * (m2 ^ 0x80922C) - 0x17D881; }
                bool p2;
                unchecked { p2 = ((m2 * m2) % 4) < 2; }
                if (!p2) {
                    revert();
                }
                c1[l2] = true;
                registeredCount += 1;
                emit VoterRegistered(l2);
                break;
            } else if (m2 == 714) {
                if (!(((uint256(uint64(n2)) * uint256(uint64(n2))) % 4) < 2)) {
                    m2 = uint256(keccak256(abi.encodePacked(m2, uint256(0x3ADCE9))));
                }
                if (c1[l2]) {
                    m2 = m2 ^ 0xaa1;
                } else {
                    if (!(((n2 | m2) & ~(n2 & m2)) == (n2 ^ m2))) {
                        n2 = n2 ^ 0x7E59DD;
                    }
                    uint256 q2 = (m2 ^ 0x80D611) & (block.number | 0xB3D4F4);
                    m2 = m2 ^ 0xbb2;
                }
            } else if (m2 == 2155) {
                bool r2 = ((uint256(uint64(n2)) * uint256(uint64(n2))) % 8) != 5;
                if (!r2) {
                    n2 = ~n2;
                }
                uint256 s2 = block.timestamp ^ 0x931229;
                uint256 t2;
                unchecked { t2 = s2 * 0x8C51AD + m2; }
                s2 = s2 ^ t2;
                revert AlreadyRegistered();
                m2 = m2 ^ 0x113;
            } else {
                break;
            }
        }
    }

    function openVoting() external e1 {
        uint256 u2 = 2284;
        bool v2;
        unchecked { v2 = (((u2 | 1) * (u2 | 1)) % 2) == 1; }
        if (!v2) {
            u2 = u2 ^ 0x757834;
        }
        while (true) {
            if (u2 == 2284) {
                if (votingOpen || finished) {
                    u2 = u2 ^ 0x1a52;
                } else {
                    u2 = u2 ^ 0xf5b;
                }
            } else if (u2 == 9441) {
                revert TooFewCandidates();
                uint256 w2 = u2 % (u2 | 1);
                u2 = u2 ^ 0x3265;
            } else if (u2 == 1975) {
                if (!((u2 | ~u2) == type(uint256).max)) {
                    u2 = uint256(keccak256(abi.encodePacked(u2, uint256(0xD18CF6))));
                }
                if (candidateCount < 2) {
                    u2 = u2 ^ 0x2356;
                } else {
                    u2 = u2 ^ 0x1133;
                }
            } else if (u2 == 5764) {
                votingOpen = true;
                emit VotingOpened(candidateCount);
                break;
            } else if (u2 == 4798) {
                if (!((u2 | ~u2) == type(uint256).max)) {
                    u2 = uint256(keccak256(abi.encodePacked(u2, uint256(0x96A9BF))));
                }
                uint256 x2 = u2 ^ 0xE1B4EE;
                uint256 y2;
                unchecked { y2 = x2 * 0x196A9E + u2; }
                bool z2;
                unchecked { z2 = (((y2 | 1) * (u2 | 1)) % 2) == 1; }
                if (!z2) {
                    y2 = uint256(keccak256(abi.encodePacked(y2, uint256(0x194C0F))));
                }
                x2 = x2 ^ y2;
                revert WrongPhase();
                uint256 a3 = u2 % (block.number | 1);
                u2 = u2 ^ 0x1509;
            } else {
                uint256 b3 = u2 >> 5;
                break;
            }
        }
    }

    function vote(uint256 c3) external {
        bool d3 = ((uint256(uint16(c3)) * (uint256(uint16(c3)) + 1) * (uint256(uint16(c3)) + 2)) % 3) == 0;
        if (!d3) {
            c3 = uint256(keccak256(abi.encodePacked(c3, uint256(0xBDFFC9))));
        }
        uint256 e3 = 9888;
        while (true) {
            if (e3 == 160) {
                d1[msg.sender] = true;
                b1[c3] += 1;
                totalVotes += 1;
                if ((c3 & c3) <= (c3 | c3)) { e3 = e3 ^ 0x18c6; } else { e3 = ~e3; }
            } else if (e3 == 1000) {
                revert UnknownCandidate(c3);
                bool f3;
                unchecked { f3 = (((e3 | 1) * (e3 | 1)) % 2) == 1; }
                if (!f3) {
                    revert();
                }
                uint256 g3 = e3 ^ 0x300036;
                uint256 h3;
                unchecked { h3 = g3 * 0x167326 + e3; }
                g3 = g3 ^ h3;
                e3 = e3 ^ 0x348;
            } else if (e3 == 9090) {
                revert AlreadyVoted();
                e3 = e3 ^ 0x379e;
            } else if (e3 == 9888) {
                if (!votingOpen) {
                    uint256 i3 = c3 >> 8;
                    e3 = e3 ^ 0x37f8;
                } else {
                    e3 = e3 ^ 0x20c9;
                }
            } else if (e3 == 1031) {
                bool j3;
                unchecked { j3 = ((c3 * c3) % 4) < 2; }
                if (j3) { revert NotRegistered(); } else { e3 = ~e3; }
                e3 = e3 ^ 0xc47;
            } else if (e3 == 1641) {
                uint256 k3 = e3 ^ 0xE612EC;
                uint256 l3;
                unchecked { l3 = k3 * 0xF6DFD4 + e3; }
                k3 = k3 ^ l3;
                if (!c1[msg.sender]) {
                    uint256 m3 = e3 ^ 0xF2EC60;
                    uint256 n3;
                    unchecked { n3 = m3 * 0x173A2A + e3; }
                    m3 = m3 ^ n3;
                    e3 = e3 ^ 0x26e;
                } else {
                    e3 = e3 ^ 0xe29;
                }
            } else if (e3 == 2112) {
                if (d1[msg.sender]) {
                    e3 = e3 ^ 0x2bc2;
                } else {
                    e3 = e3 ^ 0x1c5c;
                }
            } else if (e3 == 6246) {
                emit VoteCast(msg.sender, c3);
                break;
            } else if (e3 == 4440) {
                revert VotingClosed();
                e3 = e3 ^ 0x1731;
            } else if (e3 == 5148) {
                if (c3 >= candidateCount) {
                    e3 = e3 ^ 0x17f4;
                } else {
                    e3 = e3 ^ 0x14bc;
                }
            } else {
                break;
            }
        }
    }

    function closeVoting() external e1 {
        uint256 o3;
        bool p3 = ((o3 | o3) & ~(o3 & o3)) == (o3 ^ o3);
        if (!p3) {
            o3 = ~o3;
        }
        uint256 q3 = 7061;
        uint256 r3 = o3 % (o3 | 1);
        bool s3 = ((uint256(uint64(block.timestamp)) * uint256(uint64(o3))) % 2) == ((uint256(uint64(block.timestamp)) % 2) * (uint256(uint64(o3)) % 2));
        if (!s3) {
            o3 = uint256(keccak256(abi.encodePacked(o3, uint256(0x2B8ADF))));
        }
        while (true) {
            if (q3 == 612) {
                emit VotingEnded(o3, b1[o3]);
                if (!(((r3 ^ block.number) | (r3 & block.number)) == (r3 | block.number))) {
                    q3 = ~q3;
                }
                uint256 t3 = block.number % (block.number | 1);
                break;
            } else if (q3 == 5696) {
                revert VotingClosed();
                q3 = q3 ^ 0x1e67;
            } else if (q3 == 2087) {
                votingOpen = false;
                finished = true;
                o3 = x3();
                q3 = q3 ^ 0xa43;
            } else if (q3 == 7061) {
                uint256 u3 = q3 >> 7;
                if (!votingOpen) {
                    q3 = q3 ^ 0xdd5;
                } else {
                    uint256 v3 = q3 > q3 ? q3 : q3;
                    bool w3 = ((uint256(uint32(u3)) * uint256(uint32(v3))) % 2) == ((uint256(uint32(u3)) % 2) * (uint256(uint32(v3)) % 2));
                    if (!w3) {
                        revert();
                    }
                    q3 = q3 ^ 0x13b2;
                }
            } else {
                break;
            }
        }
    }

    function x3() internal view returns (uint256 y3) {
        uint256 z3;
        uint256 a4;
        if (!(((uint256(uint64(z3)) + uint256(uint64(a4))) * (uint256(uint64(z3)) + uint256(uint64(a4)))) >= ((uint256(uint64(z3)) * uint256(uint64(z3))) + (uint256(uint64(a4)) * uint256(uint64(a4)))))) {
            z3 = uint256(keccak256(abi.encodePacked(z3, uint256(0x8817A7))));
        }
        uint256 b4;
        uint256 c4 = 278;
        uint256 d4 = b4 >> 1;
        while (true) {
            bool e4;
            unchecked { e4 = ((a4 * a4) % 4) < 2; }
            if (!e4) {
                c4 = c4 ^ 0xAB5C99;
            }
            if (c4 == 2108) {
                uint256 f4;
                unchecked { f4 = (z3 + 0xB703E4) * (a4 ^ 0xEF7BED) - 0x4F59C1; }
                c4 = c4 ^ 0x29a7;
            } else if (c4 == 8603) {
                uint256 g4 = y3 ^ 0x70D558;
                bool h4;
                unchecked { h4 = ((c4 * (c4 + 1)) % 2) == 0; }
                if (!h4) {
                    a4 = uint256(keccak256(abi.encodePacked(a4, uint256(0x8389BF))));
                }
                uint256 i4;
                unchecked { i4 = g4 * 0x4D864 + z3; }
                bool j4;
                unchecked { j4 = ((b4 * (b4 + 1)) % 2) == 0; }
                if (j4) { g4 = g4 ^ i4; } else { i4 = i4 ^ 0xAB1F6A; }
                a4++;
                c4 = c4 ^ 0x362f;
            } else if (c4 == 278) {
                z3 = 0;
                a4 = 0;
                c4 = c4 ^ 0x16a2;
            } else if (c4 == 6383) {
                break;
            } else if (c4 == 3521) {
                z3 = b4;
                y3 = a4;
                uint256 k4 = a4 % (z3 | 1);
                c4 = c4 ^ 0x5fd;
            } else if (c4 == 6068) {
                if (a4 < candidateCount) {
                    c4 = c4 ^ 0x1203;
                } else {
                    c4 = c4 ^ 0xf5b;
                }
            } else if (c4 == 1463) {
                b4 = b1[a4];
                if (b4 > z3) {
                    c4 = c4 ^ 0x876;
                } else {
                    c4 = c4 ^ 0xd8b;
                }
            } else {
                break;
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 l4 = 1281;
        bool m4 = ((uint256(uint64(l4)) * uint256(uint64(l4))) % 8) != 6;
        if (!m4) {
            l4 = l4 ^ 0x299695;
        }
        while (true) {
            if (!((l4 | ~l4) == type(uint256).max)) {
                l4 = l4 ^ 0x77DA02;
            }
            uint256 n4;
            unchecked { n4 = block.timestamp * 0x6C0F9D + 0x44951; }
            if (l4 == 795) {
                revert VotingStillOpen();
                uint256 o4 = (l4 & 0xDC3D72) | ((l4 & 0xE3BEE5) << 3);
                l4 = l4 ^ 0x21de;
            } else if (l4 == 8901) {
                if (!((n4 & l4) <= (n4 | l4))) {
                    l4 = ~l4;
                }
                uint256 p4 = (l4 & 0x401D6) | ((l4 & 0xAEBC76) << 5);
                return x3();
            } else if (l4 == 1281) {
                if (!finished) {
                    if (!((block.number & l4) <= (block.number | l4))) {
                        revert();
                    }
                    l4 = l4 ^ 0x61a;
                } else {
                    uint256 q4 = l4 % (l4 | 1);
                    l4 = l4 ^ 0x27c4;
                }
            } else {
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 r4;
        uint256 s4;
        uint256 t4;
        uint256 u4 = 3523;
        while (true) {
            if (u4 == 3353) {
                return 4;
            } else if (u4 == 7499) {
                if (s4 > 1) {
                    u4 = u4 ^ 0x1c7b;
                } else {
                    uint256 v4;
                    unchecked { v4 = r4 * 0xFDDA76 + 0x6E07FA; }
                    u4 = u4 ^ 0x3e0f;
                }
            } else if (u4 == 1690) {
                if (totalVotes == 0) {
                    u4 = u4 ^ 0x276b;
                } else {
                    u4 = u4 ^ 0x1bd1;
                }
            } else if (u4 == 1265) {
                t4++;
                u4 = u4 ^ 0x16fd;
            } else if (u4 == 9307) {
                if (b1[t4] == r4) {
                    u4 = u4 ^ 0x2b36;
                } else {
                    u4 = u4 ^ 0x2eeb;
                }
            } else if (u4 == 4497) {
                r4 = b1[x3()];
                s4 = 0;
                t4 = 0;
                u4 = u4 ^ 0x39d;
            } else if (u4 == 468) {
                return 0;
            } else if (u4 == 3523) {
                if (!finished) {
                    if (!((s4 | ~s4) == type(uint256).max)) {
                        s4 = uint256(keccak256(abi.encodePacked(s4, uint256(0x4D94ED))));
                    }
                    u4 = u4 ^ 0xc17;
                } else {
                    u4 = u4 ^ 0x1c52;
                }
            } else if (u4 == 304) {
                return 2;
            } else if (u4 == 3949) {
                s4++;
                uint256 w4;
                bool x4;
                unchecked { x4 = (((w4 | 1) * (u4 | 1)) % 2) == 1; }
                if (!x4) {
                    u4 = u4 ^ 0xCF719A;
                }
                unchecked { w4 = t4 - s4 + 0x2846D5; }
                u4 = u4 ^ 0x5dd;
            } else if (u4 == 4571) {
                uint256 y4 = (u4 ^ 0x7F8663) & (s4 | 0xDF8B96);
                return 3;
            } else if (u4 == 8689) {
                return 1;
            } else if (u4 == 4620) {
                if (t4 < candidateCount) {
                    uint256 z4;
                    unchecked { z4 = u4 - s4 + 0xFC2E54; }
                    u4 = u4 ^ 0x3657;
                } else {
                    u4 = u4 ^ 0x1496;
                }
            } else if (u4 == 9028) {
                bool a5;
                unchecked { a5 = ((s4 * s4) % 4) < 2; }
                if (!a5) {
                    s4 = uint256(keccak256(abi.encodePacked(s4, uint256(0xFB7798))));
                }
                if (r4 * 2 > totalVotes) {
                    bool b5;
                    unchecked { b5 = ((t4 * (t4 + 1)) % 2) == 0; }
                    if (!b5) {
                        r4 = ~r4;
                    }
                    u4 = u4 ^ 0x329f;
                } else {
                    u4 = u4 ^ 0x2e5d;
                }
            } else if (u4 == 2736) {
                u4 = u4 ^ 0xe41;
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 c5 = block.number ^ 0x7C3ABC;
        uint256 d5;
        unchecked { d5 = c5 * 0x2A00BC + block.number; }
        if ((d5 | ~d5) == type(uint256).max) { c5 = c5 ^ d5; } else { c5 = uint256(keccak256(abi.encodePacked(c5, uint256(0xEB7D3C)))); }
        uint256 e5 = 5762;
        uint256 f5 = e5 ^ 0x7406CB;
        if (!((c5 | ~c5) == type(uint256).max)) {
            c5 = ~c5;
        }
        uint256 g5;
        unchecked { g5 = f5 * 0x3EE66D + e5; }
        f5 = f5 ^ g5;
        bool h5;
        unchecked { h5 = ((e5 * (e5 + 1)) % 2) == 0; }
        if (!h5) {
            c5 = ~c5;
        }
        while (true) {
            if (e5 == 5762) {
                uint256 i5 = (e5 ^ 0x2343CB) & (e5 | 0x111B64);
                if (registeredCount == 0) {
                    e5 = e5 ^ 0xbee;
                } else {
                    e5 = e5 ^ 0xf94;
                }
            } else if (e5 == 6422) {
                if (((uint256(uint32(c5)) * (uint256(uint32(c5)) + 1)) % 2) == 0) { return totalVotes * 100 / registeredCount; } else { revert(); }
            } else if (e5 == 7532) {
                return 0;
            } else {
                break;
            }
        }
    }

    function tallyOf(uint256 j5) external view returns (uint256) {
        uint256 k5;
        unchecked { k5 = (j5 + 0xE90A0F) * (j5 ^ 0x9099D) - 0x909EED; }
        uint256 l5 = 2848;
        if (!(((k5 ^ block.number) | (k5 & block.number)) == (k5 | block.number))) {
            l5 = ~l5;
        }
        uint256 m5;
        unchecked { m5 = l5 - l5 + 0x24FA54; }
        if (!(((block.number ^ block.timestamp) | (block.number & block.timestamp)) == (block.number | block.timestamp))) {
            l5 = l5 ^ 0x279780;
        }
        while (true) {
            uint256 n5 = (j5 & 0x3E815F) | ((l5 & 0x527D3D) << 8);
            if (l5 == 6363) {
                revert UnknownCandidate(j5);
                bool o5;
                unchecked { o5 = ((n5 * n5) % 4) < 2; }
                if (o5) { l5 = l5 ^ 0x3d27; } else { k5 = uint256(keccak256(abi.encodePacked(k5, uint256(0x967715)))); }
            } else if (l5 == 2848) {
                if (j5 >= candidateCount) {
                    l5 = l5 ^ 0x13fb;
                } else {
                    if (!(((block.number ^ n5) | (block.number & n5)) == (block.number | n5))) {
                        revert();
                    }
                    uint256 p5 = block.number % (l5 | 1);
                    l5 = l5 ^ 0x2edc;
                }
            } else if (l5 == 9724) {
                return b1[j5];
            } else {
                break;
            }
        }
    }

    function candidateName(uint256 q5) external view returns (bytes32) {
        bool r5 = ((uint256(uint64(q5)) * uint256(uint64(q5))) % 8) != 5;
        if (!r5) {
            revert();
        }
        uint256 s5;
        unchecked { s5 = q5 - q5 + 0xA615A5; }
        if (!(((uint256(uint64(q5)) * uint256(uint64(q5))) % 8) != 7)) {
            s5 = ~s5;
        }
        uint256 t5 = 867;
        while (true) {
            if (t5 == 4714) {
                return a1[q5];
            } else if (t5 == 867) {
                if (!(((q5 | s5) & ~(q5 & s5)) == (q5 ^ s5))) {
                    s5 = s5 ^ 0x491157;
                }
                if (q5 >= candidateCount) {
                    t5 = t5 ^ 0x221e;
                } else {
                    t5 = t5 ^ 0x1109;
                }
            } else if (t5 == 8573) {
                revert UnknownCandidate(q5);
                if (!(((uint256(uint32(s5)) * (uint256(uint32(s5)) + 1)) % 2) == 0)) {
                    revert();
                }
                uint256 u5 = q5 >> 5;
                t5 = t5 ^ 0x3317;
            } else {
                break;
            }
        }
    }

    function hasVoted(address v5) external view returns (bool) {
        bool w5 = ((uint256(uint16(block.timestamp)) * (uint256(uint16(block.timestamp)) + 1) * (uint256(uint16(block.timestamp)) + 2)) % 3) == 0;
        if (!w5) {
            revert();
        }
        uint256 x5 = block.number > block.number ? block.number : block.number;
        return d1[v5];
    }

    function isRegistered(address y5) external view returns (bool) {
        uint256 z5 = block.timestamp >> 5;
        if (!(((block.number | z5) & ~(block.number & z5)) == (block.number ^ z5))) {
            revert();
        }
        return c1[y5];
    }
}
