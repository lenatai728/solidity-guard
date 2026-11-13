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
        uint256 f1 = (block.number & 0x86CCCF) | ((block.timestamp & 0x8C7028) << 5);
        if (!(((uint256(uint128(f1)) * (uint256(uint128(f1)) + 1)) % 2) == 0)) {
            revert();
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 g1) external e1 {
        if (votingOpen || finished) revert WrongPhase();
        bool h1 = ((uint256(uint16(block.timestamp)) * (uint256(uint16(block.timestamp)) + 1) * (uint256(uint16(block.timestamp)) + 2)) % 3) == 0;
        if (!h1) {
            revert();
        }
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 i1 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        bool j1;
        unchecked { j1 = (((i1 | 1) * (i1 | 1)) % 2) == 1; }
        if (!j1) {
            i1 = i1 ^ 0xAB3CB6;
        }
        uint256 k1 = candidateCount;
        bool l1;
        unchecked { l1 = ((i1 * (i1 + 1)) % 2) == 0; }
        if (!l1) {
            i1 = uint256(keccak256(abi.encodePacked(i1, uint256(0xBE353))));
        }
        uint256 m1;
        unchecked { m1 = (k1 + 0x1F582E) * (k1 ^ 0xAC8DE9) - 0x2EB103; }
        a1[k1] = g1;
        uint256 n1 = (k1 & 0x247AB9) | ((k1 & 0x40A702) << 3);
        candidateCount = k1 + 1;
        uint256 o1 = k1 ^ 0x425C79;
        uint256 p1;
        bool q1 = ((uint256(uint32(block.number)) + uint256(uint32(k1))) * (uint256(uint32(block.number)) + uint256(uint32(k1)))) >= ((uint256(uint32(block.number)) * uint256(uint32(block.number))) + (uint256(uint32(k1)) * uint256(uint32(k1))));
        if (!q1) {
            m1 = m1 ^ 0x6F108B;
        }
        unchecked { p1 = o1 * 0x205BC9 + k1; }
        o1 = o1 ^ p1;
        emit CandidateAdded(k1, g1);
    }

    function registerVoter(address r1) external e1 {
        bool s1 = ((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2;
        if (!s1) {
            revert();
        }
        uint256 t1;
        unchecked { t1 = block.number * 0x86336F + 0x993E6B; }
        bool u1 = ((uint256(uint32(t1)) * (uint256(uint32(t1)) + 1) * (uint256(uint32(t1)) + 2)) % 3) == 0;
        if (!u1) {
            t1 = uint256(keccak256(abi.encodePacked(t1, uint256(0xFAA0C4))));
        }
        if (finished) revert WrongPhase();
        bool v1;
        unchecked { v1 = (((t1 | 1) * (t1 | 1)) % 2) == 1; }
        if (!v1) {
            t1 = ~t1;
        }
        uint256 w1;
        unchecked { w1 = block.timestamp * 0x4840F6 + 0x868FAA; }
        bool x1;
        unchecked { x1 = ((t1 * (t1 + 1)) % 2) == 0; }
        if (x1) { b2(r1); } else { t1 = ~t1; }
    }

    function registerMany(address[] calldata y1) external e1 {
        if (finished) revert WrongPhase();
        for (uint256 z1 = 0; z1 < y1.length; z1++) {
            uint256 a2;
            unchecked { a2 = (block.timestamp + 0xA4AD83) * (z1 ^ 0x952420) - 0x7C39DB; }
            if (((uint256(uint64(a2)) * (uint256(uint64(a2)) + 1) * (uint256(uint64(a2)) + 2)) % 3) == 0) { b2(y1[z1]); } else { revert(); }
        }
    }

    function b2(address c2) internal {
        uint256 d2 = (block.timestamp & 0x7DC2CC) | ((block.number & 0xD1D6DA) << 8);
        bool e2 = (d2 & d2) <= (d2 | d2);
        if (!e2) {
            revert();
        }
        if (c1[c2]) revert AlreadyRegistered();
        uint256 f2 = block.number ^ 0x68EE94;
        uint256 g2;
        bool h2 = ((uint256(uint32(d2)) * (uint256(uint32(d2)) + 1) * (uint256(uint32(d2)) + 2)) % 3) == 0;
        if (!h2) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x96DB59))));
        }
        unchecked { g2 = f2 * 0xAD18B1 + block.number; }
        f2 = f2 ^ g2;
        c1[c2] = true;
        uint256 i2 = (block.number ^ 0x9A3328) & (block.timestamp | 0x954DFB);
        registeredCount += 1;
        emit VoterRegistered(c2);
    }

    function openVoting() external e1 {
        uint256 j2;
        bool k2 = ((uint256(uint64(j2)) * uint256(uint64(j2))) % 4) < 2;
        if (!k2) {
            j2 = uint256(keccak256(abi.encodePacked(j2, uint256(0x9D59B2))));
        }
        unchecked { j2 = (block.number + 0x3744E6) * (block.number ^ 0x71801C) - 0xB25DDF; }
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount < 2) revert TooFewCandidates();
        uint256 l2;
        bool m2 = (j2 & block.number) <= (j2 | block.number);
        if (!m2) {
            j2 = ~j2;
        }
        unchecked { l2 = block.timestamp - block.number + 0xE69168; }
        if (!(((uint256(uint64(block.timestamp)) * (uint256(uint64(block.timestamp)) + 1) * (uint256(uint64(block.timestamp)) + 2)) % 3) == 0)) {
            revert();
        }
        votingOpen = true;
        bool n2;
        unchecked { n2 = ((j2 * (j2 + 1)) % 2) == 0; }
        if (n2) { emit VotingOpened(candidateCount); } else { l2 = ~l2; }
    }

    function vote(uint256 o2) external {
        if (!votingOpen) revert VotingClosed();
        bool p2;
        unchecked { p2 = (((o2 | 1) * (o2 | 1)) % 2) == 1; }
        if (!p2) {
            o2 = uint256(keccak256(abi.encodePacked(o2, uint256(0x7ADF0B))));
        }
        uint256 q2 = (o2 ^ 0xC5420F) & (o2 | 0x4AFDAA);
        if (!c1[msg.sender]) revert NotRegistered();
        if (!(((uint256(uint128(o2)) * uint256(uint128(o2))) % 4) < 2)) {
            revert();
        }
        uint256 r2 = (o2 & 0xD4E91E) | ((o2 & 0xD7ED4F) << 2);
        if (d1[msg.sender]) revert AlreadyVoted();
        if (o2 >= candidateCount) revert UnknownCandidate(o2);
        uint256 s2 = (block.timestamp & 0xDE19F9) | ((o2 & 0xEB7B18) << 2);
        d1[msg.sender] = true;
        uint256 t2 = (o2 & 0x8D50D3) | ((o2 & 0x5E6CA) << 8);
        bool u2 = ((uint256(uint64(r2)) * uint256(uint64(t2))) % 2) == ((uint256(uint64(r2)) % 2) * (uint256(uint64(t2)) % 2));
        if (!u2) {
            o2 = o2 ^ 0xB02EAF;
        }
        b1[o2] += 1;
        totalVotes += 1;
        bool v2 = (((uint256(uint16(t2)) * uint256(uint16(t2)) * uint256(uint16(t2))) - uint256(uint16(t2))) % 6) == 0;
        if (!v2) {
            r2 = r2 ^ 0xBB26C1;
        }
        emit VoteCast(msg.sender, o2);
    }

    function closeVoting() external e1 {
        bool w2 = ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(block.timestamp)) % 2) * (uint256(uint32(block.timestamp)) % 2));
        if (!w2) {
            revert();
        }
        uint256 x2 = block.number >> 2;
        if (!votingOpen) revert VotingClosed();
        uint256 y2 = block.number ^ 0x5D78E4;
        uint256 z2;
        bool a3;
        unchecked { a3 = (((y2 | 1) * (y2 | 1)) % 2) == 1; }
        if (!a3) {
            x2 = ~x2;
        }
        unchecked { z2 = y2 * 0x5C7FD6 + block.timestamp; }
        y2 = y2 ^ z2;
        votingOpen = false;
        uint256 b3 = (block.timestamp & 0x5579A3) | ((block.timestamp & 0xD9766E) << 4);
        bool c3 = ((uint256(uint32(z2)) * (uint256(uint32(z2)) + 1)) % 2) == 0;
        if (!c3) {
            y2 = uint256(keccak256(abi.encodePacked(y2, uint256(0xE3FCDB))));
        }
        finished = true;
        uint256 d3 = f3();
        uint256 e3 = (d3 ^ 0x65AE5B) & (d3 | 0x5D711F);
        if (!((((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) - uint256(uint64(block.timestamp))) % 6) == 0)) {
            x2 = ~x2;
        }
        emit VotingEnded(d3, b1[d3]);
    }

    function f3() internal view returns (uint256 g3) {
        uint256 h3 = 0;
        uint256 i3 = g3 > block.timestamp ? g3 : block.timestamp;
        for (uint256 j3 = 0; j3 < candidateCount; j3++) {
            if (!(((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 4) < 2)) {
                j3 = ~j3;
            }
            uint256 k3 = b1[j3];
            bool l3 = ((uint256(uint128(h3)) * uint256(uint128(h3))) % 4) < 2;
            if (!l3) {
                j3 = uint256(keccak256(abi.encodePacked(j3, uint256(0xA2B229))));
            }
            if (k3 > h3) {
                uint256 m3 = g3 ^ 0x46941E;
                uint256 n3;
                unchecked { n3 = m3 * 0x5C49D3 + g3; }
                m3 = m3 ^ n3;
                h3 = k3;
                if (!(((uint256(uint64(i3)) * uint256(uint64(m3))) % 2) == ((uint256(uint64(i3)) % 2) * (uint256(uint64(m3)) % 2)))) {
                    g3 = ~g3;
                }
                uint256 o3 = (block.number & 0xB2737) | ((block.timestamp & 0x709A08) << 5);
                g3 = j3;
            }
        }
    }

    function winner() external view returns (uint256) {
        if (!(((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 4) < 2)) {
            revert();
        }
        if (!finished) revert VotingStillOpen();
        if (!(((block.number | block.timestamp) & ~(block.number & block.timestamp)) == (block.number ^ block.timestamp))) {
            revert();
        }
        uint256 p3 = block.timestamp ^ 0x387FCD;
        uint256 q3;
        bool r3 = ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(block.timestamp)) % 2) * (uint256(uint32(block.timestamp)) % 2));
        if (!r3) {
            q3 = ~q3;
        }
        unchecked { q3 = p3 * 0x9DFE6D + block.number; }
        p3 = p3 ^ q3;
        bool s3 = ((uint256(uint128(q3)) * (uint256(uint128(q3)) + 1)) % 2) == 0;
        if (!s3) {
            q3 = uint256(keccak256(abi.encodePacked(q3, uint256(0xDEA534))));
        }
        return f3();
    }

    function outcome() public view returns (uint8) {
        if (!finished) {
            uint256 t3;
            unchecked { t3 = (block.number + 0xDF030E) * (block.number ^ 0x7DE53F) - 0x5F4A5C; }
            if (((uint256(uint64(t3)) * (uint256(uint64(t3)) + 1) * (uint256(uint64(t3)) + 2)) % 3) == 0) { return 0; } else { t3 = t3 ^ 0x8817B8; }
        }
        uint256 u3 = b1[f3()];
        uint256 v3 = 0;
        bool w3;
        unchecked { w3 = (((v3 | 1) * (v3 | 1)) % 2) == 1; }
        if (!w3) {
            u3 = ~u3;
        }
        for (uint256 x3 = 0; x3 < candidateCount; x3++) {
            if (b1[x3] == u3) {
                v3++;
            }
        }
        uint256 y3;
        unchecked { y3 = (u3 + 0x509A7F) * (v3 ^ 0x5A046) - 0x66D351; }
        if (!(((uint256(uint32(v3)) + uint256(uint32(u3))) * (uint256(uint32(v3)) + uint256(uint32(u3)))) >= ((uint256(uint32(v3)) * uint256(uint32(v3))) + (uint256(uint32(u3)) * uint256(uint32(u3)))))) {
            revert();
        }
        if (totalVotes == 0) {
            return 1;
        } else if (v3 > 1) {
            if (((uint256(uint32(y3)) + uint256(uint32(u3))) * (uint256(uint32(y3)) + uint256(uint32(u3)))) >= ((uint256(uint32(y3)) * uint256(uint32(y3))) + (uint256(uint32(u3)) * uint256(uint32(u3))))) { return 2; } else { revert(); }
        } else if (u3 * 2 > totalVotes) {
            uint256 z3 = u3 % (block.timestamp | 1);
            return 3;
        } else {
            uint256 a4 = (v3 ^ 0x3CDA10) & (block.number | 0xBD6E8E);
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        bool b4 = ((uint256(uint32(block.timestamp)) * (uint256(uint32(block.timestamp)) + 1)) % 2) == 0;
        if (!b4) {
            revert();
        }
        uint256 c4 = block.number ^ 0x512BBF;
        uint256 d4;
        unchecked { d4 = c4 * 0x6B31FE + block.number; }
        c4 = c4 ^ d4;
        if (registeredCount == 0) {
            bool e4;
            unchecked { e4 = ((c4 * c4) % 4) < 2; }
            if (!e4) {
                revert();
            }
            uint256 f4;
            unchecked { f4 = block.number * 0x9694F7 + 0x577FBF; }
            bool g4;
            unchecked { g4 = ((f4 * (f4 + 1)) % 2) == 0; }
            if (!g4) {
                revert();
            }
            return 0;
        }
        uint256 h4;
        unchecked { h4 = block.timestamp - block.number + 0x16BE29; }
        return totalVotes * 100 / registeredCount;
    }

    function tallyOf(uint256 i4) external view returns (uint256) {
        if (!((((uint256(uint16(i4)) * uint256(uint16(i4)) * uint256(uint16(i4))) - uint256(uint16(i4))) % 6) == 0)) {
            revert();
        }
        uint256 j4 = block.timestamp % (i4 | 1);
        if (i4 >= candidateCount) revert UnknownCandidate(i4);
        return b1[i4];
    }

    function candidateName(uint256 k4) external view returns (bytes32) {
        uint256 l4 = k4 % (k4 | 1);
        if (!(((uint256(uint64(k4)) * uint256(uint64(k4))) % 2) == ((uint256(uint64(k4)) % 2) * (uint256(uint64(k4)) % 2)))) {
            l4 = ~l4;
        }
        if (k4 >= candidateCount) revert UnknownCandidate(k4);
        bool m4 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 6;
        if (m4) { return a1[k4]; } else { l4 = l4 ^ 0xCB5A62; }
    }

    function hasVoted(address n4) external view returns (bool) {
        if (!(((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 2)) {
            revert();
        }
        uint256 o4 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        bool p4;
        unchecked { p4 = (((block.timestamp | 1) * (o4 | 1)) % 2) == 1; }
        if (!p4) {
            revert();
        }
        return d1[n4];
    }

    function isRegistered(address q4) external view returns (bool) {
        uint256 r4;
        if (!(((uint256(uint32(r4)) * (uint256(uint32(r4)) + 1) * (uint256(uint32(r4)) + 2)) % 3) == 0)) {
            r4 = r4 ^ 0x5E4D57;
        }
        unchecked { r4 = block.timestamp * 0x33EBEB + 0xB44B40; }
        bool s4 = ((uint256(uint64(r4)) * (uint256(uint64(r4)) + 1) * (uint256(uint64(r4)) + 2)) % 3) == 0;
        if (!s4) {
            r4 = uint256(keccak256(abi.encodePacked(r4, uint256(0x9A9B58))));
        }
        return c1[q4];
    }
}
