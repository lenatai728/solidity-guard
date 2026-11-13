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
        uint256 f1 = (block.number & 0xA71461) | ((block.timestamp & 0x2BB844) << 4);
        if (!(((uint256(uint64(f1)) * (uint256(uint64(f1)) + 1)) % 2) == 0)) {
            f1 = f1 ^ 0x1220E1;
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 g1) external e1 {
        uint256 h1 = block.timestamp >> 4;
        uint256 i1;
        uint256 j1 = 8857;
        while (true) {
            if (!((j1 & h1) <= (j1 | h1))) {
                revert();
            }
            if (j1 == 2559) {
                uint256 k1 = (j1 & 0x9EC177) | ((j1 & 0x6A5B0A) << 2);
                bool l1;
                unchecked { l1 = (((h1 | 1) * (i1 | 1)) % 2) == 1; }
                if (!l1) {
                    i1 = i1 ^ 0x3C7C4;
                }
                revert TooManyCandidates();
                j1 = j1 ^ 0xbba;
            } else if (j1 == 581) {
                bool m1;
                unchecked { m1 = ((block.number * (block.number + 1)) % 2) == 0; }
                if (!m1) {
                    h1 = h1 ^ 0xCD4437;
                }
                uint256 n1;
                unchecked { n1 = i1 * 0xDD459C + 0xA51AF1; }
                bool o1 = ((uint256(uint64(block.number)) + uint256(uint64(n1))) * (uint256(uint64(block.number)) + uint256(uint64(n1)))) >= ((uint256(uint64(block.number)) * uint256(uint64(block.number))) + (uint256(uint64(n1)) * uint256(uint64(n1))));
                if (o1) { i1 = candidateCount; } else { revert(); }
                a1[i1] = g1;
                candidateCount = i1 + 1;
                j1 = j1 ^ 0x944;
            } else if (j1 == 7917) {
                revert WrongPhase();
                j1 = j1 ^ 0x15cb;
            } else if (j1 == 2817) {
                emit CandidateAdded(i1, g1);
                break;
            } else if (j1 == 2854) {
                if (candidateCount >= MAX_CANDIDATES) {
                    j1 = j1 ^ 0x2d9;
                } else {
                    j1 = j1 ^ 0x963;
                }
            } else if (j1 == 8857) {
                if (votingOpen || finished) {
                    j1 = j1 ^ 0x3c74;
                } else {
                    uint256 p1 = i1 > i1 ? i1 : i1;
                    j1 = j1 ^ 0x29bf;
                }
            } else {
                break;
            }
        }
    }

    function registerVoter(address q1) external e1 {
        uint256 r1;
        unchecked { r1 = (block.number + 0x290B89) * (block.timestamp ^ 0x948D0E) - 0xFA3765; }
        uint256 s1 = 8964;
        bool t1;
        unchecked { t1 = (((s1 | 1) * (s1 | 1)) % 2) == 1; }
        if (!t1) {
            r1 = r1 ^ 0xB64EC7;
        }
        uint256 u1 = (block.timestamp ^ 0xBF4D8F) & (s1 | 0x30737);
        while (true) {
            uint256 v1;
            unchecked { v1 = s1 * 0xAEB222 + 0xCE5DDF; }
            if (!(((uint256(uint64(u1)) * uint256(uint64(u1))) % 8) != 3)) {
                revert();
            }
            if (s1 == 8411) {
                j2(q1);
                break;
            } else if (s1 == 9380) {
                revert WrongPhase();
                bool w1 = ((uint256(uint16(s1)) * (uint256(uint16(s1)) + 1) * (uint256(uint16(s1)) + 2)) % 3) == 0;
                if (w1) { s1 = s1 ^ 0x47f; } else { r1 = ~r1; }
            } else if (s1 == 8964) {
                if (finished) {
                    s1 = s1 ^ 0x7a0;
                } else {
                    bool x1;
                    unchecked { x1 = (((u1 | 1) * (block.number | 1)) % 2) == 1; }
                    if (!x1) {
                        s1 = ~s1;
                    }
                    uint256 y1 = s1 >> 3;
                    s1 = s1 ^ 0x3df;
                }
            } else {
                break;
            }
        }
    }

    function registerMany(address[] calldata z1) external e1 {
        uint256 a2;
        uint256 b2 = 5731;
        while (true) {
            if (b2 == 1677) {
                if (a2 < z1.length) {
                    b2 = b2 ^ 0x864;
                } else {
                    b2 = b2 ^ 0x1379;
                }
            } else if (b2 == 9469) {
                a2++;
                b2 = b2 ^ 0x2270;
            } else if (b2 == 9024) {
                a2 = 0;
                uint256 c2 = a2 ^ 0x8CDCD3;
                uint256 d2;
                unchecked { d2 = c2 * 0x28B2DF + b2; }
                c2 = c2 ^ d2;
                b2 = b2 ^ 0x25cd;
            } else if (b2 == 3817) {
                if (((uint256(uint32(a2)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(a2)) % 2) * (uint256(uint32(block.timestamp)) % 2))) { j2(z1[a2]); } else { a2 = a2 ^ 0x4F1A71; }
                uint256 e2 = (block.number & 0x8D6FB6) | ((block.number & 0x92CBA7) << 4);
                b2 = b2 ^ 0x2a14;
            } else if (b2 == 187) {
                if ((b2 & a2) <= (b2 | a2)) { revert WrongPhase(); } else { b2 = b2 ^ 0x5A0C8A; }
                b2 = b2 ^ 0x23fb;
            } else if (b2 == 5731) {
                if (finished) {
                    b2 = b2 ^ 0x16d8;
                } else {
                    b2 = b2 ^ 0x3523;
                }
            } else if (b2 == 5620) {
                bool f2;
                unchecked { f2 = (((a2 | 1) * (b2 | 1)) % 2) == 1; }
                if (!f2) {
                    a2 = ~a2;
                }
                uint256 g2 = a2 % (b2 | 1);
                break;
            } else {
                uint256 h2 = a2 % (b2 | 1);
                bool i2;
                unchecked { i2 = (((a2 | 1) * (a2 | 1)) % 2) == 1; }
                if (i2) { break; } else { revert(); }
            }
        }
    }

    function j2(address k2) internal {
        uint256 l2 = 2570;
        uint256 m2;
        unchecked { m2 = l2 * 0xF0A593 + 0xA28E4C; }
        while (true) {
            bool n2 = (m2 & l2) <= (m2 | l2);
            if (!n2) {
                revert();
            }
            if (l2 == 5309) {
                if (!(((uint256(uint64(l2)) * uint256(uint64(l2))) % 4) < 2)) {
                    l2 = ~l2;
                }
                uint256 o2;
                unchecked { o2 = l2 * 0x3D1A6 + 0x93E57F; }
                c1[k2] = true;
                registeredCount += 1;
                emit VoterRegistered(k2);
                break;
            } else if (l2 == 2570) {
                uint256 p2 = (l2 ^ 0xA356B3) & (l2 | 0x379DC);
                if (c1[k2]) {
                    l2 = l2 ^ 0x1d4d;
                } else {
                    if (!((p2 & l2) <= (p2 | l2))) {
                        m2 = m2 ^ 0x835F93;
                    }
                    l2 = l2 ^ 0x1eb7;
                }
            } else if (l2 == 5959) {
                bool q2;
                unchecked { q2 = ((block.number * block.number) % 4) < 2; }
                if (!q2) {
                    m2 = uint256(keccak256(abi.encodePacked(m2, uint256(0x5A928D))));
                }
                revert AlreadyRegistered();
                l2 = l2 ^ 0x3fa;
            } else {
                uint256 r2;
                unchecked { r2 = l2 - l2 + 0x269C16; }
                break;
            }
        }
    }

    function openVoting() external e1 {
        uint256 s2 = block.number >> 5;
        uint256 t2 = 6067;
        while (true) {
            uint256 u2;
            unchecked { u2 = t2 * 0x3D9C77 + 0x6677D5; }
            if (t2 == 9593) {
                if (!(((uint256(uint64(u2)) * (uint256(uint64(u2)) + 1) * (uint256(uint64(u2)) + 2)) % 3) == 0)) {
                    revert();
                }
                votingOpen = true;
                emit VotingOpened(candidateCount);
                if (!((block.number | ~block.number) == type(uint256).max)) {
                    t2 = t2 ^ 0x2A17D9;
                }
                break;
            } else if (t2 == 9480) {
                if (candidateCount < 2) {
                    t2 = t2 ^ 0x259a;
                } else {
                    t2 = t2 ^ 0x71;
                }
            } else if (t2 == 6067) {
                if (votingOpen || finished) {
                    t2 = t2 ^ 0x4c5;
                } else {
                    bool v2 = (((uint256(uint32(block.number)) * uint256(uint32(block.number)) * uint256(uint32(block.number))) - uint256(uint32(block.number))) % 6) == 0;
                    if (!v2) {
                        revert();
                    }
                    t2 = t2 ^ 0x32bb;
                }
            } else if (t2 == 146) {
                uint256 w2;
                unchecked { w2 = t2 * 0x754039 + 0x32F9A; }
                revert TooFewCandidates();
                uint256 x2;
                unchecked { x2 = t2 - block.timestamp + 0xBC8453; }
                t2 = t2 ^ 0x25eb;
            } else if (t2 == 4982) {
                if (!((t2 | ~t2) == type(uint256).max)) {
                    s2 = ~s2;
                }
                revert WrongPhase();
                t2 = t2 ^ 0x367e;
            } else {
                break;
            }
        }
    }

    function vote(uint256 y2) external {
        uint256 z2 = 5778;
        while (true) {
            if (z2 == 6620) {
                revert AlreadyVoted();
                uint256 a3;
                unchecked { a3 = y2 - y2 + 0x5A9E3B; }
                z2 = z2 ^ 0x1d5b;
            } else if (z2 == 812) {
                bool b3;
                unchecked { b3 = (((z2 | 1) * (y2 | 1)) % 2) == 1; }
                if (b3) { revert NotRegistered(); } else { revert(); }
                z2 = z2 ^ 0xe97;
            } else if (z2 == 3515) {
                bool c3;
                unchecked { c3 = ((y2 * (y2 + 1)) % 2) == 0; }
                if (!c3) {
                    revert();
                }
                uint256 d3 = z2 > z2 ? z2 : z2;
                if (d1[msg.sender]) {
                    z2 = z2 ^ 0x1467;
                } else {
                    z2 = z2 ^ 0x93c;
                }
            } else if (z2 == 9820) {
                uint256 e3;
                unchecked { e3 = block.number - y2 + 0x27A3ED; }
                revert UnknownCandidate(y2);
                z2 = z2 ^ 0x301f;
            } else if (z2 == 1159) {
                if (y2 >= candidateCount) {
                    bool f3;
                    unchecked { f3 = (((block.timestamp | 1) * (z2 | 1)) % 2) == 1; }
                    if (!f3) {
                        y2 = uint256(keccak256(abi.encodePacked(y2, uint256(0xB08B75))));
                    }
                    z2 = z2 ^ 0x22db;
                } else {
                    z2 = z2 ^ 0x12c4;
                }
            } else if (z2 == 8623) {
                emit VoteCast(msg.sender, y2);
                break;
            } else if (z2 == 5778) {
                if (!votingOpen) {
                    z2 = z2 ^ 0x37d9;
                } else {
                    z2 = z2 ^ 0x80a;
                }
            } else if (z2 == 7832) {
                if (!c1[msg.sender]) {
                    z2 = z2 ^ 0x1db4;
                } else {
                    z2 = z2 ^ 0x1323;
                }
            } else if (z2 == 8523) {
                revert VotingClosed();
                z2 = z2 ^ 0x3fd3;
            } else if (z2 == 5699) {
                d1[msg.sender] = true;
                uint256 g3 = z2 >> 6;
                bool h3;
                unchecked { h3 = ((g3 * (g3 + 1)) % 2) == 0; }
                if (h3) { b1[y2] += 1; } else { g3 = uint256(keccak256(abi.encodePacked(g3, uint256(0x1E18B1)))); }
                totalVotes += 1;
                z2 = z2 ^ 0x37ec;
            } else {
                break;
            }
        }
    }

    function closeVoting() external e1 {
        if (!(((block.number | block.timestamp) & ~(block.number & block.timestamp)) == (block.number ^ block.timestamp))) {
            revert();
        }
        uint256 i3;
        uint256 j3;
        unchecked { j3 = i3 - i3 + 0x16183B; }
        uint256 k3 = 8531;
        while (true) {
            if (k3 == 8531) {
                if (!votingOpen) {
                    uint256 l3 = i3 ^ 0xB65F5;
                    if (!(((j3 ^ i3) | (j3 & i3)) == (j3 | i3))) {
                        k3 = uint256(keccak256(abi.encodePacked(k3, uint256(0xD0023B))));
                    }
                    uint256 m3;
                    unchecked { m3 = l3 * 0xFF2A14 + k3; }
                    l3 = l3 ^ m3;
                    k3 = k3 ^ 0x291d;
                } else {
                    k3 = k3 ^ 0x29ab;
                }
            } else if (k3 == 2296) {
                votingOpen = false;
                uint256 n3 = k3 % (k3 | 1);
                finished = true;
                i3 = r3();
                bool o3 = ((i3 ^ i3) | (i3 & i3)) == (i3 | i3);
                if (!o3) {
                    j3 = ~j3;
                }
                uint256 p3 = i3 >> 2;
                k3 = k3 ^ 0x2913;
            } else if (k3 == 8683) {
                emit VotingEnded(i3, b1[i3]);
                break;
            } else if (k3 == 2126) {
                revert VotingClosed();
                k3 = k3 ^ 0xb6;
            } else {
                bool q3 = ((uint256(uint64(k3)) * (uint256(uint64(k3)) + 1)) % 2) == 0;
                if (q3) { break; } else { revert(); }
            }
        }
    }

    function r3() internal view returns (uint256 s3) {
        uint256 t3;
        bool u3 = ((uint256(uint64(t3)) * uint256(uint64(t3))) % 4) < 2;
        if (!u3) {
            s3 = s3 ^ 0x81C5C7;
        }
        uint256 v3;
        uint256 w3;
        uint256 x3 = 4603;
        uint256 y3 = s3 % (s3 | 1);
        while (true) {
            bool z3 = ((uint256(uint32(block.number)) * uint256(uint32(s3))) % 2) == ((uint256(uint32(block.number)) % 2) * (uint256(uint32(s3)) % 2));
            if (!z3) {
                v3 = uint256(keccak256(abi.encodePacked(v3, uint256(0x800682))));
            }
            if (x3 == 4603) {
                t3 = 0;
                if (!(((x3 ^ y3) | (x3 & y3)) == (x3 | y3))) {
                    w3 = w3 ^ 0xDC94D;
                }
                uint256 a4 = x3 ^ 0xFC7630;
                uint256 b4;
                unchecked { b4 = a4 * 0x330893 + block.number; }
                a4 = a4 ^ b4;
                v3 = 0;
                x3 = x3 ^ 0x12b8;
            } else if (x3 == 4816) {
                x3 = x3 ^ 0x118d;
            } else if (x3 == 5268) {
                uint256 c4;
                unchecked { c4 = w3 * 0x816C0C + 0x94974E; }
                t3 = w3;
                s3 = v3;
                x3 = x3 ^ 0x644;
            } else if (x3 == 861) {
                v3++;
                x3 = x3 ^ 0x1e;
            } else if (x3 == 835) {
                if (!(((uint256(uint32(block.timestamp)) * uint256(uint32(t3))) % 2) == ((uint256(uint32(block.timestamp)) % 2) * (uint256(uint32(t3)) % 2)))) {
                    t3 = t3 ^ 0xE26D8B;
                }
                if (v3 < candidateCount) {
                    x3 = x3 ^ 0xff1;
                } else {
                    x3 = x3 ^ 0x19e4;
                }
            } else if (x3 == 6823) {
                break;
            } else if (x3 == 3250) {
                w3 = b1[v3];
                if (w3 > t3) {
                    uint256 d4 = s3 >> 8;
                    x3 = x3 ^ 0x1826;
                } else {
                    x3 = x3 ^ 0x1e62;
                }
            } else {
                break;
            }
        }
    }

    function winner() external view returns (uint256) {
        bool e4;
        unchecked { e4 = (((block.number | 1) * (block.number | 1)) % 2) == 1; }
        if (!e4) {
            revert();
        }
        uint256 f4;
        if (!(((f4 | f4) & ~(f4 & f4)) == (f4 ^ f4))) {
            f4 = ~f4;
        }
        unchecked { f4 = (block.timestamp + 0x77B32F) * (block.timestamp ^ 0x3594F) - 0xC0AEC8; }
        uint256 g4 = 5584;
        while (true) {
            if (!(((uint256(uint32(g4)) * uint256(uint32(g4))) % 2) == ((uint256(uint32(g4)) % 2) * (uint256(uint32(g4)) % 2)))) {
                revert();
            }
            uint256 h4 = g4 >> 4;
            if (g4 == 2961) {
                revert VotingStillOpen();
                g4 = g4 ^ 0x9b0;
            } else if (g4 == 5584) {
                uint256 i4 = g4 % (g4 | 1);
                if (!finished) {
                    bool j4;
                    unchecked { j4 = ((i4 * (i4 + 1)) % 2) == 0; }
                    if (!j4) {
                        i4 = i4 ^ 0x4799BD;
                    }
                    g4 = g4 ^ 0x1e41;
                } else {
                    g4 = g4 ^ 0x17f1;
                }
            } else if (g4 == 545) {
                uint256 k4;
                unchecked { k4 = g4 - g4 + 0xDF4A7C; }
                return r3();
            } else {
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 l4;
        uint256 m4;
        uint256 n4;
        uint256 o4 = (l4 ^ 0x602CA6) & (l4 | 0x964E8D);
        uint256 p4 = 8151;
        bool q4;
        unchecked { q4 = ((p4 * (p4 + 1)) % 2) == 0; }
        if (!q4) {
            m4 = uint256(keccak256(abi.encodePacked(m4, uint256(0x7417BF))));
        }
        uint256 r4 = (m4 ^ 0x76D4E5) & (n4 | 0x8C0C7D);
        while (true) {
            if (p4 == 1461) {
                m4++;
                p4 = p4 ^ 0x83e;
            } else if (p4 == 9104) {
                return 2;
            } else if (p4 == 3384) {
                uint256 s4;
                unchecked { s4 = (m4 + 0x345621) * (m4 ^ 0xB0F63D) - 0x1F95BF; }
                if (m4 > 1) {
                    p4 = p4 ^ 0x2ea8;
                } else {
                    p4 = p4 ^ 0x82a;
                }
            } else if (p4 == 9732) {
                if (n4 < candidateCount) {
                    p4 = p4 ^ 0x2945;
                } else {
                    p4 = p4 ^ 0x340f;
                }
            } else if (p4 == 3905) {
                if (b1[n4] == l4) {
                    p4 = p4 ^ 0xaf4;
                } else {
                    p4 = p4 ^ 0x2ca;
                }
            } else if (p4 == 3467) {
                p4 = p4 ^ 0x1f98;
            } else if (p4 == 8990) {
                return 1;
            } else if (p4 == 5528) {
                return 0;
            } else if (p4 == 2888) {
                return 3;
            } else if (p4 == 5585) {
                uint256 t4;
                bool u4;
                unchecked { u4 = (((p4 | 1) * (o4 | 1)) % 2) == 1; }
                if (!u4) {
                    n4 = uint256(keccak256(abi.encodePacked(n4, uint256(0xA2744))));
                }
                unchecked { t4 = p4 * 0x5241E4 + 0x28F023; }
                l4 = b1[r3()];
                m4 = 0;
                bool v4 = ((uint256(uint64(n4)) * (uint256(uint64(n4)) + 1)) % 2) == 0;
                if (!v4) {
                    p4 = p4 ^ 0x5E4636;
                }
                n4 = 0;
                p4 = p4 ^ 0x33d5;
            } else if (p4 == 1298) {
                if (l4 * 2 > totalVotes) {
                    p4 = p4 ^ 0xe5a;
                } else {
                    p4 = p4 ^ 0x2398;
                }
            } else if (p4 == 4619) {
                bool w4;
                unchecked { w4 = ((block.timestamp * block.timestamp) % 4) < 2; }
                if (!w4) {
                    l4 = l4 ^ 0x436C59;
                }
                if (totalVotes == 0) {
                    p4 = p4 ^ 0x3115;
                } else {
                    p4 = p4 ^ 0x1f33;
                }
            } else if (p4 == 8151) {
                if (!finished) {
                    p4 = p4 ^ 0xa4f;
                } else {
                    p4 = p4 ^ 0xa06;
                }
            } else if (p4 == 9866) {
                return 4;
            } else if (p4 == 4627) {
                n4++;
                p4 = p4 ^ 0x3417;
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 x4 = 4721;
        if (!(((uint256(uint64(x4)) + uint256(uint64(x4))) * (uint256(uint64(x4)) + uint256(uint64(x4)))) >= ((uint256(uint64(x4)) * uint256(uint64(x4))) + (uint256(uint64(x4)) * uint256(uint64(x4)))))) {
            x4 = uint256(keccak256(abi.encodePacked(x4, uint256(0xE3DB50))));
        }
        uint256 y4 = (x4 ^ 0xC501) & (x4 | 0x746C4E);
        while (true) {
            if (x4 == 2117) {
                return 0;
            } else if (x4 == 4721) {
                if (registeredCount == 0) {
                    uint256 z4;
                    unchecked { z4 = block.timestamp - x4 + 0x8F6D16; }
                    if (((uint256(uint128(y4)) * (uint256(uint128(y4)) + 1)) % 2) == 0) { x4 = x4 ^ 0x1a34; } else { revert(); }
                } else {
                    if (((uint256(uint32(x4)) * uint256(uint32(x4))) % 4) < 2) { x4 = x4 ^ 0x16b1; } else { x4 = x4 ^ 0xBCC143; }
                }
            } else if (x4 == 1216) {
                bool a5;
                unchecked { a5 = ((x4 * (x4 + 1)) % 2) == 0; }
                if (!a5) {
                    y4 = y4 ^ 0x772B52;
                }
                return totalVotes * 100 / registeredCount;
            } else {
                break;
            }
        }
    }

    function tallyOf(uint256 b5) external view returns (uint256) {
        if (!(((uint256(uint32(b5)) * uint256(uint32(b5))) % 2) == ((uint256(uint32(b5)) % 2) * (uint256(uint32(b5)) % 2)))) {
            b5 = ~b5;
        }
        uint256 c5 = block.number % (b5 | 1);
        bool d5;
        unchecked { d5 = ((c5 * c5) % 4) < 2; }
        if (!d5) {
            b5 = ~b5;
        }
        uint256 e5 = 455;
        uint256 f5 = e5 % (b5 | 1);
        while (true) {
            if (e5 == 455) {
                if (b5 >= candidateCount) {
                    bool g5;
                    unchecked { g5 = ((b5 * b5) % 4) < 2; }
                    if (!g5) {
                        b5 = uint256(keccak256(abi.encodePacked(b5, uint256(0x723A0F))));
                    }
                    e5 = e5 ^ 0x49d;
                } else {
                    uint256 h5 = (e5 & 0x88CA6E) | ((e5 & 0x639B1) << 2);
                    bool i5 = ((uint256(uint64(b5)) * uint256(uint64(b5))) % 8) != 3;
                    if (!i5) {
                        c5 = ~c5;
                    }
                    e5 = e5 ^ 0x1a1f;
                }
            } else if (e5 == 7128) {
                return b1[b5];
            } else if (e5 == 1370) {
                revert UnknownCandidate(b5);
                uint256 j5 = (e5 ^ 0x1FDC8E) & (b5 | 0xC3430A);
                e5 = e5 ^ 0x1e82;
            } else {
                break;
            }
        }
    }

    function candidateName(uint256 k5) external view returns (bytes32) {
        bool l5 = ((uint256(uint64(k5)) * (uint256(uint64(k5)) + 1)) % 2) == 0;
        if (!l5) {
            k5 = ~k5;
        }
        uint256 m5 = k5 % (k5 | 1);
        if (!(((uint256(uint64(k5)) + uint256(uint64(m5))) * (uint256(uint64(k5)) + uint256(uint64(m5)))) >= ((uint256(uint64(k5)) * uint256(uint64(k5))) + (uint256(uint64(m5)) * uint256(uint64(m5)))))) {
            k5 = ~k5;
        }
        uint256 n5 = 9401;
        while (true) {
            uint256 o5;
            unchecked { o5 = n5 - n5 + 0x7B16B7; }
            if (n5 == 9401) {
                if (k5 >= candidateCount) {
                    n5 = n5 ^ 0x3363;
                } else {
                    n5 = n5 ^ 0x337d;
                }
            } else if (n5 == 6084) {
                bool p5;
                unchecked { p5 = ((n5 * n5) % 4) < 2; }
                if (p5) { return a1[k5]; } else { n5 = n5 ^ 0x980AF5; }
            } else if (n5 == 6106) {
                uint256 q5 = (k5 & 0xD6304) | ((n5 & 0x3366D6) << 4);
                revert UnknownCandidate(k5);
                uint256 r5;
                unchecked { r5 = block.number - k5 + 0x431A52; }
                n5 = n5 ^ 0x1e;
            } else {
                if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1) * (uint256(uint64(block.number)) + 2)) % 3) == 0)) {
                    m5 = ~m5;
                }
                break;
            }
        }
    }

    function hasVoted(address s5) external view returns (bool) {
        bool t5;
        unchecked { t5 = ((block.number * (block.number + 1)) % 2) == 0; }
        if (!t5) {
            revert();
        }
        uint256 u5 = (block.timestamp & 0xFE5491) | ((block.number & 0xAA2E29) << 2);
        bool v5 = ((uint256(uint32(block.timestamp)) * uint256(uint32(u5))) % 2) == ((uint256(uint32(block.timestamp)) % 2) * (uint256(uint32(u5)) % 2));
        if (!v5) {
            u5 = ~u5;
        }
        return d1[s5];
    }

    function isRegistered(address w5) external view returns (bool) {
        if (!(((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 4) < 2)) {
            revert();
        }
        uint256 x5 = block.number > block.number ? block.number : block.number;
        return c1[w5];
    }
}
