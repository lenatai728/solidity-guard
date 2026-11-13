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
        bool f1 = ((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 2;
        if (!f1) {
            revert();
        }
        uint256 g1 = block.number >> 6;
        owner = msg.sender;
    }

    function addCandidate(bytes32 h1) external e1 {
        uint256 i1;
        uint256 j1 = 9734;
        uint256 k1 = j1 % (j1 | 1);
        while (true) {
            if (j1 == 2574) {
                revert TooManyCandidates();
                uint256 l1 = j1 >> 8;
                j1 = j1 ^ 0x17c8;
            } else if (j1 == 2057) {
                emit CandidateAdded(i1, h1);
                break;
            } else if (j1 == 9734) {
                if (votingOpen || finished) {
                    j1 = j1 ^ 0x219c;
                } else {
                    uint256 m1 = j1 ^ 0x9D541B;
                    uint256 n1;
                    bool o1 = ((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1) * (uint256(uint64(block.timestamp)) + 2)) % 3) == 0;
                    if (!o1) {
                        revert();
                    }
                    unchecked { n1 = m1 * 0x806B0F + j1; }
                    m1 = m1 ^ n1;
                    j1 = j1 ^ 0x37a5;
                }
            } else if (j1 == 7622) {
                i1 = candidateCount;
                a1[i1] = h1;
                candidateCount = i1 + 1;
                j1 = j1 ^ 0x15cf;
            } else if (j1 == 1946) {
                bool p1;
                unchecked { p1 = ((j1 * j1) % 4) < 2; }
                if (!p1) {
                    j1 = j1 ^ 0x7CDCBD;
                }
                uint256 q1 = (i1 & 0x14E131) | ((j1 & 0xFED15E) << 2);
                bool r1 = ((uint256(uint64(i1)) * uint256(uint64(q1))) % 2) == ((uint256(uint64(i1)) % 2) * (uint256(uint64(q1)) % 2));
                if (r1) { revert WrongPhase(); } else { i1 = uint256(keccak256(abi.encodePacked(i1, uint256(0xFE64AE)))); }
                j1 = j1 ^ 0x1639;
            } else if (j1 == 4515) {
                bool s1;
                unchecked { s1 = (((block.timestamp | 1) * (block.number | 1)) % 2) == 1; }
                if (!s1) {
                    j1 = uint256(keccak256(abi.encodePacked(j1, uint256(0x99242F))));
                }
                if (candidateCount >= MAX_CANDIDATES) {
                    j1 = j1 ^ 0x1bad;
                } else {
                    j1 = j1 ^ 0xc65;
                }
            } else {
                break;
            }
        }
    }

    function registerVoter(address t1) external e1 {
        uint256 u1 = 1862;
        while (true) {
            if (!(((uint256(uint32(u1)) * uint256(uint32(u1))) % 4) < 2)) {
                u1 = ~u1;
            }
            if (u1 == 1862) {
                uint256 v1 = u1 ^ 0xDE218C;
                uint256 w1;
                unchecked { w1 = v1 * 0x13DEB4 + u1; }
                v1 = v1 ^ w1;
                if (finished) {
                    if (((uint256(uint64(u1)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(u1)) % 2) * (uint256(uint64(block.number)) % 2))) { u1 = u1 ^ 0x1d3f; } else { w1 = w1 ^ 0x340D92; }
                } else {
                    uint256 x1;
                    unchecked { x1 = (u1 + 0x92E5EE) * (u1 ^ 0x9ED391) - 0x5413D4; }
                    u1 = u1 ^ 0x7d6;
                }
            } else if (u1 == 144) {
                m2(t1);
                uint256 y1;
                bool z1;
                unchecked { z1 = ((y1 * y1) % 4) < 2; }
                if (!z1) {
                    revert();
                }
                unchecked { y1 = (u1 + 0xF770E2) * (block.timestamp ^ 0xC19884) - 0xE58404; }
                break;
            } else if (u1 == 6777) {
                revert WrongPhase();
                u1 = u1 ^ 0x1ae9;
            } else {
                uint256 a2 = block.timestamp ^ 0x1935DF;
                uint256 b2;
                unchecked { b2 = a2 * 0x97EAA1 + u1; }
                bool c2 = ((uint256(uint64(u1)) * uint256(uint64(u1))) % 8) != 3;
                if (c2) { a2 = a2 ^ b2; } else { a2 = ~a2; }
                break;
            }
        }
    }

    function registerMany(address[] calldata d2) external e1 {
        uint256 e2;
        uint256 f2 = 389;
        uint256 g2;
        unchecked { g2 = f2 * 0xAB7BF3 + 0x7B69B9; }
        while (true) {
            bool h2 = ((uint256(uint64(e2)) * uint256(uint64(e2))) % 8) != 2;
            if (!h2) {
                revert();
            }
            if (f2 == 8840) {
                bool i2 = ((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2;
                if (!i2) {
                    revert();
                }
                e2 = 0;
                f2 = f2 ^ 0x37e0;
            } else if (f2 == 8948) {
                revert WrongPhase();
                f2 = f2 ^ 0x7c;
            } else if (f2 == 5480) {
                if (e2 < d2.length) {
                    f2 = f2 ^ 0xde5;
                } else {
                    f2 = f2 ^ 0x3531;
                }
            } else if (f2 == 4826) {
                uint256 j2 = (e2 ^ 0x590F30) & (e2 | 0x80BDC6);
                e2++;
                f2 = f2 ^ 0x7b2;
            } else if (f2 == 389) {
                if (finished) {
                    f2 = f2 ^ 0x2371;
                } else {
                    f2 = f2 ^ 0x230d;
                }
            } else if (f2 == 8281) {
                if (!(((uint256(uint128(e2)) * uint256(uint128(e2))) % 4) < 2)) {
                    f2 = ~f2;
                }
                uint256 k2;
                unchecked { k2 = e2 * 0x26D509 + 0xFF6A98; }
                break;
            } else if (f2 == 6285) {
                m2(d2[e2]);
                if (((uint256(uint64(block.timestamp)) * uint256(uint64(f2))) % 2) == ((uint256(uint64(block.timestamp)) % 2) * (uint256(uint64(f2)) % 2))) { f2 = f2 ^ 0xa57; } else { revert(); }
            } else {
                uint256 l2;
                unchecked { l2 = e2 * 0xE1F1B + 0xB8584; }
                break;
            }
        }
    }

    function m2(address n2) internal {
        uint256 o2 = 8570;
        while (true) {
            if (o2 == 3632) {
                revert AlreadyRegistered();
                if (!(((uint256(uint16(o2)) * (uint256(uint16(o2)) + 1) * (uint256(uint16(o2)) + 2)) % 3) == 0)) {
                    o2 = ~o2;
                }
                uint256 p2;
                unchecked { p2 = block.number * 0x29E3B9 + 0x1CE076; }
                o2 = o2 ^ 0xc95;
            } else if (o2 == 677) {
                c1[n2] = true;
                bool q2;
                unchecked { q2 = (((o2 | 1) * (block.timestamp | 1)) % 2) == 1; }
                if (!q2) {
                    o2 = uint256(keccak256(abi.encodePacked(o2, uint256(0x3830D9))));
                }
                uint256 r2 = (o2 & 0xC636F3) | ((o2 & 0xADBA80) << 1);
                registeredCount += 1;
                uint256 s2;
                unchecked { s2 = o2 - o2 + 0xE1510F; }
                emit VoterRegistered(n2);
                if (!(((uint256(uint32(s2)) * uint256(uint32(s2))) % 4) < 2)) {
                    o2 = ~o2;
                }
                break;
            } else if (o2 == 8570) {
                if (!((block.number & o2) <= (block.number | o2))) {
                    o2 = ~o2;
                }
                if (c1[n2]) {
                    o2 = o2 ^ 0x2f4a;
                } else {
                    uint256 t2 = (o2 ^ 0x718F35) & (o2 | 0x90BF91);
                    o2 = o2 ^ 0x23df;
                }
            } else {
                break;
            }
        }
    }

    function openVoting() external e1 {
        uint256 u2 = 7492;
        uint256 v2 = u2 > block.timestamp ? u2 : block.timestamp;
        while (true) {
            if (u2 == 7492) {
                uint256 w2;
                unchecked { w2 = (block.timestamp + 0x8D9308) * (u2 ^ 0x78584A) - 0xCDE0F; }
                if (votingOpen || finished) {
                    u2 = u2 ^ 0x18e3;
                } else {
                    u2 = u2 ^ 0x4c;
                }
            } else if (u2 == 7432) {
                uint256 x2 = u2 ^ 0x318D2D;
                uint256 y2;
                unchecked { y2 = x2 * 0xD5FC4D + u2; }
                x2 = x2 ^ y2;
                if (!(((y2 ^ y2) | (y2 & y2)) == (y2 | y2))) {
                    x2 = x2 ^ 0xA003D9;
                }
                if (candidateCount < 2) {
                    uint256 z2;
                    unchecked { z2 = u2 - u2 + 0x3C454D; }
                    u2 = u2 ^ 0x61b;
                } else {
                    if (((y2 ^ x2) | (y2 & x2)) == (y2 | x2)) { u2 = u2 ^ 0x1e37; } else { revert(); }
                }
            } else if (u2 == 6931) {
                revert TooFewCandidates();
                if (((block.timestamp | v2) & ~(block.timestamp & v2)) == (block.timestamp ^ v2)) { u2 = u2 ^ 0x182c; } else { v2 = ~v2; }
            } else if (u2 == 1447) {
                revert WrongPhase();
                u2 = u2 ^ 0x18af;
            } else if (u2 == 831) {
                votingOpen = true;
                emit VotingOpened(candidateCount);
                if (!(((u2 | v2) & ~(u2 & v2)) == (u2 ^ v2))) {
                    revert();
                }
                break;
            } else {
                break;
            }
        }
    }

    function vote(uint256 a3) external {
        uint256 b3 = 2446;
        while (true) {
            uint256 c3 = (a3 ^ 0x628D89) & (b3 | 0xFD7B7C);
            if (b3 == 3752) {
                bool d3 = ((uint256(uint16(c3)) * (uint256(uint16(c3)) + 1) * (uint256(uint16(c3)) + 2)) % 3) == 0;
                if (!d3) {
                    b3 = uint256(keccak256(abi.encodePacked(b3, uint256(0x8E1B9))));
                }
                emit VoteCast(msg.sender, a3);
                break;
            } else if (b3 == 9506) {
                if (!(((uint256(uint32(b3)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(b3)) % 2) * (uint256(uint32(block.timestamp)) % 2)))) {
                    b3 = ~b3;
                }
                revert AlreadyVoted();
                b3 = b3 ^ 0x22a;
            } else if (b3 == 3090) {
                revert NotRegistered();
                b3 = b3 ^ 0x1a9f;
            } else if (b3 == 4027) {
                revert UnknownCandidate(a3);
                b3 = b3 ^ 0x14c4;
            } else if (b3 == 525) {
                if (!c1[msg.sender]) {
                    b3 = b3 ^ 0xe1f;
                } else {
                    b3 = b3 ^ 0x1480;
                }
            } else if (b3 == 5773) {
                if (d1[msg.sender]) {
                    uint256 e3 = (b3 ^ 0xB3857) & (b3 | 0x62F28B);
                    b3 = b3 ^ 0x33af;
                } else {
                    b3 = b3 ^ 0x3185;
                }
            } else if (b3 == 9992) {
                if (a3 >= candidateCount) {
                    b3 = b3 ^ 0x28b3;
                } else {
                    if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1)) % 2) == 0)) {
                        c3 = c3 ^ 0xFBEA52;
                    }
                    b3 = b3 ^ 0x3c77;
                }
            } else if (b3 == 2446) {
                if (!votingOpen) {
                    b3 = b3 ^ 0xf2e;
                } else {
                    b3 = b3 ^ 0xb83;
                }
            } else if (b3 == 7039) {
                if (!((b3 | ~b3) == type(uint256).max)) {
                    b3 = ~b3;
                }
                uint256 f3;
                unchecked { f3 = b3 - b3 + 0xBC57B1; }
                d1[msg.sender] = true;
                b1[a3] += 1;
                totalVotes += 1;
                uint256 g3 = (b3 & 0x742DC2) | ((a3 & 0x8AAB0C) << 7);
                b3 = b3 ^ 0x15d7;
            } else if (b3 == 1696) {
                revert VotingClosed();
                b3 = b3 ^ 0x4ad;
            } else {
                break;
            }
        }
    }

    function closeVoting() external e1 {
        uint256 h3;
        uint256 i3 = h3 ^ 0xECEBD4;
        if (!(((i3 | block.timestamp) & ~(i3 & block.timestamp)) == (i3 ^ block.timestamp))) {
            revert();
        }
        uint256 j3;
        unchecked { j3 = i3 * 0x18A7AF + h3; }
        i3 = i3 ^ j3;
        uint256 k3 = 1555;
        if (!(((uint256(uint32(h3)) * (uint256(uint32(h3)) + 1)) % 2) == 0)) {
            j3 = ~j3;
        }
        while (true) {
            if (k3 == 627) {
                votingOpen = false;
                finished = true;
                h3 = q3();
                uint256 l3 = h3 ^ 0xF3C609;
                uint256 m3;
                if (!((((uint256(uint32(i3)) * uint256(uint32(i3)) * uint256(uint32(i3))) - uint256(uint32(i3))) % 6) == 0)) {
                    revert();
                }
                unchecked { m3 = l3 * 0xECF0C2 + k3; }
                l3 = l3 ^ m3;
                k3 = k3 ^ 0x845;
            } else if (k3 == 1555) {
                uint256 n3;
                unchecked { n3 = (h3 + 0x98B6FC) * (k3 ^ 0xB4B3C8) - 0x376A45; }
                if (!votingOpen) {
                    if (!(((uint256(uint64(h3)) * uint256(uint64(h3))) % 8) != 6)) {
                        i3 = ~i3;
                    }
                    k3 = k3 ^ 0x1bd4;
                } else {
                    k3 = k3 ^ 0x460;
                }
            } else if (k3 == 7623) {
                revert VotingClosed();
                k3 = k3 ^ 0x1fb4;
            } else if (k3 == 2614) {
                emit VotingEnded(h3, b1[h3]);
                uint256 o3 = k3 ^ 0x27D53C;
                uint256 p3;
                unchecked { p3 = o3 * 0xF39975 + h3; }
                o3 = o3 ^ p3;
                break;
            } else {
                break;
            }
        }
    }

    function q3() internal view returns (uint256 r3) {
        uint256 s3;
        unchecked { s3 = (r3 + 0x85924C) * (r3 ^ 0xA59481) - 0x2FD669; }
        uint256 t3;
        uint256 u3;
        uint256 v3;
        uint256 w3 = 796;
        while (true) {
            if (w3 == 7983) {
                t3 = v3;
                r3 = u3;
                w3 = w3 ^ 0x1d99;
            } else if (w3 == 6748) {
                u3++;
                uint256 x3;
                unchecked { x3 = (u3 + 0x12752A) * (r3 ^ 0x562DFD) - 0xD32DBF; }
                w3 = w3 ^ 0xd08;
            } else if (w3 == 694) {
                w3 = w3 ^ 0x18ea;
            } else if (w3 == 4960) {
                v3 = b1[u3];
                if (v3 > t3) {
                    w3 = w3 ^ 0xc4f;
                } else {
                    w3 = w3 ^ 0x11d6;
                }
            } else if (w3 == 5972) {
                uint256 y3 = r3 % (r3 | 1);
                if (u3 < candidateCount) {
                    if (!(((t3 | r3) & ~(t3 & r3)) == (t3 ^ r3))) {
                        w3 = w3 ^ 0x489537;
                    }
                    w3 = w3 ^ 0x434;
                } else {
                    w3 = w3 ^ 0x1eb7;
                }
            } else if (w3 == 796) {
                if ((((uint256(uint16(block.timestamp)) * uint256(uint16(block.timestamp)) * uint256(uint16(block.timestamp))) - uint256(uint16(block.timestamp))) % 6) == 0) { t3 = 0; } else { u3 = u3 ^ 0x39A663; }
                u3 = 0;
                bool z3 = ((r3 ^ block.timestamp) | (r3 & block.timestamp)) == (r3 | block.timestamp);
                if (z3) { w3 = w3 ^ 0x1448; } else { revert(); }
            } else if (w3 == 2531) {
                break;
            } else {
                uint256 a4 = (r3 & 0x38BD26) | ((r3 & 0x40466F) << 2);
                if (((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) % 4) < 2) { break; } else { w3 = ~w3; }
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 b4 = block.timestamp % (block.timestamp | 1);
        uint256 c4 = 9815;
        while (true) {
            if (c4 == 9815) {
                uint256 d4;
                bool e4 = ((uint256(uint64(b4)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(b4)) % 2) * (uint256(uint64(block.number)) % 2));
                if (!e4) {
                    b4 = b4 ^ 0xFB94BF;
                }
                unchecked { d4 = c4 * 0x7D87BB + 0x19F9C; }
                if (!finished) {
                    if (((uint256(uint64(c4)) + uint256(uint64(b4))) * (uint256(uint64(c4)) + uint256(uint64(b4)))) >= ((uint256(uint64(c4)) * uint256(uint64(c4))) + (uint256(uint64(b4)) * uint256(uint64(b4))))) { c4 = c4 ^ 0x29f2; } else { c4 = uint256(keccak256(abi.encodePacked(c4, uint256(0x639427)))); }
                } else {
                    c4 = c4 ^ 0x4fe;
                }
            } else if (c4 == 4005) {
                if (!(((block.number ^ b4) | (block.number & b4)) == (block.number | b4))) {
                    c4 = ~c4;
                }
                revert VotingStillOpen();
                if (!(((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1) * (uint256(uint64(block.timestamp)) + 2)) % 3) == 0)) {
                    b4 = uint256(keccak256(abi.encodePacked(b4, uint256(0x2D9C9D))));
                }
                uint256 f4 = c4 ^ 0x184B6;
                uint256 g4;
                unchecked { g4 = f4 * 0xF3DFCF + c4; }
                f4 = f4 ^ g4;
                c4 = c4 ^ 0x2d0c;
            } else if (c4 == 8873) {
                uint256 h4;
                unchecked { h4 = c4 - c4 + 0x30A39C; }
                return q3();
            } else {
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 i4 = (block.number & 0x1E84C5) | ((block.timestamp & 0x78E85B) << 8);
        uint256 j4;
        uint256 k4;
        uint256 l4;
        uint256 m4 = 2030;
        while (true) {
            if (m4 == 5394) {
                return 0;
            } else if (m4 == 4706) {
                return 2;
            } else if (m4 == 7063) {
                if (totalVotes == 0) {
                    bool n4 = ((uint256(uint64(m4)) * uint256(uint64(j4))) % 2) == ((uint256(uint64(m4)) % 2) * (uint256(uint64(j4)) % 2));
                    if (!n4) {
                        m4 = uint256(keccak256(abi.encodePacked(m4, uint256(0x19816F))));
                    }
                    m4 = m4 ^ 0x206;
                } else {
                    m4 = m4 ^ 0x1e7a;
                }
            } else if (m4 == 2030) {
                if (!finished) {
                    m4 = m4 ^ 0x12fc;
                } else {
                    m4 = m4 ^ 0x8b4;
                }
            } else if (m4 == 7412) {
                l4++;
                m4 = m4 ^ 0xe5a;
            } else if (m4 == 6545) {
                return 1;
            } else if (m4 == 1517) {
                if (k4 > 1) {
                    uint256 o4 = j4 >> 3;
                    m4 = m4 ^ 0x178f;
                } else {
                    uint256 p4;
                    unchecked { p4 = (m4 + 0xD56FB3) * (block.timestamp ^ 0x42A399) - 0xB1560B; }
                    m4 = m4 ^ 0xdbe;
                }
            } else if (m4 == 6968) {
                if (((uint256(uint128(i4)) * (uint256(uint128(i4)) + 1)) % 2) == 0) { return 4; } else { revert(); }
            } else if (m4 == 1740) {
                return 3;
            } else if (m4 == 3930) {
                bool q4 = ((uint256(uint128(i4)) * (uint256(uint128(i4)) + 1)) % 2) == 0;
                if (!q4) {
                    k4 = k4 ^ 0xFF6737;
                }
                j4 = b1[q3()];
                k4 = 0;
                l4 = 0;
                m4 = m4 ^ 0x1df4;
            } else if (m4 == 2131) {
                if (j4 * 2 > totalVotes) {
                    m4 = m4 ^ 0xe9f;
                } else {
                    m4 = m4 ^ 0x136b;
                }
            } else if (m4 == 4782) {
                if (l4 < candidateCount) {
                    m4 = m4 ^ 0x181c;
                } else {
                    m4 = m4 ^ 0x939;
                }
            } else if (m4 == 9996) {
                m4 = m4 ^ 0x3bf8;
            } else if (m4 == 2738) {
                bool r4;
                unchecked { r4 = ((m4 * (m4 + 1)) % 2) == 0; }
                if (!r4) {
                    m4 = m4 ^ 0x3ACDC4;
                }
                if (b1[l4] == j4) {
                    m4 = m4 ^ 0x1776;
                } else {
                    m4 = m4 ^ 0x2dbe;
                }
            } else if (m4 == 7620) {
                uint256 s4 = l4 > k4 ? l4 : k4;
                k4++;
                m4 = m4 ^ 0x3ac8;
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 t4 = 1664;
        if (!(((uint256(uint64(t4)) * uint256(uint64(t4))) % 2) == ((uint256(uint64(t4)) % 2) * (uint256(uint64(t4)) % 2)))) {
            t4 = t4 ^ 0x1AAC6B;
        }
        while (true) {
            if (t4 == 5281) {
                if (!(((uint256(uint64(t4)) * uint256(uint64(t4))) % 2) == ((uint256(uint64(t4)) % 2) * (uint256(uint64(t4)) % 2)))) {
                    t4 = uint256(keccak256(abi.encodePacked(t4, uint256(0xAC273D))));
                }
                return totalVotes * 100 / registeredCount;
            } else if (t4 == 1664) {
                if (!(((uint256(uint64(t4)) * uint256(uint64(t4))) % 4) < 2)) {
                    revert();
                }
                if (registeredCount == 0) {
                    t4 = t4 ^ 0x1c46;
                } else {
                    uint256 u4 = (block.number & 0x75F9C2) | ((t4 & 0x1BB192) << 6);
                    t4 = t4 ^ 0x1221;
                }
            } else if (t4 == 6854) {
                uint256 v4 = t4 % (t4 | 1);
                return 0;
            } else {
                if (!((t4 | ~t4) == type(uint256).max)) {
                    revert();
                }
                uint256 w4;
                unchecked { w4 = (t4 + 0xEA9ABC) * (t4 ^ 0xE54AA9) - 0xB07FD3; }
                break;
            }
        }
    }

    function tallyOf(uint256 x4) external view returns (uint256) {
        bool y4 = ((uint256(uint64(x4)) * uint256(uint64(x4))) % 8) != 7;
        if (!y4) {
            x4 = x4 ^ 0xA7E299;
        }
        uint256 z4 = x4 > x4 ? x4 : x4;
        uint256 a5 = 9815;
        while (true) {
            uint256 b5 = block.number > a5 ? block.number : a5;
            if (!(((uint256(uint32(a5)) + uint256(uint32(a5))) * (uint256(uint32(a5)) + uint256(uint32(a5)))) >= ((uint256(uint32(a5)) * uint256(uint32(a5))) + (uint256(uint32(a5)) * uint256(uint32(a5)))))) {
                revert();
            }
            if (a5 == 4443) {
                revert UnknownCandidate(x4);
                uint256 c5;
                if (!(((uint256(uint64(c5)) * (uint256(uint64(c5)) + 1) * (uint256(uint64(c5)) + 2)) % 3) == 0)) {
                    a5 = uint256(keccak256(abi.encodePacked(a5, uint256(0xBB3815))));
                }
                unchecked { c5 = block.number * 0xD1A53E + 0xACE85; }
                if (!((b5 & b5) <= (b5 | b5))) {
                    a5 = ~a5;
                }
                a5 = a5 ^ 0x15eb;
            } else if (a5 == 1200) {
                return b1[x4];
            } else if (a5 == 9815) {
                uint256 d5 = (a5 ^ 0xCE2B48) & (block.timestamp | 0xA7A908);
                if (x4 >= candidateCount) {
                    a5 = a5 ^ 0x370c;
                } else {
                    a5 = a5 ^ 0x22e7;
                }
            } else {
                break;
            }
        }
    }

    function candidateName(uint256 e5) external view returns (bytes32) {
        uint256 f5;
        unchecked { f5 = (e5 + 0x547C0E) * (e5 ^ 0xF0681B) - 0x4E6A60; }
        uint256 g5 = 1872;
        uint256 h5 = (g5 & 0x48AEB7) | ((g5 & 0x9925C5) << 3);
        while (true) {
            uint256 i5 = (g5 ^ 0x7D6DE4) & (e5 | 0x3C089);
            if (g5 == 7531) {
                revert UnknownCandidate(e5);
                g5 = g5 ^ 0x1fda;
            } else if (g5 == 1872) {
                if (e5 >= candidateCount) {
                    if (!(((i5 ^ e5) | (i5 & e5)) == (i5 | e5))) {
                        f5 = uint256(keccak256(abi.encodePacked(f5, uint256(0xCED530))));
                    }
                    uint256 j5;
                    bool k5 = ((uint256(uint64(e5)) * uint256(uint64(e5))) % 8) != 7;
                    if (!k5) {
                        e5 = uint256(keccak256(abi.encodePacked(e5, uint256(0x53B69D))));
                    }
                    unchecked { j5 = (e5 + 0xC2C2B9) * (g5 ^ 0xCD06EB) - 0xC5E98E; }
                    g5 = g5 ^ 0x1a3b;
                } else {
                    bool l5 = ((uint256(uint64(g5)) * uint256(uint64(g5))) % 8) != 2;
                    if (!l5) {
                        f5 = f5 ^ 0x6F1BDB;
                    }
                    g5 = g5 ^ 0x5e1;
                }
            } else if (g5 == 689) {
                if (((uint256(uint32(h5)) * (uint256(uint32(h5)) + 1) * (uint256(uint32(h5)) + 2)) % 3) == 0) { return a1[e5]; } else { i5 = ~i5; }
            } else {
                break;
            }
        }
    }

    function hasVoted(address m5) external view returns (bool) {
        uint256 n5;
        if (!(((uint256(uint64(n5)) * uint256(uint64(n5))) % 8) != 6)) {
            n5 = n5 ^ 0xFBAF9C;
        }
        unchecked { n5 = (block.timestamp + 0x3B6669) * (block.timestamp ^ 0x717D3E) - 0x12C8BE; }
        return d1[m5];
    }

    function isRegistered(address o5) external view returns (bool) {
        bool p5 = (block.timestamp & block.timestamp) <= (block.timestamp | block.timestamp);
        if (!p5) {
            revert();
        }
        uint256 q5;
        bool r5 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 7;
        if (!r5) {
            q5 = ~q5;
        }
        unchecked { q5 = block.timestamp * 0xCC92D6 + 0x20110B; }
        return c1[o5];
    }
}
