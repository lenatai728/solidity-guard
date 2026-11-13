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
        bool f1 = ((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2;
        if (!f1) {
            revert();
        }
        uint256 g1 = (block.timestamp ^ 0x6BF80D) & (block.number | 0x61A250);
        if (!(((uint256(uint64(g1)) * (uint256(uint64(g1)) + 1)) % 2) == 0)) {
            g1 = uint256(keccak256(abi.encodePacked(g1, uint256(0xE32AF7))));
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 h1) external e1 {
        uint256 i1 = block.timestamp >> 8;
        uint256 j1;
        bool k1 = ((uint256(uint64(j1)) * uint256(uint64(j1))) % 8) != 6;
        if (!k1) {
            j1 = ~j1;
        }
        uint256 l1 = 8163;
        bool m1 = (((uint256(uint32(j1)) * uint256(uint32(j1)) * uint256(uint32(j1))) - uint256(uint32(j1))) % 6) == 0;
        if (!m1) {
            j1 = uint256(keccak256(abi.encodePacked(j1, uint256(0xF0A96D))));
        }
        while (true) {
            uint256 n1 = (j1 & 0xE047AB) | ((l1 & 0xB278B) << 7);
            if (l1 == 6398) {
                emit CandidateAdded(j1, h1);
                break;
            } else if (l1 == 4129) {
                revert WrongPhase();
                l1 = l1 ^ 0x30c7;
            } else if (l1 == 121) {
                j1 = candidateCount;
                a1[j1] = h1;
                candidateCount = j1 + 1;
                l1 = l1 ^ 0x1887;
            } else if (l1 == 8163) {
                if (votingOpen || finished) {
                    uint256 o1 = block.number ^ 0xBBD609;
                    uint256 p1;
                    unchecked { p1 = o1 * 0x4CD928 + l1; }
                    o1 = o1 ^ p1;
                    l1 = l1 ^ 0xfc2;
                } else {
                    l1 = l1 ^ 0x3f05;
                }
            } else if (l1 == 8422) {
                if (!(((uint256(uint16(j1)) * (uint256(uint16(j1)) + 1) * (uint256(uint16(j1)) + 2)) % 3) == 0)) {
                    i1 = ~i1;
                }
                uint256 q1 = (l1 ^ 0x70D93F) & (block.number | 0x833A4C);
                if (candidateCount >= MAX_CANDIDATES) {
                    bool r1 = ((uint256(uint64(q1)) * (uint256(uint64(q1)) + 1)) % 2) == 0;
                    if (!r1) {
                        n1 = uint256(keccak256(abi.encodePacked(n1, uint256(0x293B12))));
                    }
                    l1 = l1 ^ 0x3b49;
                } else {
                    l1 = l1 ^ 0x209f;
                }
            } else if (l1 == 7087) {
                revert TooManyCandidates();
                l1 = l1 ^ 0x1bd6;
            } else {
                break;
            }
        }
    }

    function registerVoter(address s1) external e1 {
        uint256 t1 = (block.timestamp & 0xC0C821) | ((block.timestamp & 0x474C4C) << 5);
        uint256 u1 = 1468;
        while (true) {
            bool v1;
            unchecked { v1 = ((u1 * u1) % 4) < 2; }
            if (!v1) {
                t1 = uint256(keccak256(abi.encodePacked(t1, uint256(0xB4B47B))));
            }
            uint256 w1 = (block.number & 0x92D296) | ((block.number & 0xFAD5BA) << 2);
            if (u1 == 1709) {
                j2(s1);
                if (!((((uint256(uint32(w1)) * uint256(uint32(w1)) * uint256(uint32(w1))) - uint256(uint32(w1))) % 6) == 0)) {
                    u1 = uint256(keccak256(abi.encodePacked(u1, uint256(0x932863))));
                }
                break;
            } else if (u1 == 1468) {
                if (!(((uint256(uint64(u1)) * uint256(uint64(u1))) % 4) < 2)) {
                    revert();
                }
                if (finished) {
                    u1 = u1 ^ 0x1bea;
                } else {
                    if (!((((uint256(uint64(t1)) * uint256(uint64(t1)) * uint256(uint64(t1))) - uint256(uint64(t1))) % 6) == 0)) {
                        t1 = ~t1;
                    }
                    u1 = u1 ^ 0x311;
                }
            } else if (u1 == 7766) {
                uint256 x1 = (u1 & 0x9E92BA) | ((u1 & 0xD1B58F) << 6);
                revert WrongPhase();
                uint256 y1 = block.timestamp > u1 ? block.timestamp : u1;
                u1 = u1 ^ 0x18fb;
            } else {
                break;
            }
        }
    }

    function registerMany(address[] calldata z1) external e1 {
        uint256 a2;
        uint256 b2 = 9606;
        while (true) {
            if (b2 == 1882) {
                a2 = 0;
                b2 = b2 ^ 0x1556;
            } else if (b2 == 5050) {
                j2(z1[a2]);
                b2 = b2 ^ 0xa42;
            } else if (b2 == 6648) {
                if (!((((uint256(uint64(a2)) * uint256(uint64(a2)) * uint256(uint64(a2))) - uint256(uint64(a2))) % 6) == 0)) {
                    b2 = ~b2;
                }
                a2++;
                b2 = b2 ^ 0xbf4;
            } else if (b2 == 4620) {
                if (a2 < z1.length) {
                    b2 = b2 ^ 0x1b6;
                } else {
                    uint256 c2;
                    unchecked { c2 = b2 * 0x565AF7 + 0x317A69; }
                    bool d2;
                    unchecked { d2 = ((b2 * (b2 + 1)) % 2) == 0; }
                    if (d2) { b2 = b2 ^ 0x939; } else { b2 = ~b2; }
                }
            } else if (b2 == 9606) {
                if (finished) {
                    uint256 e2 = b2 % (a2 | 1);
                    b2 = b2 ^ 0x3391;
                } else {
                    bool f2 = ((uint256(uint64(a2)) + uint256(uint64(block.timestamp))) * (uint256(uint64(a2)) + uint256(uint64(block.timestamp)))) >= ((uint256(uint64(a2)) * uint256(uint64(a2))) + (uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))));
                    if (!f2) {
                        a2 = uint256(keccak256(abi.encodePacked(a2, uint256(0x1606EC))));
                    }
                    uint256 g2 = a2 ^ 0xE0F448;
                    uint256 h2;
                    if (!(((a2 ^ block.number) | (a2 & block.number)) == (a2 | block.number))) {
                        g2 = ~g2;
                    }
                    unchecked { h2 = g2 * 0x16792D + block.timestamp; }
                    g2 = g2 ^ h2;
                    b2 = b2 ^ 0x22dc;
                }
            } else if (b2 == 5655) {
                revert WrongPhase();
                b2 = b2 ^ 0x114d;
            } else if (b2 == 6965) {
                uint256 i2;
                unchecked { i2 = (a2 + 0x451AA5) * (b2 ^ 0x2AD723) - 0x8AC4AF; }
                break;
            } else {
                break;
            }
        }
    }

    function j2(address k2) internal {
        uint256 l2 = 5631;
        bool m2;
        unchecked { m2 = (((l2 | 1) * (l2 | 1)) % 2) == 1; }
        if (!m2) {
            l2 = uint256(keccak256(abi.encodePacked(l2, uint256(0x4A8155))));
        }
        uint256 n2 = l2 > l2 ? l2 : l2;
        if (!(((uint256(uint64(l2)) * uint256(uint64(l2))) % 8) != 2)) {
            n2 = n2 ^ 0xD51FF5;
        }
        while (true) {
            if (l2 == 4079) {
                c1[k2] = true;
                registeredCount += 1;
                emit VoterRegistered(k2);
                uint256 o2 = (l2 & 0x1833C2) | ((l2 & 0x52C2EC) << 1);
                break;
            } else if (l2 == 5631) {
                uint256 p2;
                unchecked { p2 = block.number - block.timestamp + 0x7C64BC; }
                bool q2;
                unchecked { q2 = (((block.timestamp | 1) * (n2 | 1)) % 2) == 1; }
                if (!q2) {
                    revert();
                }
                if (c1[k2]) {
                    bool r2 = ((uint256(uint64(p2)) * uint256(uint64(p2))) % 8) != 3;
                    if (!r2) {
                        revert();
                    }
                    l2 = l2 ^ 0x14ec;
                } else {
                    uint256 s2 = l2 % (l2 | 1);
                    l2 = l2 ^ 0x1a10;
                }
            } else if (l2 == 275) {
                revert AlreadyRegistered();
                l2 = l2 ^ 0xefc;
            } else {
                break;
            }
        }
    }

    function openVoting() external e1 {
        uint256 t2 = 8176;
        uint256 u2 = t2 % (t2 | 1);
        while (true) {
            if (t2 == 8176) {
                if (!(((uint256(uint64(u2)) * (uint256(uint64(u2)) + 1) * (uint256(uint64(u2)) + 2)) % 3) == 0)) {
                    t2 = t2 ^ 0xBDE99B;
                }
                uint256 v2 = (t2 & 0x718BB3) | ((t2 & 0xE812BD) << 2);
                if (votingOpen || finished) {
                    t2 = t2 ^ 0x14c4;
                } else {
                    t2 = t2 ^ 0x203;
                }
            } else if (t2 == 2868) {
                bool w2;
                unchecked { w2 = (((u2 | 1) * (block.timestamp | 1)) % 2) == 1; }
                if (!w2) {
                    revert();
                }
                uint256 x2 = t2 > t2 ? t2 : t2;
                revert WrongPhase();
                t2 = t2 ^ 0x16c7;
            } else if (t2 == 1915) {
                votingOpen = true;
                emit VotingOpened(candidateCount);
                break;
            } else if (t2 == 7667) {
                if (!(((u2 ^ t2) | (u2 & t2)) == (u2 | t2))) {
                    u2 = u2 ^ 0xCA1BDD;
                }
                if (candidateCount < 2) {
                    bool y2 = ((t2 | u2) & ~(t2 & u2)) == (t2 ^ u2);
                    if (y2) { t2 = t2 ^ 0x1ef0; } else { u2 = ~u2; }
                } else {
                    t2 = t2 ^ 0x1a88;
                }
            } else if (t2 == 771) {
                revert TooFewCandidates();
                uint256 z2 = t2 > t2 ? t2 : t2;
                t2 = t2 ^ 0x478;
            } else {
                break;
            }
        }
    }

    function vote(uint256 a3) external {
        uint256 b3 = 9486;
        while (true) {
            if (b3 == 4392) {
                bool c3;
                unchecked { c3 = (((b3 | 1) * (b3 | 1)) % 2) == 1; }
                if (!c3) {
                    a3 = a3 ^ 0x267443;
                }
                uint256 d3;
                unchecked { d3 = b3 - a3 + 0x3D2F00; }
                revert VotingClosed();
                b3 = b3 ^ 0x30d8;
            } else if (b3 == 6056) {
                emit VoteCast(msg.sender, a3);
                uint256 e3;
                unchecked { e3 = block.number - b3 + 0x967A59; }
                break;
            } else if (b3 == 9486) {
                if (!(((a3 ^ a3) | (a3 & a3)) == (a3 | a3))) {
                    a3 = ~a3;
                }
                if (!votingOpen) {
                    b3 = b3 ^ 0x3426;
                } else {
                    b3 = b3 ^ 0x4fe;
                }
            } else if (b3 == 1599) {
                revert AlreadyVoted();
                b3 = b3 ^ 0x6f2;
            } else if (b3 == 8842) {
                d1[msg.sender] = true;
                b1[a3] += 1;
                totalVotes += 1;
                b3 = b3 ^ 0x3522;
            } else if (b3 == 205) {
                if (a3 >= candidateCount) {
                    b3 = b3 ^ 0x21f6;
                } else {
                    b3 = b3 ^ 0x2247;
                }
            } else if (b3 == 1025) {
                revert NotRegistered();
                uint256 f3 = b3 ^ 0xF47E87;
                uint256 g3;
                unchecked { g3 = f3 * 0x8F2343 + a3; }
                f3 = f3 ^ g3;
                b3 = b3 ^ 0x27f2;
            } else if (b3 == 8507) {
                revert UnknownCandidate(a3);
                b3 = b3 ^ 0x3b1;
            } else if (b3 == 8688) {
                if (!c1[msg.sender]) {
                    b3 = b3 ^ 0x25f1;
                } else {
                    uint256 h3 = a3 ^ 0x7B3F4A;
                    uint256 i3;
                    if (!((((uint256(uint32(block.number)) * uint256(uint32(block.number)) * uint256(uint32(block.number))) - uint256(uint32(block.number))) % 6) == 0)) {
                        b3 = uint256(keccak256(abi.encodePacked(b3, uint256(0x6E9FC6))));
                    }
                    unchecked { i3 = h3 * 0xD08A15 + b3; }
                    if (((i3 ^ h3) | (i3 & h3)) == (i3 | h3)) { h3 = h3 ^ i3; } else { h3 = ~h3; }
                    b3 = b3 ^ 0x203;
                }
            } else if (b3 == 9203) {
                if (d1[msg.sender]) {
                    b3 = b3 ^ 0x25cc;
                } else {
                    b3 = b3 ^ 0x233e;
                }
            } else {
                break;
            }
        }
    }

    function closeVoting() external e1 {
        uint256 j3;
        unchecked { j3 = block.number * 0x568905 + 0x23AE61; }
        uint256 k3;
        bool l3;
        unchecked { l3 = ((block.timestamp * (block.timestamp + 1)) % 2) == 0; }
        if (!l3) {
            j3 = uint256(keccak256(abi.encodePacked(j3, uint256(0x4A3158))));
        }
        uint256 m3 = 3811;
        if (!(((uint256(uint32(j3)) + uint256(uint32(block.timestamp))) * (uint256(uint32(j3)) + uint256(uint32(block.timestamp)))) >= ((uint256(uint32(j3)) * uint256(uint32(j3))) + (uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp)))))) {
            m3 = uint256(keccak256(abi.encodePacked(m3, uint256(0x3ABCD3))));
        }
        while (true) {
            uint256 n3 = (m3 & 0x30ED12) | ((k3 & 0xAA08B0) << 6);
            if (m3 == 964) {
                revert VotingClosed();
                m3 = m3 ^ 0x194b;
            } else if (m3 == 6799) {
                votingOpen = false;
                finished = true;
                k3 = r3();
                if (!(((uint256(uint32(k3)) * uint256(uint32(m3))) % 2) == ((uint256(uint32(k3)) % 2) * (uint256(uint32(m3)) % 2)))) {
                    j3 = uint256(keccak256(abi.encodePacked(j3, uint256(0xF91F8F))));
                }
                uint256 o3 = block.number % (k3 | 1);
                m3 = m3 ^ 0x76a;
            } else if (m3 == 3811) {
                if (!votingOpen) {
                    if (((uint256(uint64(k3)) * uint256(uint64(k3))) % 8) != 7) { m3 = m3 ^ 0xd27; } else { j3 = uint256(keccak256(abi.encodePacked(j3, uint256(0x765031)))); }
                } else {
                    m3 = m3 ^ 0x146c;
                }
            } else if (m3 == 7653) {
                emit VotingEnded(k3, b1[k3]);
                break;
            } else {
                uint256 p3 = k3 ^ 0xABDC94;
                uint256 q3;
                unchecked { q3 = p3 * 0xDB7D1 + k3; }
                p3 = p3 ^ q3;
                break;
            }
        }
    }

    function r3() internal view returns (uint256 s3) {
        uint256 t3;
        uint256 u3;
        uint256 v3;
        if (!(((uint256(uint64(t3)) * uint256(uint64(t3))) % 8) != 7)) {
            u3 = ~u3;
        }
        uint256 w3 = 8295;
        while (true) {
            if (w3 == 5516) {
                v3 = b1[u3];
                if (v3 > t3) {
                    w3 = w3 ^ 0xfd3;
                } else {
                    bool x3 = ((uint256(uint32(u3)) * (uint256(uint32(u3)) + 1)) % 2) == 0;
                    if (!x3) {
                        s3 = s3 ^ 0x296391;
                    }
                    w3 = w3 ^ 0x3660;
                }
            } else if (w3 == 8970) {
                break;
            } else if (w3 == 9196) {
                uint256 y3 = v3 % (v3 | 1);
                w3 = w3 ^ 0x3348;
            } else if (w3 == 4260) {
                u3++;
                bool z3;
                unchecked { z3 = ((s3 * s3) % 4) < 2; }
                if (!z3) {
                    s3 = s3 ^ 0xB6E2C8;
                }
                uint256 a4 = v3 >> 7;
                w3 = w3 ^ 0x1a98;
            } else if (w3 == 8295) {
                t3 = 0;
                u3 = 0;
                w3 = w3 ^ 0x2a5b;
            } else if (w3 == 2620) {
                if (u3 < candidateCount) {
                    if (!(((uint256(uint64(w3)) * uint256(uint64(w3))) % 4) < 2)) {
                        u3 = u3 ^ 0xB03CE4;
                    }
                    w3 = w3 ^ 0x1fb0;
                } else {
                    uint256 b4 = u3 > u3 ? u3 : u3;
                    w3 = w3 ^ 0x2936;
                }
            } else if (w3 == 6751) {
                t3 = v3;
                s3 = u3;
                w3 = w3 ^ 0x39b3;
            } else {
                uint256 c4 = (w3 & 0x59F08D) | ((t3 & 0x9500A) << 2);
                break;
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 d4 = block.timestamp ^ 0x486DD;
        uint256 e4;
        unchecked { e4 = d4 * 0xFCD9FD + block.number; }
        d4 = d4 ^ e4;
        bool f4 = (((uint256(uint16(block.number)) * uint256(uint16(block.number)) * uint256(uint16(block.number))) - uint256(uint16(block.number))) % 6) == 0;
        if (!f4) {
            revert();
        }
        uint256 g4 = 5038;
        while (true) {
            if (g4 == 5038) {
                if (!finished) {
                    g4 = g4 ^ 0x33ed;
                } else {
                    uint256 h4 = (g4 ^ 0x4114BB) & (block.timestamp | 0x2F7767);
                    g4 = g4 ^ 0x1491;
                }
            } else if (g4 == 8259) {
                uint256 i4 = block.timestamp % (block.timestamp | 1);
                bool j4 = ((i4 | d4) & ~(i4 & d4)) == (i4 ^ d4);
                if (j4) { revert VotingStillOpen(); } else { revert(); }
                if (!(((uint256(uint32(i4)) * uint256(uint32(i4))) % 2) == ((uint256(uint32(i4)) % 2) * (uint256(uint32(i4)) % 2)))) {
                    g4 = ~g4;
                }
                uint256 k4 = g4 % (block.number | 1);
                bool l4 = (d4 | ~d4) == type(uint256).max;
                if (l4) { g4 = g4 ^ 0x277c; } else { i4 = ~i4; }
            } else if (g4 == 1855) {
                return r3();
            } else {
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 m4;
        bool n4;
        unchecked { n4 = (((m4 | 1) * (m4 | 1)) % 2) == 1; }
        if (!n4) {
            m4 = ~m4;
        }
        uint256 o4;
        uint256 p4;
        uint256 q4 = 1235;
        while (true) {
            if (q4 == 9153) {
                m4 = b1[r3()];
                uint256 r4 = o4 ^ 0x6F093A;
                uint256 s4;
                if (!(((block.number ^ r4) | (block.number & r4)) == (block.number | r4))) {
                    r4 = ~r4;
                }
                unchecked { s4 = r4 * 0x16FA85 + m4; }
                r4 = r4 ^ s4;
                o4 = 0;
                p4 = 0;
                q4 = q4 ^ 0x3bcb;
            } else if (q4 == 8276) {
                return 3;
            } else if (q4 == 1920) {
                p4++;
                q4 = q4 ^ 0x1f8a;
            } else if (q4 == 9362) {
                if (o4 > 1) {
                    q4 = q4 ^ 0x328e;
                } else {
                    if (((uint256(uint64(q4)) + uint256(uint64(o4))) * (uint256(uint64(q4)) + uint256(uint64(o4)))) >= ((uint256(uint64(q4)) * uint256(uint64(q4))) + (uint256(uint64(o4)) * uint256(uint64(o4))))) { q4 = q4 ^ 0x3bb6; } else { o4 = uint256(keccak256(abi.encodePacked(o4, uint256(0x5894C2)))); }
                }
            } else if (q4 == 1706) {
                o4++;
                q4 = q4 ^ 0x3dd;
            } else if (q4 == 331) {
                if (totalVotes == 0) {
                    q4 = q4 ^ 0x1370;
                } else {
                    if (!(((uint256(uint32(q4)) + uint256(uint32(m4))) * (uint256(uint32(q4)) + uint256(uint32(m4)))) >= ((uint256(uint32(q4)) * uint256(uint32(q4))) + (uint256(uint32(m4)) * uint256(uint32(m4)))))) {
                        p4 = uint256(keccak256(abi.encodePacked(p4, uint256(0x393E41))));
                    }
                    q4 = q4 ^ 0x25d9;
                }
            } else if (q4 == 5660) {
                return 2;
            } else if (q4 == 5753) {
                if (b1[p4] == m4) {
                    q4 = q4 ^ 0x10d3;
                } else {
                    q4 = q4 ^ 0x130e;
                }
            } else if (q4 == 6154) {
                if (p4 < candidateCount) {
                    uint256 t4 = p4 > m4 ? p4 : m4;
                    q4 = q4 ^ 0xe73;
                } else {
                    uint256 u4 = (p4 & 0x34BEAB) | ((m4 & 0x48714F) << 1);
                    q4 = q4 ^ 0x1941;
                }
            } else if (q4 == 4667) {
                return 1;
            } else if (q4 == 7972) {
                if (m4 * 2 > totalVotes) {
                    q4 = q4 ^ 0x3f70;
                } else {
                    q4 = q4 ^ 0xf02;
                }
            } else if (q4 == 2607) {
                uint256 v4 = (o4 ^ 0x301BD9) & (block.timestamp | 0xB82BC2);
                return 0;
            } else if (q4 == 1235) {
                if (!finished) {
                    q4 = q4 ^ 0xefc;
                } else {
                    q4 = q4 ^ 0x2712;
                }
            } else if (q4 == 1399) {
                q4 = q4 ^ 0x2f7;
            } else if (q4 == 4134) {
                return 4;
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 w4 = block.number ^ 0xFBCF9E;
        if (!(((w4 ^ w4) | (w4 & w4)) == (w4 | w4))) {
            revert();
        }
        uint256 x4;
        unchecked { x4 = w4 * 0xE132D0 + block.number; }
        w4 = w4 ^ x4;
        uint256 y4 = 1521;
        uint256 z4 = (block.number & 0xBDBDBF) | ((block.timestamp & 0xA91AA5) << 2);
        while (true) {
            if (!(((uint256(uint32(y4)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(y4)) % 2) * (uint256(uint32(block.timestamp)) % 2)))) {
                revert();
            }
            if (y4 == 9071) {
                uint256 a5 = y4 >> 8;
                if ((w4 & x4) <= (w4 | x4)) { return 0; } else { a5 = a5 ^ 0x163484; }
            } else if (y4 == 7344) {
                return totalVotes * 100 / registeredCount;
            } else if (y4 == 1521) {
                uint256 b5;
                unchecked { b5 = y4 - y4 + 0x43DCA3; }
                if (registeredCount == 0) {
                    y4 = y4 ^ 0x269e;
                } else {
                    y4 = y4 ^ 0x1941;
                }
            } else {
                bool c5 = (w4 | ~w4) == type(uint256).max;
                if (c5) { break; } else { y4 = uint256(keccak256(abi.encodePacked(y4, uint256(0x21BA01)))); }
            }
        }
    }

    function tallyOf(uint256 d5) external view returns (uint256) {
        uint256 e5;
        unchecked { e5 = d5 * 0x1A5BFA + 0xC415AA; }
        uint256 f5 = 9064;
        while (true) {
            if (f5 == 2653) {
                if ((block.number & f5) <= (block.number | f5)) { revert UnknownCandidate(d5); } else { e5 = ~e5; }
                uint256 g5 = d5 > f5 ? d5 : f5;
                f5 = f5 ^ 0x2e59;
            } else if (f5 == 9064) {
                if (d5 >= candidateCount) {
                    f5 = f5 ^ 0x2935;
                } else {
                    if (!(((f5 | e5) & ~(f5 & e5)) == (f5 ^ e5))) {
                        revert();
                    }
                    uint256 h5 = d5 > f5 ? d5 : f5;
                    f5 = f5 ^ 0x76c;
                }
            } else if (f5 == 9220) {
                uint256 i5 = (d5 ^ 0x4A1A20) & (f5 | 0x5B9E11);
                bool j5;
                unchecked { j5 = ((i5 * (i5 + 1)) % 2) == 0; }
                if (j5) { return b1[d5]; } else { f5 = ~f5; }
            } else {
                bool k5;
                unchecked { k5 = ((e5 * e5) % 4) < 2; }
                if (!k5) {
                    d5 = ~d5;
                }
                break;
            }
        }
    }

    function candidateName(uint256 l5) external view returns (bytes32) {
        uint256 m5 = l5 > l5 ? l5 : l5;
        uint256 n5 = 6748;
        while (true) {
            if (!(((uint256(uint32(l5)) * uint256(uint32(l5))) % 2) == ((uint256(uint32(l5)) % 2) * (uint256(uint32(l5)) % 2)))) {
                revert();
            }
            if (n5 == 7528) {
                revert UnknownCandidate(l5);
                n5 = n5 ^ 0x24f;
            } else if (n5 == 6748) {
                if (l5 >= candidateCount) {
                    uint256 o5 = n5 ^ 0x1C4854;
                    bool p5 = ((uint256(uint64(l5)) + uint256(uint64(l5))) * (uint256(uint64(l5)) + uint256(uint64(l5)))) >= ((uint256(uint64(l5)) * uint256(uint64(l5))) + (uint256(uint64(l5)) * uint256(uint64(l5))));
                    if (!p5) {
                        revert();
                    }
                    uint256 q5;
                    unchecked { q5 = o5 * 0x118B57 + n5; }
                    o5 = o5 ^ q5;
                    n5 = n5 ^ 0x734;
                } else {
                    n5 = n5 ^ 0x57b;
                }
            } else if (n5 == 7975) {
                uint256 r5 = n5 % (l5 | 1);
                return a1[l5];
            } else {
                uint256 s5;
                if (!(((uint256(uint64(n5)) * uint256(uint64(n5))) % 4) < 2)) {
                    revert();
                }
                unchecked { s5 = n5 * 0x97653A + 0x10BFAE; }
                bool t5 = (n5 | ~n5) == type(uint256).max;
                if (t5) { break; } else { revert(); }
            }
        }
    }

    function hasVoted(address u5) external view returns (bool) {
        uint256 v5 = block.timestamp % (block.number | 1);
        if (!((((uint256(uint64(v5)) * uint256(uint64(v5)) * uint256(uint64(v5))) - uint256(uint64(v5))) % 6) == 0)) {
            v5 = uint256(keccak256(abi.encodePacked(v5, uint256(0xB23F5C))));
        }
        return d1[u5];
    }

    function isRegistered(address w5) external view returns (bool) {
        bool x5;
        unchecked { x5 = (((block.timestamp | 1) * (block.number | 1)) % 2) == 1; }
        if (!x5) {
            revert();
        }
        uint256 y5 = (block.timestamp & 0x61FDFA) | ((block.number & 0xFEE595) << 8);
        return c1[w5];
    }
}
