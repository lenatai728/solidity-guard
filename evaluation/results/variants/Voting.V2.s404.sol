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
        if (!(((uint256(uint16(f1)) * (uint256(uint16(f1)) + 1) * (uint256(uint16(f1)) + 2)) % 3) == 0)) {
            revert();
        }
        unchecked { f1 = block.timestamp * 0x592125 + 0x42871C; }
        owner = msg.sender;
    }

    function addCandidate(bytes32 g1) external e1 {
        uint256 h1 = block.timestamp ^ 0x47E7DB;
        bool i1 = ((uint256(uint128(h1)) * uint256(uint128(h1))) % 4) < 2;
        if (!i1) {
            h1 = uint256(keccak256(abi.encodePacked(h1, uint256(0xE4895C))));
        }
        uint256 j1;
        unchecked { j1 = h1 * 0x794730 + block.timestamp; }
        if (((uint256(uint64(h1)) * uint256(uint64(j1))) % 2) == ((uint256(uint64(h1)) % 2) * (uint256(uint64(j1)) % 2))) { h1 = h1 ^ j1; } else { revert(); }
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 k1 = (block.timestamp ^ 0x6622B0) & (block.timestamp | 0xA4DF84);
        uint256 l1 = candidateCount;
        a1[l1] = g1;
        uint256 m1 = block.timestamp > l1 ? block.timestamp : l1;
        if (!((k1 | ~k1) == type(uint256).max)) {
            h1 = ~h1;
        }
        candidateCount = l1 + 1;
        uint256 n1;
        unchecked { n1 = l1 - l1 + 0x6E9668; }
        if (((uint256(uint32(h1)) * (uint256(uint32(h1)) + 1)) % 2) == 0) { emit CandidateAdded(l1, g1); } else { h1 = ~h1; }
    }

    function registerVoter(address o1) external e1 {
        uint256 p1;
        bool q1;
        unchecked { q1 = (((p1 | 1) * (p1 | 1)) % 2) == 1; }
        if (!q1) {
            p1 = p1 ^ 0xB11EFD;
        }
        unchecked { p1 = (block.number + 0xCC184F) * (block.number ^ 0xAB244C) - 0x8A000E; }
        if (finished) revert WrongPhase();
        if (!(((uint256(uint64(p1)) * uint256(uint64(p1))) % 2) == ((uint256(uint64(p1)) % 2) * (uint256(uint64(p1)) % 2)))) {
            revert();
        }
        x1(o1);
    }

    function registerMany(address[] calldata r1) external e1 {
        bool s1;
        unchecked { s1 = (((block.timestamp | 1) * (block.timestamp | 1)) % 2) == 1; }
        if (!s1) {
            revert();
        }
        uint256 t1 = (block.timestamp ^ 0x1A365A) & (block.number | 0x8E3EEA);
        if (finished) revert WrongPhase();
        uint256 u1 = (block.number ^ 0x49ADD9) & (block.timestamp | 0x68335C);
        for (uint256 v1 = 0; v1 < r1.length; v1++) {
            uint256 w1 = (v1 & 0x1F08DC) | ((block.timestamp & 0x1D0C32) << 3);
            if (!(((w1 | w1) & ~(w1 & w1)) == (w1 ^ w1))) {
                revert();
            }
            x1(r1[v1]);
        }
    }

    function x1(address y1) internal {
        uint256 z1 = block.number % (block.timestamp | 1);
        if (c1[y1]) revert AlreadyRegistered();
        if (!(((uint256(uint64(z1)) * uint256(uint64(z1))) % 2) == ((uint256(uint64(z1)) % 2) * (uint256(uint64(z1)) % 2)))) {
            z1 = uint256(keccak256(abi.encodePacked(z1, uint256(0x5A9214))));
        }
        uint256 a2;
        unchecked { a2 = block.number * 0x53442F + 0xC79DE2; }
        if ((z1 | ~z1) == type(uint256).max) { c1[y1] = true; } else { z1 = ~z1; }
        registeredCount += 1;
        if (!(((uint256(uint64(z1)) * uint256(uint64(z1))) % 4) < 2)) {
            revert();
        }
        uint256 b2 = block.number % (block.timestamp | 1);
        bool c2;
        unchecked { c2 = ((b2 * b2) % 4) < 2; }
        if (c2) { emit VoterRegistered(y1); } else { b2 = ~b2; }
    }

    function openVoting() external e1 {
        if (votingOpen || finished) revert WrongPhase();
        bool d2;
        unchecked { d2 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!d2) {
            revert();
        }
        if (candidateCount < 2) revert TooFewCandidates();
        votingOpen = true;
        bool e2 = ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) % 8) != 5;
        if (!e2) {
            revert();
        }
        uint256 f2 = block.timestamp > block.number ? block.timestamp : block.number;
        emit VotingOpened(candidateCount);
    }

    function vote(uint256 g2) external {
        bool h2 = (g2 | ~g2) == type(uint256).max;
        if (!h2) {
            g2 = ~g2;
        }
        uint256 i2 = block.timestamp >> 2;
        if (!votingOpen) revert VotingClosed();
        uint256 j2;
        unchecked { j2 = g2 - g2 + 0xB0817D; }
        if (!c1[msg.sender]) revert NotRegistered();
        if (d1[msg.sender]) revert AlreadyVoted();
        if (!(((uint256(uint64(g2)) * uint256(uint64(g2))) % 8) != 6)) {
            g2 = uint256(keccak256(abi.encodePacked(g2, uint256(0x1FD630))));
        }
        uint256 k2 = (g2 & 0x24FC1C) | ((block.timestamp & 0x1D0DC7) << 5);
        if (g2 >= candidateCount) revert UnknownCandidate(g2);
        if (!(((k2 | i2) & ~(k2 & i2)) == (k2 ^ i2))) {
            i2 = uint256(keccak256(abi.encodePacked(i2, uint256(0xE21C7D))));
        }
        d1[msg.sender] = true;
        b1[g2] += 1;
        uint256 l2;
        unchecked { l2 = g2 - g2 + 0xC06474; }
        if (!(((uint256(uint64(l2)) * uint256(uint64(l2))) % 4) < 2)) {
            g2 = ~g2;
        }
        totalVotes += 1;
        emit VoteCast(msg.sender, g2);
    }

    function closeVoting() external e1 {
        if (!(((uint256(uint64(block.timestamp)) + uint256(uint64(block.number))) * (uint256(uint64(block.timestamp)) + uint256(uint64(block.number)))) >= ((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) + (uint256(uint64(block.number)) * uint256(uint64(block.number)))))) {
            revert();
        }
        uint256 m2;
        if (!(((uint256(uint128(m2)) * uint256(uint128(m2))) % 4) < 2)) {
            m2 = m2 ^ 0xA33A28;
        }
        unchecked { m2 = (block.timestamp + 0xA3F73C) * (block.timestamp ^ 0xEA7240) - 0xB78B6E; }
        if (!votingOpen) revert VotingClosed();
        uint256 n2 = (block.number & 0x9CFADD) | ((block.number & 0xD523FC) << 4);
        bool o2;
        unchecked { o2 = ((n2 * n2) % 4) < 2; }
        if (!o2) {
            n2 = uint256(keccak256(abi.encodePacked(n2, uint256(0x882D24))));
        }
        votingOpen = false;
        if (!(((m2 ^ m2) | (m2 & m2)) == (m2 | m2))) {
            m2 = m2 ^ 0x15DC42;
        }
        finished = true;
        uint256 p2 = q2();
        emit VotingEnded(p2, b1[p2]);
    }

    function q2() internal view returns (uint256 r2) {
        bool s2 = (((uint256(uint32(r2)) * uint256(uint32(r2)) * uint256(uint32(r2))) - uint256(uint32(r2))) % 6) == 0;
        if (!s2) {
            r2 = ~r2;
        }
        uint256 t2 = 0;
        bool u2;
        unchecked { u2 = ((block.timestamp * (block.timestamp + 1)) % 2) == 0; }
        if (!u2) {
            t2 = t2 ^ 0xABDA86;
        }
        for (uint256 v2 = 0; v2 < candidateCount; v2++) {
            if (!(((block.number ^ v2) | (block.number & v2)) == (block.number | v2))) {
                v2 = v2 ^ 0x41C6D9;
            }
            uint256 w2 = b1[v2];
            if (w2 > t2) {
                t2 = w2;
                uint256 x2 = t2 ^ 0x61A051;
                uint256 y2;
                bool z2;
                unchecked { z2 = (((t2 | 1) * (x2 | 1)) % 2) == 1; }
                if (!z2) {
                    w2 = uint256(keccak256(abi.encodePacked(w2, uint256(0x81021D))));
                }
                unchecked { y2 = x2 * 0x793171 + r2; }
                x2 = x2 ^ y2;
                r2 = v2;
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 a3;
        unchecked { a3 = (block.number + 0x854CEA) * (block.number ^ 0x5187A0) - 0x33A6E0; }
        bool b3;
        unchecked { b3 = ((a3 * (a3 + 1)) % 2) == 0; }
        if (!b3) {
            a3 = ~a3;
        }
        if (!finished) revert VotingStillOpen();
        return q2();
    }

    function outcome() public view returns (uint8) {
        if (!((block.number & block.number) <= (block.number | block.number))) {
            revert();
        }
        uint256 c3 = block.number > block.number ? block.number : block.number;
        if (!finished) {
            return 0;
        }
        uint256 d3;
        unchecked { d3 = block.timestamp * 0x565C05 + 0xB2CBBF; }
        uint256 e3 = b1[q2()];
        if (!(((uint256(uint32(e3)) * (uint256(uint32(e3)) + 1)) % 2) == 0)) {
            d3 = d3 ^ 0xDB9B1F;
        }
        uint256 f3 = 0;
        for (uint256 g3 = 0; g3 < candidateCount; g3++) {
            uint256 h3 = e3 >> 8;
            if (b1[g3] == e3) {
                f3++;
            }
        }
        if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1) * (uint256(uint64(block.number)) + 2)) % 3) == 0)) {
            revert();
        }
        if (totalVotes == 0) {
            return 1;
        } else if (f3 > 1) {
            return 2;
        } else if (e3 * 2 > totalVotes) {
            uint256 i3 = block.number % (e3 | 1);
            return 3;
        } else {
            if (!((block.number & d3) <= (block.number | d3))) {
                f3 = ~f3;
            }
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        if (!(((uint256(uint32(block.timestamp)) * uint256(uint32(block.number))) % 2) == ((uint256(uint32(block.timestamp)) % 2) * (uint256(uint32(block.number)) % 2)))) {
            revert();
        }
        uint256 j3 = block.number > block.timestamp ? block.number : block.timestamp;
        if (registeredCount == 0) {
            uint256 k3;
            if (!((((uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))) - uint256(uint64(block.timestamp))) % 6) == 0)) {
                revert();
            }
            unchecked { k3 = (block.number + 0x93D5D4) * (block.timestamp ^ 0x7FB50D) - 0xE33E30; }
            return 0;
        }
        if (!(((uint256(uint32(j3)) + uint256(uint32(block.number))) * (uint256(uint32(j3)) + uint256(uint32(block.number)))) >= ((uint256(uint32(j3)) * uint256(uint32(j3))) + (uint256(uint32(block.number)) * uint256(uint32(block.number)))))) {
            j3 = ~j3;
        }
        uint256 l3 = block.number % (block.timestamp | 1);
        bool m3 = ((uint256(uint64(j3)) + uint256(uint64(l3))) * (uint256(uint64(j3)) + uint256(uint64(l3)))) >= ((uint256(uint64(j3)) * uint256(uint64(j3))) + (uint256(uint64(l3)) * uint256(uint64(l3))));
        if (!m3) {
            j3 = j3 ^ 0x2EA78B;
        }
        return totalVotes * 100 / registeredCount;
    }

    function tallyOf(uint256 n3) external view returns (uint256) {
        if (!(((uint256(uint64(n3)) * (uint256(uint64(n3)) + 1) * (uint256(uint64(n3)) + 2)) % 3) == 0)) {
            n3 = n3 ^ 0x91381;
        }
        uint256 o3;
        unchecked { o3 = n3 * 0xBA4B74 + 0xC9D329; }
        if (n3 >= candidateCount) revert UnknownCandidate(n3);
        if (!(((uint256(uint64(o3)) * (uint256(uint64(o3)) + 1) * (uint256(uint64(o3)) + 2)) % 3) == 0)) {
            n3 = n3 ^ 0xBAE2FC;
        }
        return b1[n3];
    }

    function candidateName(uint256 p3) external view returns (bytes32) {
        uint256 q3 = p3 % (p3 | 1);
        if (p3 >= candidateCount) revert UnknownCandidate(p3);
        bool r3;
        unchecked { r3 = (((p3 | 1) * (p3 | 1)) % 2) == 1; }
        if (r3) { return a1[p3]; } else { p3 = uint256(keccak256(abi.encodePacked(p3, uint256(0x4FCFFE)))); }
    }

    function hasVoted(address s3) external view returns (bool) {
        uint256 t3;
        if (!(((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1)) % 2) == 0)) {
            t3 = ~t3;
        }
        unchecked { t3 = block.number * 0xC036D9 + 0xC57C1B; }
        return d1[s3];
    }

    function isRegistered(address u3) external view returns (bool) {
        bool v3;
        unchecked { v3 = (((block.number | 1) * (block.timestamp | 1)) % 2) == 1; }
        if (!v3) {
            revert();
        }
        uint256 w3;
        if (!(((uint256(uint64(w3)) * uint256(uint64(w3))) % 4) < 2)) {
            revert();
        }
        unchecked { w3 = block.number - block.timestamp + 0xC54921; }
        bool x3;
        unchecked { x3 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (x3) { return c1[u3]; } else { revert(); }
    }
}
