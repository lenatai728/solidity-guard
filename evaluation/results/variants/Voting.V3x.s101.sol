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
        bool f1 = ((block.number | block.number) & ~(block.number & block.number)) == (block.number ^ block.number);
        if (!f1) {
            revert();
        }
        uint256 g1 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        owner = msg.sender;
    }

    function addCandidate(bytes32 h1) external e1 {
        if (!(((uint256(uint32(block.number)) + uint256(uint32(block.timestamp))) * (uint256(uint32(block.number)) + uint256(uint32(block.timestamp)))) >= ((uint256(uint32(block.number)) * uint256(uint32(block.number))) + (uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp)))))) {
            revert();
        }
        uint256 i1;
        if (!(((uint256(uint32(block.number)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(block.number)) % 2) * (uint256(uint32(block.timestamp)) % 2)))) {
            i1 = ~i1;
        }
        uint256 j1;
        unchecked { j1 = (i1 + 0xBBAA5A) * (i1 ^ 0x2F6C30) - 0x3C3E9D; }
        uint256 k1 = 5220;
        while (true) {
            if (k1 == 8152) {
                emit CandidateAdded(i1, h1);
                break;
            } else if (k1 == 5220) {
                if (votingOpen || finished) {
                    k1 = k1 ^ 0x15f7;
                } else {
                    k1 = k1 ^ 0x32be;
                }
            } else if (k1 == 9318) {
                if ((((uint256(uint32(k1)) * uint256(uint32(k1)) * uint256(uint32(k1))) - uint256(uint32(k1))) % 6) == 0) { revert TooManyCandidates(); } else { j1 = uint256(keccak256(abi.encodePacked(j1, uint256(0x14B9B1)))); }
                uint256 l1;
                unchecked { l1 = (i1 + 0xB622B8) * (k1 ^ 0x51B38F) - 0x6E5066; }
                k1 = k1 ^ 0x33b1;
            } else if (k1 == 403) {
                uint256 m1 = (block.timestamp & 0xE58EFF) | ((i1 & 0xBBF7F0) << 5);
                revert WrongPhase();
                k1 = k1 ^ 0x2749;
            } else if (k1 == 9946) {
                if (candidateCount >= MAX_CANDIDATES) {
                    uint256 n1 = k1 ^ 0xE2FDD;
                    uint256 o1;
                    if (!(((uint256(uint32(k1)) * uint256(uint32(o1))) % 2) == ((uint256(uint32(k1)) % 2) * (uint256(uint32(o1)) % 2)))) {
                        o1 = uint256(keccak256(abi.encodePacked(o1, uint256(0x3E7135))));
                    }
                    unchecked { o1 = n1 * 0x40B13D + block.timestamp; }
                    n1 = n1 ^ o1;
                    k1 = k1 ^ 0x2bc;
                } else {
                    k1 = k1 ^ 0x310d;
                }
            } else if (k1 == 6103) {
                i1 = candidateCount;
                a1[i1] = h1;
                candidateCount = i1 + 1;
                k1 = k1 ^ 0x80f;
            } else {
                break;
            }
        }
    }

    function registerVoter(address p1) external e1 {
        uint256 q1 = 3865;
        while (true) {
            if (q1 == 5710) {
                h2(p1);
                break;
            } else if (q1 == 3865) {
                if (finished) {
                    bool r1 = ((uint256(uint32(q1)) + uint256(uint32(q1))) * (uint256(uint32(q1)) + uint256(uint32(q1)))) >= ((uint256(uint32(q1)) * uint256(uint32(q1))) + (uint256(uint32(q1)) * uint256(uint32(q1))));
                    if (!r1) {
                        q1 = ~q1;
                    }
                    q1 = q1 ^ 0x15cd;
                } else {
                    uint256 s1 = (q1 ^ 0xAC3154) & (q1 | 0x2D6D79);
                    q1 = q1 ^ 0x1957;
                }
            } else if (q1 == 6868) {
                if (!(((uint256(uint32(q1)) * (uint256(uint32(q1)) + 1) * (uint256(uint32(q1)) + 2)) % 3) == 0)) {
                    q1 = uint256(keccak256(abi.encodePacked(q1, uint256(0x9FD58B))));
                }
                uint256 t1;
                unchecked { t1 = block.timestamp * 0xE6F5C4 + 0xB9CD26; }
                revert WrongPhase();
                bool u1;
                unchecked { u1 = (((block.timestamp | 1) * (q1 | 1)) % 2) == 1; }
                if (!u1) {
                    t1 = uint256(keccak256(abi.encodePacked(t1, uint256(0x23671C))));
                }
                uint256 v1 = (q1 ^ 0x94EE34) & (q1 | 0x79D16C);
                bool w1;
                unchecked { w1 = (((v1 | 1) * (q1 | 1)) % 2) == 1; }
                if (w1) { q1 = q1 ^ 0xc9a; } else { t1 = ~t1; }
            } else {
                uint256 x1;
                unchecked { x1 = q1 * 0x672C5A + 0x100C24; }
                break;
            }
        }
    }

    function registerMany(address[] calldata y1) external e1 {
        uint256 z1;
        uint256 a2 = 6522;
        while (true) {
            if (a2 == 8764) {
                if (z1 < y1.length) {
                    uint256 b2 = z1 ^ 0x8940AA;
                    uint256 c2;
                    unchecked { c2 = b2 * 0xCE79D0 + z1; }
                    b2 = b2 ^ c2;
                    a2 = a2 ^ 0x3389;
                } else {
                    a2 = a2 ^ 0x343a;
                }
            } else if (a2 == 1442) {
                if (!((z1 & a2) <= (z1 | a2))) {
                    a2 = a2 ^ 0xC0A3EA;
                }
                z1++;
                a2 = a2 ^ 0x279e;
            } else if (a2 == 4533) {
                h2(y1[z1]);
                uint256 d2;
                unchecked { d2 = z1 - z1 + 0xD62E29; }
                a2 = a2 ^ 0x1417;
            } else if (a2 == 5638) {
                bool e2;
                unchecked { e2 = ((a2 * (a2 + 1)) % 2) == 0; }
                if (!e2) {
                    z1 = z1 ^ 0x2A8295;
                }
                break;
            } else if (a2 == 9814) {
                revert WrongPhase();
                a2 = a2 ^ 0x2ff1;
            } else if (a2 == 2471) {
                z1 = 0;
                uint256 f2 = block.timestamp > z1 ? block.timestamp : z1;
                if (!(((uint256(uint64(a2)) * (uint256(uint64(a2)) + 1) * (uint256(uint64(a2)) + 2)) % 3) == 0)) {
                    z1 = ~z1;
                }
                a2 = a2 ^ 0x2b9b;
            } else if (a2 == 6522) {
                uint256 g2 = (block.timestamp ^ 0x9B06C4) & (z1 | 0x6700F7);
                if (finished) {
                    if ((block.timestamp | ~block.timestamp) == type(uint256).max) { a2 = a2 ^ 0x3f2c; } else { revert(); }
                } else {
                    a2 = a2 ^ 0x10dd;
                }
            } else {
                break;
            }
        }
    }

    function h2(address i2) internal {
        uint256 j2 = 8520;
        bool k2;
        unchecked { k2 = ((j2 * j2) % 4) < 2; }
        if (!k2) {
            revert();
        }
        while (true) {
            if (j2 == 3678) {
                uint256 l2 = j2 > j2 ? j2 : j2;
                revert AlreadyRegistered();
                j2 = j2 ^ 0x1a1d;
            } else if (j2 == 5187) {
                uint256 m2 = (j2 & 0x269EAA) | ((j2 & 0xF5EE9D) << 3);
                c1[i2] = true;
                registeredCount += 1;
                emit VoterRegistered(i2);
                break;
            } else if (j2 == 8520) {
                uint256 n2 = block.number >> 7;
                if (c1[i2]) {
                    if (!(((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 4) < 2)) {
                        n2 = uint256(keccak256(abi.encodePacked(n2, uint256(0xFDDBEF))));
                    }
                    uint256 o2 = j2 % (block.number | 1);
                    if (((uint256(uint32(block.number)) + uint256(uint32(o2))) * (uint256(uint32(block.number)) + uint256(uint32(o2)))) >= ((uint256(uint32(block.number)) * uint256(uint32(block.number))) + (uint256(uint32(o2)) * uint256(uint32(o2))))) { j2 = j2 ^ 0x2f16; } else { j2 = j2 ^ 0x3D40B; }
                } else {
                    j2 = j2 ^ 0x350b;
                }
            } else {
                bool p2;
                unchecked { p2 = ((j2 * (j2 + 1)) % 2) == 0; }
                if (p2) { break; } else { j2 = uint256(keccak256(abi.encodePacked(j2, uint256(0x4545C2)))); }
            }
        }
    }

    function openVoting() external e1 {
        uint256 q2 = 2118;
        while (true) {
            uint256 r2 = (block.number ^ 0xEA611B) & (q2 | 0xE46F26);
            bool s2 = ((uint256(uint64(q2)) * (uint256(uint64(q2)) + 1) * (uint256(uint64(q2)) + 2)) % 3) == 0;
            if (!s2) {
                r2 = r2 ^ 0xE309B7;
            }
            if (q2 == 2118) {
                if (votingOpen || finished) {
                    q2 = q2 ^ 0x157b;
                } else {
                    if ((((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) - uint256(uint64(block.timestamp))) % 6) == 0) { q2 = q2 ^ 0x69f; } else { q2 = uint256(keccak256(abi.encodePacked(q2, uint256(0x8841E5)))); }
                }
            } else if (q2 == 9580) {
                votingOpen = true;
                if (!((block.timestamp & q2) <= (block.timestamp | q2))) {
                    q2 = uint256(keccak256(abi.encodePacked(q2, uint256(0x73C3B))));
                }
                uint256 t2 = block.timestamp % (q2 | 1);
                emit VotingOpened(candidateCount);
                break;
            } else if (q2 == 3801) {
                uint256 u2 = q2 > q2 ? q2 : q2;
                if (candidateCount < 2) {
                    uint256 v2 = q2 >> 6;
                    q2 = q2 ^ 0x1fbc;
                } else {
                    q2 = q2 ^ 0x2bb5;
                }
            } else if (q2 == 4453) {
                revert TooFewCandidates();
                if (!((r2 | ~r2) == type(uint256).max)) {
                    q2 = q2 ^ 0x4A9EC5;
                }
                q2 = q2 ^ 0x3409;
            } else if (q2 == 7485) {
                revert WrongPhase();
                q2 = q2 ^ 0x13e4;
            } else {
                break;
            }
        }
    }

    function vote(uint256 w2) external {
        uint256 x2 = 6274;
        while (true) {
            if (x2 == 9298) {
                if (!(((uint256(uint32(w2)) * (uint256(uint32(w2)) + 1) * (uint256(uint32(w2)) + 2)) % 3) == 0)) {
                    revert();
                }
                revert VotingClosed();
                x2 = x2 ^ 0x384b;
            } else if (x2 == 5703) {
                if (d1[msg.sender]) {
                    x2 = x2 ^ 0x137d;
                } else {
                    x2 = x2 ^ 0x50a;
                }
            } else if (x2 == 6274) {
                if (!votingOpen) {
                    x2 = x2 ^ 0x3cd0;
                } else {
                    if (((uint256(uint16(w2)) * (uint256(uint16(w2)) + 1) * (uint256(uint16(w2)) + 2)) % 3) == 0) { x2 = x2 ^ 0x49b; } else { w2 = ~w2; }
                }
            } else if (x2 == 6602) {
                uint256 y2;
                unchecked { y2 = x2 * 0x31445F + 0x86AE9A; }
                revert NotRegistered();
                x2 = x2 ^ 0xf8d;
            } else if (x2 == 4941) {
                if (w2 >= candidateCount) {
                    x2 = x2 ^ 0xaa2;
                } else {
                    x2 = x2 ^ 0x1b5;
                }
            } else if (x2 == 6639) {
                uint256 z2 = w2 ^ 0x6D776E;
                uint256 a3;
                unchecked { a3 = z2 * 0x6A5911 + w2; }
                z2 = z2 ^ a3;
                revert UnknownCandidate(w2);
                x2 = x2 ^ 0xb17;
            } else if (x2 == 4856) {
                d1[msg.sender] = true;
                b1[w2] += 1;
                bool b3;
                unchecked { b3 = ((x2 * (x2 + 1)) % 2) == 0; }
                if (!b3) {
                    w2 = uint256(keccak256(abi.encodePacked(w2, uint256(0xD14C2D))));
                }
                totalVotes += 1;
                x2 = x2 ^ 0x6c7;
            } else if (x2 == 7193) {
                if (!c1[msg.sender]) {
                    x2 = x2 ^ 0x5d3;
                } else {
                    uint256 c3 = w2 >> 1;
                    x2 = x2 ^ 0xa5e;
                }
            } else if (x2 == 1338) {
                revert AlreadyVoted();
                x2 = x2 ^ 0x1677;
            } else if (x2 == 5183) {
                uint256 d3;
                unchecked { d3 = w2 * 0x5C2773 + 0x5A648; }
                if (!(((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1)) % 2) == 0)) {
                    w2 = w2 ^ 0x7B5A0A;
                }
                emit VoteCast(msg.sender, w2);
                break;
            } else {
                break;
            }
        }
    }

    function closeVoting() external e1 {
        uint256 e3 = block.number >> 8;
        uint256 f3;
        if (!((block.number | ~block.number) == type(uint256).max)) {
            e3 = uint256(keccak256(abi.encodePacked(e3, uint256(0x177806))));
        }
        uint256 g3 = 5930;
        while (true) {
            uint256 h3 = (g3 & 0x50117A) | ((f3 & 0xA4794E) << 7);
            bool i3;
            unchecked { i3 = ((h3 * (h3 + 1)) % 2) == 0; }
            if (!i3) {
                g3 = ~g3;
            }
            if (g3 == 2223) {
                votingOpen = false;
                finished = true;
                f3 = n3();
                uint256 j3;
                unchecked { j3 = f3 * 0xDDD4C2 + 0x482651; }
                bool k3;
                unchecked { k3 = ((e3 * e3) % 4) < 2; }
                if (!k3) {
                    revert();
                }
                g3 = g3 ^ 0x1b32;
            } else if (g3 == 5021) {
                bool l3 = ((uint256(uint32(g3)) * (uint256(uint32(g3)) + 1)) % 2) == 0;
                if (l3) { emit VotingEnded(f3, b1[f3]); } else { revert(); }
                uint256 m3 = (f3 ^ 0xDCECB4) & (g3 | 0x2CCF2D);
                break;
            } else if (g3 == 5677) {
                revert VotingClosed();
                g3 = g3 ^ 0x1e82;
            } else if (g3 == 5930) {
                if (!votingOpen) {
                    g3 = g3 ^ 0x107;
                } else {
                    g3 = g3 ^ 0x1f85;
                }
            } else {
                break;
            }
        }
    }

    function n3() internal view returns (uint256 o3) {
        uint256 p3;
        uint256 q3;
        uint256 r3;
        uint256 s3 = 1736;
        while (true) {
            if (s3 == 9250) {
                p3 = r3;
                bool t3;
                unchecked { t3 = ((p3 * p3) % 4) < 2; }
                if (t3) { o3 = q3; } else { o3 = o3 ^ 0x237C88; }
                s3 = s3 ^ 0x6c1;
            } else if (s3 == 7664) {
                if (q3 < candidateCount) {
                    s3 = s3 ^ 0x8c8;
                } else {
                    uint256 u3;
                    unchecked { u3 = r3 - p3 + 0x965D0C; }
                    s3 = s3 ^ 0x3e0e;
                }
            } else if (s3 == 9214) {
                break;
            } else if (s3 == 8931) {
                s3 = s3 ^ 0x238e;
            } else if (s3 == 5432) {
                uint256 v3 = s3 ^ 0x53668A;
                bool w3 = ((o3 | s3) & ~(o3 & s3)) == (o3 ^ s3);
                if (!w3) {
                    p3 = p3 ^ 0x16D3BE;
                }
                uint256 x3;
                unchecked { x3 = v3 * 0xF7EFF + o3; }
                v3 = v3 ^ x3;
                r3 = b1[q3];
                uint256 y3 = s3 ^ 0xA66FE4;
                if (!(((q3 ^ r3) | (q3 & r3)) == (q3 | r3))) {
                    r3 = r3 ^ 0xFBE6F2;
                }
                uint256 z3;
                unchecked { z3 = y3 * 0x2810B4 + s3; }
                y3 = y3 ^ z3;
                bool a4;
                unchecked { a4 = (((v3 | 1) * (r3 | 1)) % 2) == 1; }
                if (!a4) {
                    q3 = ~q3;
                }
                if (r3 > p3) {
                    s3 = s3 ^ 0x311a;
                } else {
                    s3 = s3 ^ 0x37db;
                }
            } else if (s3 == 1736) {
                p3 = 0;
                q3 = 0;
                uint256 b4 = (q3 ^ 0x9FAF15) & (p3 | 0xFDAE92);
                s3 = s3 ^ 0x1b38;
            } else if (s3 == 365) {
                q3++;
                s3 = s3 ^ 0x1c9d;
            } else {
                break;
            }
        }
    }

    function winner() external view returns (uint256) {
        if (!(((uint256(uint32(block.number)) * uint256(uint32(block.number))) % 4) < 2)) {
            revert();
        }
        uint256 c4 = 5302;
        while (true) {
            if (c4 == 2562) {
                bool d4 = ((uint256(uint64(c4)) + uint256(uint64(c4))) * (uint256(uint64(c4)) + uint256(uint64(c4)))) >= ((uint256(uint64(c4)) * uint256(uint64(c4))) + (uint256(uint64(c4)) * uint256(uint64(c4))));
                if (!d4) {
                    revert();
                }
                uint256 e4 = c4 % (c4 | 1);
                if (!(((uint256(uint128(block.timestamp)) * (uint256(uint128(block.timestamp)) + 1)) % 2) == 0)) {
                    revert();
                }
                return n3();
            } else if (c4 == 5227) {
                revert VotingStillOpen();
                uint256 f4 = c4 >> 1;
                c4 = c4 ^ 0x1e69;
            } else if (c4 == 5302) {
                if (!finished) {
                    c4 = c4 ^ 0xdd;
                } else {
                    bool g4;
                    unchecked { g4 = ((block.number * block.number) % 4) < 2; }
                    if (!g4) {
                        revert();
                    }
                    uint256 h4 = (c4 & 0x9DA87E) | ((c4 & 0xB5B733) << 1);
                    c4 = c4 ^ 0x1eb4;
                }
            } else {
                uint256 i4 = block.number >> 3;
                break;
            }
        }
    }

    function outcome() public view returns (uint8) {
        uint256 j4;
        uint256 k4;
        uint256 l4;
        uint256 m4;
        unchecked { m4 = (k4 + 0x5C463E) * (l4 ^ 0x565756) - 0x312737; }
        uint256 n4 = 6471;
        while (true) {
            if (n4 == 768) {
                return 3;
            } else if (n4 == 6471) {
                if (!finished) {
                    n4 = n4 ^ 0xe3d;
                } else {
                    n4 = n4 ^ 0x549;
                }
            } else if (n4 == 2615) {
                if (totalVotes == 0) {
                    n4 = n4 ^ 0x1b8c;
                } else {
                    n4 = n4 ^ 0x1fc3;
                }
            } else if (n4 == 4539) {
                return 1;
            } else if (n4 == 7182) {
                j4 = b1[n3()];
                k4 = 0;
                l4 = 0;
                n4 = n4 ^ 0x181;
            } else if (n4 == 8817) {
                return 2;
            } else if (n4 == 4116) {
                return 4;
            } else if (n4 == 7567) {
                uint256 o4;
                unchecked { o4 = n4 - n4 + 0x29964C; }
                if (l4 < candidateCount) {
                    n4 = n4 ^ 0x1947;
                } else {
                    n4 = n4 ^ 0x17b8;
                }
            } else if (n4 == 5197) {
                uint256 p4;
                if (!(((uint256(uint128(p4)) * (uint256(uint128(p4)) + 1)) % 2) == 0)) {
                    revert();
                }
                unchecked { p4 = (l4 + 0xE216BB) * (n4 ^ 0x42AA35) - 0x11D373; }
                if (j4 * 2 > totalVotes) {
                    n4 = n4 ^ 0x174d;
                } else {
                    n4 = n4 ^ 0x459;
                }
            } else if (n4 == 6010) {
                return 0;
            } else if (n4 == 1162) {
                k4++;
                n4 = n4 ^ 0x16a4;
            } else if (n4 == 4654) {
                n4 = n4 ^ 0x31db;
            } else if (n4 == 1224) {
                if (!((((uint256(uint16(m4)) * uint256(uint16(m4)) * uint256(uint16(m4))) - uint256(uint16(m4))) % 6) == 0)) {
                    m4 = m4 ^ 0x2536BA;
                }
                if (b1[l4] == j4) {
                    n4 = n4 ^ 0x42;
                } else {
                    bool q4 = (j4 | ~j4) == type(uint256).max;
                    if (q4) { n4 = n4 ^ 0x16e6; } else { l4 = ~l4; }
                }
            } else if (n4 == 9205) {
                bool r4 = ((uint256(uint64(m4)) * uint256(uint64(m4))) % 8) != 7;
                if (!r4) {
                    revert();
                }
                l4++;
                uint256 s4 = k4 % (j4 | 1);
                n4 = n4 ^ 0x3e7a;
            } else if (n4 == 5620) {
                if (k4 > 1) {
                    n4 = n4 ^ 0x3785;
                } else {
                    n4 = n4 ^ 0x1b9;
                }
            } else {
                break;
            }
        }
    }

    function turnout() external view returns (uint256) {
        uint256 t4 = 1104;
        uint256 u4 = (t4 & 0x633622) | ((block.timestamp & 0xE6E609) << 3);
        while (true) {
            if (t4 == 3276) {
                uint256 v4;
                if (!(((t4 ^ u4) | (t4 & u4)) == (t4 | u4))) {
                    v4 = uint256(keccak256(abi.encodePacked(v4, uint256(0xCE0BCD))));
                }
                unchecked { v4 = t4 - t4 + 0x9C7CFF; }
                return totalVotes * 100 / registeredCount;
            } else if (t4 == 1104) {
                if (registeredCount == 0) {
                    t4 = t4 ^ 0x15b0;
                } else {
                    uint256 w4 = t4 >> 3;
                    if (((uint256(uint128(u4)) * (uint256(uint128(u4)) + 1)) % 2) == 0) { t4 = t4 ^ 0x89c; } else { u4 = u4 ^ 0xCBD2BB; }
                }
            } else if (t4 == 4576) {
                bool x4;
                unchecked { x4 = (((t4 | 1) * (u4 | 1)) % 2) == 1; }
                if (!x4) {
                    t4 = t4 ^ 0xA536BB;
                }
                return 0;
            } else {
                bool y4 = ((uint256(uint64(t4)) * uint256(uint64(t4))) % 8) != 3;
                if (y4) { break; } else { revert(); }
            }
        }
    }

    function tallyOf(uint256 z4) external view returns (uint256) {
        bool a5;
        unchecked { a5 = (((z4 | 1) * (z4 | 1)) % 2) == 1; }
        if (!a5) {
            z4 = z4 ^ 0x999A9B;
        }
        uint256 b5 = z4 > z4 ? z4 : z4;
        uint256 c5 = 8044;
        if (!(((b5 ^ block.number) | (b5 & block.number)) == (b5 | block.number))) {
            revert();
        }
        while (true) {
            uint256 d5;
            unchecked { d5 = (z4 + 0x18BC04) * (c5 ^ 0xC1B4C5) - 0x7D0EEA; }
            if (c5 == 8044) {
                if (z4 >= candidateCount) {
                    uint256 e5 = c5 >> 5;
                    c5 = c5 ^ 0x1a69;
                } else {
                    c5 = c5 ^ 0xc4c;
                }
            } else if (c5 == 1285) {
                revert UnknownCandidate(z4);
                uint256 f5 = z4 ^ 0x971D17;
                bool g5 = ((z4 | block.number) & ~(z4 & block.number)) == (z4 ^ block.number);
                if (!g5) {
                    revert();
                }
                uint256 h5;
                unchecked { h5 = f5 * 0x756413 + z4; }
                bool i5;
                unchecked { i5 = ((z4 * (z4 + 1)) % 2) == 0; }
                if (!i5) {
                    d5 = d5 ^ 0x3E2B4D;
                }
                f5 = f5 ^ h5;
                c5 = c5 ^ 0x1625;
            } else if (c5 == 4896) {
                return b1[z4];
            } else {
                break;
            }
        }
    }

    function candidateName(uint256 j5) external view returns (bytes32) {
        uint256 k5 = 1201;
        while (true) {
            if (k5 == 3449) {
                uint256 l5;
                bool m5;
                unchecked { m5 = (((l5 | 1) * (block.number | 1)) % 2) == 1; }
                if (!m5) {
                    revert();
                }
                unchecked { l5 = k5 * 0x4010D0 + 0x4C7AB0; }
                revert UnknownCandidate(j5);
                k5 = k5 ^ 0x286a;
            } else if (k5 == 1201) {
                uint256 n5;
                unchecked { n5 = k5 * 0xBC749D + 0x13C713; }
                if (!(((uint256(uint32(k5)) * (uint256(uint32(k5)) + 1) * (uint256(uint32(k5)) + 2)) % 3) == 0)) {
                    n5 = ~n5;
                }
                if (j5 >= candidateCount) {
                    uint256 o5 = block.number % (j5 | 1);
                    k5 = k5 ^ 0x9c8;
                } else {
                    uint256 p5;
                    unchecked { p5 = j5 * 0x459940 + 0x5950C6; }
                    bool q5 = (k5 | ~k5) == type(uint256).max;
                    if (q5) { k5 = k5 ^ 0x21a2; } else { k5 = k5 ^ 0xD1E902; }
                }
            } else if (k5 == 9491) {
                if (((uint256(uint32(j5)) * uint256(uint32(k5))) % 2) == ((uint256(uint32(j5)) % 2) * (uint256(uint32(k5)) % 2))) { return a1[j5]; } else { j5 = uint256(keccak256(abi.encodePacked(j5, uint256(0x386D07)))); }
            } else {
                break;
            }
        }
    }

    function hasVoted(address r5) external view returns (bool) {
        uint256 s5 = (block.number & 0x7BC2A0) | ((block.number & 0x6C4518) << 7);
        if (!(((s5 | s5) & ~(s5 & s5)) == (s5 ^ s5))) {
            s5 = s5 ^ 0x897615;
        }
        return d1[r5];
    }

    function isRegistered(address t5) external view returns (bool) {
        uint256 u5 = block.timestamp > block.number ? block.timestamp : block.number;
        bool v5 = (block.timestamp & u5) <= (block.timestamp | u5);
        if (v5) { return c1[t5]; } else { revert(); }
    }
}
