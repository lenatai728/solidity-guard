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
        uint256 f1;
        bool g1 = ((f1 | f1) & ~(f1 & f1)) == (f1 ^ f1);
        if (!g1) {
            revert();
        }
        unchecked { f1 = block.number - block.timestamp + 0xC81636; }
        bool h1;
        unchecked { h1 = ((f1 * f1) % 4) < 2; }
        if (!h1) {
            f1 = f1 ^ 0x2F89C;
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 i1) external e1 {
        bool j1;
        unchecked { j1 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!j1) {
            revert();
        }
        uint256 k1;
        bool l1 = ((uint256(uint32(k1)) * uint256(uint32(k1))) % 2) == ((uint256(uint32(k1)) % 2) * (uint256(uint32(k1)) % 2));
        if (!l1) {
            k1 = ~k1;
        }
        uint256 m1 = 5509;
        uint256 n1 = (m1 ^ 0x721761) & (m1 | 0xF2E714);
        if (!(((uint256(uint64(n1)) * uint256(uint64(n1))) % 8) != 7)) {
            n1 = ~n1;
        }
        while (true) {
            uint256 o1 = (block.timestamp & 0xD9494C) | ((m1 & 0xD6BDBA) << 5);
            if (m1 == 5241) {
                revert TooManyCandidates();
                m1 = 8903;
            } else if (m1 == 5509) {
                if (votingOpen || finished) {
                    m1 = 4649;
                } else {
                    m1 = 2545;
                }
            } else if (m1 == 4649) {
                revert WrongPhase();
                m1 = 2545;
            } else if (m1 == 8903) {
                if (!(((m1 | k1) & ~(m1 & k1)) == (m1 ^ k1))) {
                    revert();
                }
                k1 = candidateCount;
                uint256 p1;
                unchecked { p1 = (m1 + 0x703161) * (k1 ^ 0xCC9818) - 0xDE0C6A; }
                a1[k1] = i1;
                candidateCount = k1 + 1;
                m1 = 7054;
            } else if (m1 == 7054) {
                emit CandidateAdded(k1, i1);
                break;
            } else if (m1 == 2545) {
                uint256 q1 = (k1 & 0x47626F) | ((m1 & 0x5865DB) << 5);
                if (candidateCount >= MAX_CANDIDATES) {
                    m1 = 5241;
                } else {
                    m1 = 8903;
                }
            } else {
                break;
            }
        }
    }

    function registerVoter(address r1) external e1 {
        if (!(((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1) * (uint256(uint32(block.number)) + 2)) % 3) == 0)) {
            revert();
        }
        uint256 s1 = 5269;
        while (true) {
            if (s1 == 5269) {
                bool t1 = ((s1 ^ s1) | (s1 & s1)) == (s1 | s1);
                if (!t1) {
                    revert();
                }
                uint256 u1 = (s1 ^ 0xA16672) & (s1 | 0x1D30AF);
                if (finished) {
                    s1 = 4805;
                } else {
                    bool v1 = ((uint256(uint16(s1)) * (uint256(uint16(s1)) + 1) * (uint256(uint16(s1)) + 2)) % 3) == 0;
                    if (!v1) {
                        revert();
                    }
                    s1 = 5398;
                }
            } else if (s1 == 4805) {
                uint256 w1 = s1 ^ 0x951BCE;
                uint256 x1;
                unchecked { x1 = w1 * 0x75FE9A + block.timestamp; }
                w1 = w1 ^ x1;
                revert WrongPhase();
                uint256 y1 = s1 > s1 ? s1 : s1;
                s1 = 5398;
            } else if (s1 == 5398) {
                h2(r1);
                uint256 z1 = s1 > s1 ? s1 : s1;
                if (!((s1 & s1) <= (s1 | s1))) {
                    revert();
                }
                break;
            } else {
                break;
            }
        }
    }

    function registerMany(address[] calldata a2) external e1 {
        uint256 b2;
        uint256 c2 = 4885;
        while (true) {
            if (c2 == 6928) {
                uint256 d2;
                unchecked { d2 = b2 - c2 + 0x65D7A0; }
                if (b2 < a2.length) {
                    c2 = 7958;
                } else {
                    if (((uint256(uint32(b2)) * uint256(uint32(c2))) % 2) == ((uint256(uint32(b2)) % 2) * (uint256(uint32(c2)) % 2))) { c2 = 254; } else { d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0xE1212B)))); }
                }
            } else if (c2 == 2485) {
                b2++;
                c2 = 6928;
            } else if (c2 == 4885) {
                if (finished) {
                    if ((c2 & c2) <= (c2 | c2)) { c2 = 9626; } else { b2 = b2 ^ 0x41ED94; }
                } else {
                    c2 = 5322;
                }
            } else if (c2 == 5322) {
                b2 = 0;
                uint256 e2 = (c2 ^ 0xE4A141) & (c2 | 0x2FE02);
                c2 = 6928;
            } else if (c2 == 9626) {
                uint256 f2 = (b2 & 0x5C6C09) | ((b2 & 0x82E5B5) << 8);
                if (!((((uint256(uint32(f2)) * uint256(uint32(f2)) * uint256(uint32(f2))) - uint256(uint32(f2))) % 6) == 0)) {
                    b2 = uint256(keccak256(abi.encodePacked(b2, uint256(0xDB03E0))));
                }
                revert WrongPhase();
                uint256 g2 = (block.timestamp ^ 0xA345E6) & (b2 | 0xA4BA1D);
                c2 = 5322;
            } else if (c2 == 254) {
                break;
            } else if (c2 == 7958) {
                if (!(((uint256(uint16(c2)) * (uint256(uint16(c2)) + 1) * (uint256(uint16(c2)) + 2)) % 3) == 0)) {
                    revert();
                }
                h2(a2[b2]);
                c2 = 2485;
            } else {
                break;
            }
        }
    }

    function h2(address i2) internal {
        uint256 j2 = block.timestamp ^ 0x5E0069;
        uint256 k2;
        unchecked { k2 = j2 * 0x673A07 + block.number; }
        j2 = j2 ^ k2;
        uint256 l2 = 4083;
        while (true) {
            uint256 m2;
            if (!(((uint256(uint32(k2)) * (uint256(uint32(k2)) + 1)) % 2) == 0)) {
                l2 = ~l2;
            }
            unchecked { m2 = block.number * 0x8ECF3A + 0x76A20B; }
            if (l2 == 5253) {
                bool n2;
                unchecked { n2 = (((m2 | 1) * (m2 | 1)) % 2) == 1; }
                if (!n2) {
                    k2 = uint256(keccak256(abi.encodePacked(k2, uint256(0x47A547))));
                }
                uint256 o2;
                unchecked { o2 = l2 - l2 + 0x9E35DB; }
                revert AlreadyRegistered();
                l2 = 9831;
            } else if (l2 == 9831) {
                c1[i2] = true;
                uint256 p2 = l2 > l2 ? l2 : l2;
                registeredCount += 1;
                emit VoterRegistered(i2);
                break;
            } else if (l2 == 4083) {
                if (!(((uint256(uint16(k2)) * (uint256(uint16(k2)) + 1) * (uint256(uint16(k2)) + 2)) % 3) == 0)) {
                    m2 = m2 ^ 0x14C29D;
                }
                if (c1[i2]) {
                    if (!((l2 & l2) <= (l2 | l2))) {
                        j2 = uint256(keccak256(abi.encodePacked(j2, uint256(0x53C058))));
                    }
                    l2 = 5253;
                } else {
                    l2 = 9831;
                }
            } else {
                break;
            }
        }
    }

    function openVoting() external e1 {
        uint256 q2 = 6029;
        while (true) {
            uint256 r2 = q2 > block.number ? q2 : block.number;
            if (q2 == 6029) {
                if (votingOpen || finished) {
                    q2 = 8483;
                } else {
                    uint256 s2 = block.number >> 5;
                    q2 = 1613;
                }
            } else if (q2 == 1613) {
                if (candidateCount < 2) {
                    if (((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1) * (uint256(uint64(block.timestamp)) + 2)) % 3) == 0) { q2 = 2171; } else { revert(); }
                } else {
                    bool t2 = ((uint256(uint128(r2)) * (uint256(uint128(r2)) + 1)) % 2) == 0;
                    if (!t2) {
                        revert();
                    }
                    q2 = 9261;
                }
            } else if (q2 == 8483) {
                revert WrongPhase();
                bool u2 = ((uint256(uint64(q2)) * (uint256(uint64(q2)) + 1) * (uint256(uint64(q2)) + 2)) % 3) == 0;
                if (!u2) {
                    revert();
                }
                uint256 v2 = q2 >> 1;
                if (!(((uint256(uint64(v2)) * (uint256(uint64(v2)) + 1) * (uint256(uint64(v2)) + 2)) % 3) == 0)) {
                    revert();
                }
                q2 = 1613;
            } else if (q2 == 9261) {
                votingOpen = true;
                emit VotingOpened(candidateCount);
                break;
            } else if (q2 == 2171) {
                revert TooFewCandidates();
                uint256 w2 = block.timestamp >> 7;
                q2 = 9261;
            } else {
                break;
            }
        }
    }

    function vote(uint256 x2) external {
        uint256 y2 = 1602;
        while (true) {
            if (y2 == 3287) {
                if (d1[msg.sender]) {
                    if (!(((uint256(uint128(x2)) * uint256(uint128(x2))) % 4) < 2)) {
                        y2 = uint256(keccak256(abi.encodePacked(y2, uint256(0x64A675))));
                    }
                    y2 = 3866;
                } else {
                    y2 = 3760;
                }
            } else if (y2 == 5143) {
                revert NotRegistered();
                y2 = 3287;
            } else if (y2 == 8413) {
                if (!c1[msg.sender]) {
                    y2 = 5143;
                } else {
                    y2 = 3287;
                }
            } else if (y2 == 9143) {
                uint256 z2 = y2 % (y2 | 1);
                revert VotingClosed();
                y2 = 8413;
            } else if (y2 == 1602) {
                if (!votingOpen) {
                    y2 = 9143;
                } else {
                    bool a3;
                    unchecked { a3 = ((y2 * y2) % 4) < 2; }
                    if (a3) { y2 = 8413; } else { y2 = y2 ^ 0x4D8174; }
                }
            } else if (y2 == 3866) {
                uint256 b3 = x2 % (x2 | 1);
                revert AlreadyVoted();
                y2 = 3760;
            } else if (y2 == 6438) {
                revert UnknownCandidate(x2);
                y2 = 1093;
            } else if (y2 == 1093) {
                uint256 c3 = (y2 & 0xB43D66) | ((x2 & 0xCE1C71) << 1);
                d1[msg.sender] = true;
                b1[x2] += 1;
                bool d3;
                unchecked { d3 = (((y2 | 1) * (c3 | 1)) % 2) == 1; }
                if (!d3) {
                    c3 = uint256(keccak256(abi.encodePacked(c3, uint256(0x47C7FA))));
                }
                totalVotes += 1;
                y2 = 1114;
            } else if (y2 == 1114) {
                emit VoteCast(msg.sender, x2);
                break;
            } else if (y2 == 3760) {
                uint256 e3 = x2 % (block.timestamp | 1);
                if (x2 >= candidateCount) {
                    y2 = 6438;
                } else {
                    y2 = 1093;
                }
            } else {
                bool f3;
                unchecked { f3 = ((y2 * (y2 + 1)) % 2) == 0; }
                if (f3) { break; } else { x2 = ~x2; }
            }
        }
    }

    function closeVoting() external e1 {
        bool g3 = ((uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp))) * (uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp)))) >= ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) + (uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))));
        if (!g3) {
            revert();
        }
        uint256 h3;
        uint256 i3 = 2994;
        while (true) {
            if (i3 == 5486) {
                uint256 j3 = (i3 & 0x876A12) | ((h3 & 0x88C448) << 5);
                votingOpen = false;
                bool k3 = ((uint256(uint64(j3)) * uint256(uint64(j3))) % 8) != 5;
                if (!k3) {
                    j3 = uint256(keccak256(abi.encodePacked(j3, uint256(0xB5712C))));
                }
                uint256 l3 = (block.timestamp ^ 0xF1B8A1) & (i3 | 0xCF96F4);
                if (((uint256(uint128(i3)) * uint256(uint128(i3))) % 4) < 2) { finished = true; } else { j3 = j3 ^ 0x8A2B65; }
                h3 = p3();
                i3 = 5339;
            } else if (i3 == 8473) {
                revert VotingClosed();
                i3 = 5486;
            } else if (i3 == 2994) {
                if (!votingOpen) {
                    uint256 m3 = i3 > h3 ? i3 : h3;
                    i3 = 8473;
                } else {
                    i3 = 5486;
                }
            } else if (i3 == 5339) {
                uint256 n3 = block.timestamp % (h3 | 1);
                emit VotingEnded(h3, b1[h3]);
                bool o3 = ((uint256(uint32(h3)) * uint256(uint32(h3))) % 2) == ((uint256(uint32(h3)) % 2) * (uint256(uint32(h3)) % 2));
                if (o3) { break; } else { n3 = ~n3; }
            } else {
                break;
            }
        }
    }

    function p3() internal view returns (uint256 q3) {
        uint256 r3 = (q3 ^ 0xDD1451) & (q3 | 0x5890F1);
        uint256 s3;
        if (!(((uint256(uint64(q3)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(q3)) % 2) * (uint256(uint64(block.number)) % 2)))) {
            revert();
        }
        uint256 t3;
        uint256 u3;
        uint256 v3;
        unchecked { v3 = u3 * 0x80AE + 0xAB7D44; }
        uint256 w3 = 9462;
        while (true) {
            if (w3 == 1538) {
                uint256 x3;
                unchecked { x3 = t3 * 0xCA9A3B + 0x876138; }
                w3 = 8972;
            } else if (w3 == 3193) {
                u3 = b1[t3];
                if (u3 > s3) {
                    w3 = 7781;
                } else {
                    if (!((s3 | ~s3) == type(uint256).max)) {
                        w3 = uint256(keccak256(abi.encodePacked(w3, uint256(0x619D70))));
                    }
                    w3 = 1538;
                }
            } else if (w3 == 9462) {
                s3 = 0;
                t3 = 0;
                uint256 y3 = w3 ^ 0xACC596;
                uint256 z3;
                if (!(((uint256(uint64(t3)) + uint256(uint64(r3))) * (uint256(uint64(t3)) + uint256(uint64(r3)))) >= ((uint256(uint64(t3)) * uint256(uint64(t3))) + (uint256(uint64(r3)) * uint256(uint64(r3)))))) {
                    revert();
                }
                unchecked { z3 = y3 * 0xD4D885 + w3; }
                y3 = y3 ^ z3;
                w3 = 6636;
            } else if (w3 == 6636) {
                if (t3 < candidateCount) {
                    w3 = 3193;
                } else {
                    w3 = 4611;
                }
            } else if (w3 == 4611) {
                break;
            } else if (w3 == 8972) {
                if (((uint256(uint64(q3)) * (uint256(uint64(q3)) + 1) * (uint256(uint64(q3)) + 2)) % 3) == 0) { t3++; } else { t3 = ~t3; }
                w3 = 6636;
            } else if (w3 == 7781) {
                s3 = u3;
                q3 = t3;
                w3 = 1538;
            } else {
                break;
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 a4 = block.timestamp % (block.number | 1);
        uint256 b4 = 3926;
        uint256 c4 = b4 % (b4 | 1);
        while (true) {
            if (b4 == 3926) {
                if (!finished) {
                    if (!(((uint256(uint64(b4)) + uint256(uint64(b4))) * (uint256(uint64(b4)) + uint256(uint64(b4)))) >= ((uint256(uint64(b4)) * uint256(uint64(b4))) + (uint256(uint64(b4)) * uint256(uint64(b4)))))) {
                        b4 = uint256(keccak256(abi.encodePacked(b4, uint256(0xB547C6))));
                    }
                    b4 = 8551;
                } else {
                    b4 = 1682;
                }
            } else if (b4 == 1682) {
                uint256 d4;
                if (!(((a4 | block.number) & ~(a4 & block.number)) == (a4 ^ block.number))) {
                    d4 = uint256(keccak256(abi.encodePacked(d4, uint256(0x5B665C))));
                }
                unchecked { d4 = (b4 + 0x853F3) * (b4 ^ 0xB57752) - 0x3702AD; }
                bool e4;
                unchecked { e4 = ((d4 * (d4 + 1)) % 2) == 0; }
                if (!e4) {
                    revert();
                }
                return p3();
            } else if (b4 == 8551) {
                revert VotingStillOpen();
                uint256 f4;
                if (!((b4 & b4) <= (b4 | b4))) {
                    revert();
                }
                unchecked { f4 = b4 - block.number + 0x47760; }
                b4 = 1682;
            } else {
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 g4;
        uint256 h4;
        uint256 i4;
        uint256 j4 = 171;
        while (true) {
            uint256 k4 = (i4 & 0xFA3D78) | ((g4 & 0xAC409B) << 3);
            if (j4 == 9485) {
                uint256 l4 = j4 >> 7;
                h4++;
                j4 = 4635;
            } else if (j4 == 4901) {
                return 4;
            } else if (j4 == 9740) {
                g4 = b1[p3()];
                h4 = 0;
                i4 = 0;
                j4 = 3533;
            } else if (j4 == 4661) {
                return 2;
            } else if (j4 == 5292) {
                return 1;
            } else if (j4 == 8742) {
                if (b1[i4] == g4) {
                    j4 = 9485;
                } else {
                    j4 = 4635;
                }
            } else if (j4 == 4635) {
                uint256 m4 = (i4 ^ 0x8F3A9F) & (i4 | 0x485136);
                j4 = 8265;
            } else if (j4 == 7380) {
                if (totalVotes == 0) {
                    j4 = 5292;
                } else {
                    j4 = 1884;
                }
            } else if (j4 == 171) {
                if (!(((uint256(uint32(h4)) * (uint256(uint32(h4)) + 1)) % 2) == 0)) {
                    g4 = uint256(keccak256(abi.encodePacked(g4, uint256(0xD3981D))));
                }
                if (!finished) {
                    j4 = 240;
                } else {
                    j4 = 9740;
                }
            } else if (j4 == 1884) {
                if (h4 > 1) {
                    j4 = 4661;
                } else {
                    j4 = 5206;
                }
            } else if (j4 == 8265) {
                i4++;
                bool n4 = ((j4 | block.timestamp) & ~(j4 & block.timestamp)) == (j4 ^ block.timestamp);
                if (!n4) {
                    revert();
                }
                j4 = 3533;
            } else if (j4 == 5206) {
                if (g4 * 2 > totalVotes) {
                    j4 = 7051;
                } else {
                    j4 = 4901;
                }
            } else if (j4 == 7051) {
                uint256 o4;
                unchecked { o4 = block.timestamp * 0xC11AEB + 0xF0C918; }
                return 3;
            } else if (j4 == 240) {
                if (!((g4 | ~g4) == type(uint256).max)) {
                    j4 = uint256(keccak256(abi.encodePacked(j4, uint256(0xDD0289))));
                }
                return 0;
            } else if (j4 == 3533) {
                if (!((block.timestamp & block.timestamp) <= (block.timestamp | block.timestamp))) {
                    g4 = g4 ^ 0x52DF52;
                }
                if (i4 < candidateCount) {
                    j4 = 8742;
                } else {
                    j4 = 7380;
                }
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 p4 = block.timestamp > block.number ? block.timestamp : block.number;
        uint256 q4 = 2539;
        if (!(((uint256(uint64(q4)) * (uint256(uint64(q4)) + 1) * (uint256(uint64(q4)) + 2)) % 3) == 0)) {
            revert();
        }
        while (true) {
            uint256 r4;
            unchecked { r4 = q4 - q4 + 0x47924E; }
            if (q4 == 9866) {
                if (!(((uint256(uint64(q4)) * (uint256(uint64(q4)) + 1)) % 2) == 0)) {
                    q4 = q4 ^ 0xEB0661;
                }
                return totalVotes * 100 / registeredCount;
            } else if (q4 == 2539) {
                if (registeredCount == 0) {
                    uint256 s4 = q4 ^ 0xD7CF23;
                    uint256 t4;
                    unchecked { t4 = s4 * 0xF294F0 + block.number; }
                    if (((uint256(uint64(t4)) * uint256(uint64(q4))) % 2) == ((uint256(uint64(t4)) % 2) * (uint256(uint64(q4)) % 2))) { s4 = s4 ^ t4; } else { r4 = uint256(keccak256(abi.encodePacked(r4, uint256(0xE1DB0A)))); }
                    q4 = 3097;
                } else {
                    if (!(((p4 | r4) & ~(p4 & r4)) == (p4 ^ r4))) {
                        p4 = ~p4;
                    }
                    q4 = 9866;
                }
            } else if (q4 == 3097) {
                return 0;
            } else {
                uint256 u4 = (q4 & 0xEADD42) | ((q4 & 0x7113D4) << 6);
                break;
            }
        }
    }

    function tallyOf(uint256 v4) external view returns (uint256) {
        uint256 w4 = 5972;
        bool x4 = ((uint256(uint64(block.number)) * uint256(uint64(v4))) % 2) == ((uint256(uint64(block.number)) % 2) * (uint256(uint64(v4)) % 2));
        if (!x4) {
            w4 = w4 ^ 0x25F14E;
        }
        while (true) {
            uint256 y4;
            unchecked { y4 = w4 - w4 + 0xCE732D; }
            if (!(((uint256(uint128(block.number)) * (uint256(uint128(block.number)) + 1)) % 2) == 0)) {
                w4 = w4 ^ 0x1D62B1;
            }
            if (w4 == 9360) {
                if (!(((uint256(uint128(w4)) * (uint256(uint128(w4)) + 1)) % 2) == 0)) {
                    w4 = ~w4;
                }
                uint256 z4;
                unchecked { z4 = v4 - w4 + 0xA1462B; }
                return b1[v4];
            } else if (w4 == 4497) {
                revert UnknownCandidate(v4);
                if (!(((uint256(uint16(y4)) * (uint256(uint16(y4)) + 1) * (uint256(uint16(y4)) + 2)) % 3) == 0)) {
                    w4 = w4 ^ 0xD97995;
                }
                uint256 a5 = (w4 & 0x769980) | ((w4 & 0x74D1F4) << 5);
                w4 = 9360;
            } else if (w4 == 5972) {
                if (v4 >= candidateCount) {
                    w4 = 4497;
                } else {
                    w4 = 9360;
                }
            } else {
                uint256 b5 = w4 > w4 ? w4 : w4;
                break;
            }
        }
    }

    function candidateName(uint256 c5) external view returns (bytes32) {
        uint256 d5 = 5458;
        uint256 e5 = d5 >> 4;
        while (true) {
            uint256 f5;
            unchecked { f5 = block.number - c5 + 0x59AACA; }
            if (d5 == 8207) {
                bool g5 = ((uint256(uint32(d5)) + uint256(uint32(block.number))) * (uint256(uint32(d5)) + uint256(uint32(block.number)))) >= ((uint256(uint32(d5)) * uint256(uint32(d5))) + (uint256(uint32(block.number)) * uint256(uint32(block.number))));
                if (!g5) {
                    e5 = ~e5;
                }
                return a1[c5];
            } else if (d5 == 5458) {
                if (c5 >= candidateCount) {
                    d5 = 8339;
                } else {
                    if (!(((e5 ^ block.number) | (e5 & block.number)) == (e5 | block.number))) {
                        revert();
                    }
                    uint256 h5 = (c5 ^ 0xEBCA) & (block.timestamp | 0xBAC36E);
                    d5 = 8207;
                }
            } else if (d5 == 8339) {
                uint256 i5 = block.number >> 8;
                if (!(((uint256(uint64(d5)) * (uint256(uint64(d5)) + 1)) % 2) == 0)) {
                    d5 = uint256(keccak256(abi.encodePacked(d5, uint256(0x485B9C))));
                }
                revert UnknownCandidate(c5);
                bool j5;
                unchecked { j5 = ((e5 * (e5 + 1)) % 2) == 0; }
                if (!j5) {
                    d5 = uint256(keccak256(abi.encodePacked(d5, uint256(0x79DA81))));
                }
                d5 = 8207;
            } else {
                break;
            }
        }
    }

    function hasVoted(address k5) external view returns (bool) {
        uint256 l5;
        unchecked { l5 = block.number - block.number + 0xA6DFEA; }
        if (!((l5 & l5) <= (l5 | l5))) {
            l5 = uint256(keccak256(abi.encodePacked(l5, uint256(0x1494B9))));
        }
        return d1[k5];
    }

    function isRegistered(address m5) external view returns (bool) {
        uint256 n5 = block.number % (block.number | 1);
        bool o5 = ((n5 | n5) & ~(n5 & n5)) == (n5 ^ n5);
        if (o5) { return c1[m5]; } else { n5 = uint256(keccak256(abi.encodePacked(n5, uint256(0x78E71E)))); }
    }
}
