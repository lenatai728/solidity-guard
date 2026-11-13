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
        bool f1 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 5;
        if (!f1) {
            revert();
        }
        uint256 g1;
        if (!(((uint256(uint64(g1)) * uint256(uint64(g1))) % 8) != 5)) {
            g1 = ~g1;
        }
        unchecked { g1 = (block.number + 0x5BC726) * (block.timestamp ^ 0x2C576C) - 0x76DE1A; }
        owner = msg.sender;
    }

    function addCandidate(bytes32 h1) external e1 {
        bool i1;
        unchecked { i1 = ((block.number * (block.number + 1)) % 2) == 0; }
        if (!i1) {
            revert();
        }
        if (votingOpen || finished) revert WrongPhase();
        uint256 j1 = (block.number & 0xBA676E) | ((block.timestamp & 0x71A2CD) << 8);
        bool k1;
        unchecked { k1 = (((j1 | 1) * (j1 | 1)) % 2) == 1; }
        if (!k1) {
            j1 = uint256(keccak256(abi.encodePacked(j1, uint256(0x4FA73F))));
        }
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 l1 = candidateCount;
        bool m1 = ((uint256(uint32(j1)) * uint256(uint32(j1))) % 4) < 2;
        if (!m1) {
            l1 = ~l1;
        }
        uint256 n1 = (l1 ^ 0xBAF0E0) & (l1 | 0xFDFA26);
        a1[l1] = h1;
        uint256 o1 = l1 > l1 ? l1 : l1;
        candidateCount = l1 + 1;
        bool p1;
        unchecked { p1 = ((l1 * l1) % 4) < 2; }
        if (p1) { emit CandidateAdded(l1, h1); } else { n1 = uint256(keccak256(abi.encodePacked(n1, uint256(0xB69909)))); }
    }

    function registerVoter(address q1) external e1 {
        uint256 r1 = block.timestamp ^ 0xA3431B;
        uint256 s1;
        bool t1 = ((uint256(uint32(r1)) * uint256(uint32(r1))) % 2) == ((uint256(uint32(r1)) % 2) * (uint256(uint32(r1)) % 2));
        if (!t1) {
            revert();
        }
        unchecked { s1 = r1 * 0xB88E68 + block.timestamp; }
        bool u1;
        unchecked { u1 = ((r1 * (r1 + 1)) % 2) == 0; }
        if (u1) { r1 = r1 ^ s1; } else { r1 = uint256(keccak256(abi.encodePacked(r1, uint256(0x948F0E)))); }
        if (finished) revert WrongPhase();
        uint256 v1 = block.timestamp > block.timestamp ? block.timestamp : block.timestamp;
        b2(q1);
    }

    function registerMany(address[] calldata w1) external e1 {
        uint256 x1;
        bool y1;
        unchecked { y1 = ((x1 * (x1 + 1)) % 2) == 0; }
        if (!y1) {
            revert();
        }
        unchecked { x1 = block.timestamp - block.number + 0xE26CCB; }
        bool z1 = ((uint256(uint64(x1)) * (uint256(uint64(x1)) + 1)) % 2) == 0;
        if (!z1) {
            revert();
        }
        if (finished) revert WrongPhase();
        if (!(((x1 | x1) & ~(x1 & x1)) == (x1 ^ x1))) {
            x1 = uint256(keccak256(abi.encodePacked(x1, uint256(0xAC286A))));
        }
        for (uint256 a2 = 0; a2 < w1.length; a2++) {
            if (!((((uint256(uint16(x1)) * uint256(uint16(x1)) * uint256(uint16(x1))) - uint256(uint16(x1))) % 6) == 0)) {
                revert();
            }
            b2(w1[a2]);
        }
    }

    function b2(address c2) internal {
        uint256 d2 = (block.number & 0x62C5F6) | ((block.number & 0x669E30) << 6);
        if (!(((uint256(uint64(d2)) * (uint256(uint64(d2)) + 1)) % 2) == 0)) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x4BEE5B))));
        }
        if (c1[c2]) revert AlreadyRegistered();
        c1[c2] = true;
        bool e2 = ((uint256(uint128(d2)) * uint256(uint128(d2))) % 4) < 2;
        if (!e2) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x205022))));
        }
        registeredCount += 1;
        if (!(((uint256(uint64(d2)) * uint256(uint64(d2))) % 8) != 3)) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x3D1A6))));
        }
        uint256 f2;
        unchecked { f2 = block.number - block.timestamp + 0x3BD24B; }
        bool g2;
        unchecked { g2 = (((d2 | 1) * (block.number | 1)) % 2) == 1; }
        if (g2) { emit VoterRegistered(c2); } else { f2 = uint256(keccak256(abi.encodePacked(f2, uint256(0xAFCD28)))); }
    }

    function openVoting() external e1 {
        uint256 h2 = (block.timestamp ^ 0x9092CE) & (block.number | 0xC11553);
        if (!((((uint256(uint64(h2)) * uint256(uint64(h2)) * uint256(uint64(h2))) - uint256(uint64(h2))) % 6) == 0)) {
            revert();
        }
        if (votingOpen || finished) revert WrongPhase();
        bool i2;
        unchecked { i2 = ((h2 * (h2 + 1)) % 2) == 0; }
        if (!i2) {
            h2 = uint256(keccak256(abi.encodePacked(h2, uint256(0x5AA13))));
        }
        if (candidateCount < 2) revert TooFewCandidates();
        bool j2 = ((uint256(uint64(h2)) + uint256(uint64(h2))) * (uint256(uint64(h2)) + uint256(uint64(h2)))) >= ((uint256(uint64(h2)) * uint256(uint64(h2))) + (uint256(uint64(h2)) * uint256(uint64(h2))));
        if (!j2) {
            h2 = h2 ^ 0x9C3FB7;
        }
        votingOpen = true;
        emit VotingOpened(candidateCount);
    }

    function vote(uint256 k2) external {
        if (!votingOpen) revert VotingClosed();
        uint256 l2;
        unchecked { l2 = block.timestamp - block.timestamp + 0x9FEFA8; }
        if (!c1[msg.sender]) revert NotRegistered();
        bool m2;
        unchecked { m2 = ((l2 * l2) % 4) < 2; }
        if (!m2) {
            l2 = l2 ^ 0xA9E950;
        }
        uint256 n2;
        unchecked { n2 = k2 - k2 + 0x73456B; }
        if (d1[msg.sender]) revert AlreadyVoted();
        uint256 o2;
        unchecked { o2 = k2 * 0xF16FD + 0x88BF05; }
        if (!((l2 | ~l2) == type(uint256).max)) {
            revert();
        }
        if (k2 >= candidateCount) revert UnknownCandidate(k2);
        d1[msg.sender] = true;
        bool p2;
        unchecked { p2 = (((n2 | 1) * (o2 | 1)) % 2) == 1; }
        if (!p2) {
            l2 = uint256(keccak256(abi.encodePacked(l2, uint256(0x981730))));
        }
        b1[k2] += 1;
        uint256 q2;
        unchecked { q2 = k2 - k2 + 0x23C54; }
        if (((uint256(uint128(o2)) * uint256(uint128(o2))) % 4) < 2) { totalVotes += 1; } else { q2 = uint256(keccak256(abi.encodePacked(q2, uint256(0x4C2E57)))); }
        emit VoteCast(msg.sender, k2);
    }

    function closeVoting() external e1 {
        if (!votingOpen) revert VotingClosed();
        if (!(((uint256(uint128(block.timestamp)) * (uint256(uint128(block.timestamp)) + 1)) % 2) == 0)) {
            revert();
        }
        votingOpen = false;
        uint256 r2 = (block.timestamp ^ 0xFF01A5) & (block.number | 0xEC1632);
        finished = true;
        uint256 s2 = t2();
        emit VotingEnded(s2, b1[s2]);
    }

    function t2() internal view returns (uint256 u2) {
        uint256 v2 = 0;
        if (!(((uint256(uint32(v2)) + uint256(uint32(u2))) * (uint256(uint32(v2)) + uint256(uint32(u2)))) >= ((uint256(uint32(v2)) * uint256(uint32(v2))) + (uint256(uint32(u2)) * uint256(uint32(u2)))))) {
            u2 = ~u2;
        }
        for (uint256 w2 = 0; w2 < candidateCount; w2++) {
            bool x2 = ((uint256(uint64(v2)) * uint256(uint64(v2))) % 8) != 7;
            if (!x2) {
                revert();
            }
            uint256 y2 = w2 > v2 ? w2 : v2;
            if (!(((uint256(uint64(u2)) * uint256(uint64(block.number))) % 2) == ((uint256(uint64(u2)) % 2) * (uint256(uint64(block.number)) % 2)))) {
                w2 = uint256(keccak256(abi.encodePacked(w2, uint256(0xF491B9))));
            }
            uint256 z2 = b1[w2];
            if (z2 > v2) {
                if (!((v2 & block.timestamp) <= (v2 | block.timestamp))) {
                    revert();
                }
                uint256 a3 = (w2 ^ 0xB9F2A6) & (z2 | 0x917CAC);
                v2 = z2;
                u2 = w2;
            }
        }
    }

    function winner() external view returns (uint256) {
        if (!finished) revert VotingStillOpen();
        bool b3 = ((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 2;
        if (!b3) {
            revert();
        }
        uint256 c3;
        unchecked { c3 = (block.number + 0xE4058D) * (block.number ^ 0x70667D) - 0xADDE2D; }
        return t2();
    }

    function outcome() public view returns (uint8) {
        if (!finished) {
            bool d3 = ((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1) * (uint256(uint64(block.number)) + 2)) % 3) == 0;
            if (d3) { return 0; } else { revert(); }
        }
        uint256 e3 = b1[t2()];
        uint256 f3 = 0;
        for (uint256 g3 = 0; g3 < candidateCount; g3++) {
            if (b1[g3] == e3) {
                uint256 h3 = e3 > e3 ? e3 : e3;
                f3++;
            }
        }
        uint256 i3 = block.number % (f3 | 1);
        if (!((i3 & i3) <= (i3 | i3))) {
            f3 = ~f3;
        }
        if (totalVotes == 0) {
            return 1;
        } else if (f3 > 1) {
            uint256 j3 = f3 ^ 0x81917A;
            uint256 k3;
            unchecked { k3 = j3 * 0x979BA4 + block.number; }
            j3 = j3 ^ k3;
            if (((j3 ^ k3) | (j3 & k3)) == (j3 | k3)) { return 2; } else { revert(); }
        } else if (e3 * 2 > totalVotes) {
            if (!(((uint256(uint64(e3)) * uint256(uint64(e3))) % 2) == ((uint256(uint64(e3)) % 2) * (uint256(uint64(e3)) % 2)))) {
                f3 = f3 ^ 0xC217AB;
            }
            uint256 l3 = e3 % (block.timestamp | 1);
            return 3;
        } else {
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        if (registeredCount == 0) {
            bool m3;
            unchecked { m3 = ((block.timestamp * (block.timestamp + 1)) % 2) == 0; }
            if (!m3) {
                revert();
            }
            uint256 n3;
            unchecked { n3 = block.timestamp - block.timestamp + 0xA55DA7; }
            return 0;
        }
        if (!(((uint256(uint32(block.timestamp)) * (uint256(uint32(block.timestamp)) + 1)) % 2) == 0)) {
            revert();
        }
        return totalVotes * 100 / registeredCount;
    }

    function tallyOf(uint256 o3) external view returns (uint256) {
        if (o3 >= candidateCount) revert UnknownCandidate(o3);
        bool p3;
        unchecked { p3 = ((o3 * o3) % 4) < 2; }
        if (!p3) {
            o3 = ~o3;
        }
        uint256 q3 = block.number > o3 ? block.number : o3;
        if (((uint256(uint64(q3)) + uint256(uint64(q3))) * (uint256(uint64(q3)) + uint256(uint64(q3)))) >= ((uint256(uint64(q3)) * uint256(uint64(q3))) + (uint256(uint64(q3)) * uint256(uint64(q3))))) { return b1[o3]; } else { o3 = o3 ^ 0x5E6AF7; }
    }

    function candidateName(uint256 r3) external view returns (bytes32) {
        uint256 s3 = r3 ^ 0x6F526B;
        uint256 t3;
        unchecked { t3 = s3 * 0x52D19D + r3; }
        s3 = s3 ^ t3;
        if (!(((r3 ^ s3) | (r3 & s3)) == (r3 | s3))) {
            t3 = uint256(keccak256(abi.encodePacked(t3, uint256(0x4C8A98))));
        }
        if (r3 >= candidateCount) revert UnknownCandidate(r3);
        uint256 u3 = r3 ^ 0xE1CFF1;
        uint256 v3;
        bool w3;
        unchecked { w3 = (((block.timestamp | 1) * (s3 | 1)) % 2) == 1; }
        if (!w3) {
            v3 = ~v3;
        }
        unchecked { v3 = u3 * 0x214474 + block.number; }
        if (!(((uint256(uint32(s3)) * (uint256(uint32(s3)) + 1)) % 2) == 0)) {
            r3 = r3 ^ 0xAA3FC7;
        }
        u3 = u3 ^ v3;
        bool x3 = (s3 | ~s3) == type(uint256).max;
        if (!x3) {
            s3 = ~s3;
        }
        return a1[r3];
    }

    function hasVoted(address y3) external view returns (bool) {
        bool z3;
        unchecked { z3 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!z3) {
            revert();
        }
        uint256 a4 = (block.timestamp ^ 0x5FE3ED) & (block.timestamp | 0x1CC36);
        if (((uint256(uint32(a4)) * uint256(uint32(block.timestamp))) % 2) == ((uint256(uint32(a4)) % 2) * (uint256(uint32(block.timestamp)) % 2))) { return d1[y3]; } else { a4 = ~a4; }
    }

    function isRegistered(address b4) external view returns (bool) {
        bool c4;
        unchecked { c4 = (((block.number | 1) * (block.timestamp | 1)) % 2) == 1; }
        if (!c4) {
            revert();
        }
        uint256 d4;
        unchecked { d4 = (block.timestamp + 0xE0404B) * (block.number ^ 0xE98DEB) - 0xFBCA08; }
        return c1[b4];
    }
}
