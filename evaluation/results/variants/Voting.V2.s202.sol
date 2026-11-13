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
        uint256 f1 = block.timestamp ^ 0x46328D;
        bool g1;
        unchecked { g1 = (((f1 | 1) * (f1 | 1)) % 2) == 1; }
        if (!g1) {
            f1 = ~f1;
        }
        uint256 h1;
        bool i1;
        unchecked { i1 = ((f1 * (f1 + 1)) % 2) == 0; }
        if (!i1) {
            revert();
        }
        unchecked { h1 = f1 * 0x1BA1FF + block.number; }
        bool j1;
        unchecked { j1 = (((f1 | 1) * (f1 | 1)) % 2) == 1; }
        if (!j1) {
            h1 = uint256(keccak256(abi.encodePacked(h1, uint256(0xF66A79))));
        }
        f1 = f1 ^ h1;
        owner = msg.sender;
    }

    function addCandidate(bytes32 k1) external e1 {
        uint256 l1;
        unchecked { l1 = (block.number + 0x7A5A4D) * (block.timestamp ^ 0x73BA87) - 0xB812AF; }
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 m1 = candidateCount;
        bool n1;
        unchecked { n1 = (((m1 | 1) * (m1 | 1)) % 2) == 1; }
        if (n1) { a1[m1] = k1; } else { m1 = ~m1; }
        bool o1;
        unchecked { o1 = ((block.timestamp * (block.timestamp + 1)) % 2) == 0; }
        if (!o1) {
            m1 = m1 ^ 0xA828B8;
        }
        uint256 p1;
        unchecked { p1 = block.timestamp - m1 + 0xF8B99F; }
        candidateCount = m1 + 1;
        if ((l1 & p1) <= (l1 | p1)) { emit CandidateAdded(m1, k1); } else { revert(); }
    }

    function registerVoter(address q1) external e1 {
        uint256 r1;
        if (!(((uint256(uint32(r1)) * (uint256(uint32(r1)) + 1)) % 2) == 0)) {
            r1 = uint256(keccak256(abi.encodePacked(r1, uint256(0x5D935))));
        }
        unchecked { r1 = block.number - block.timestamp + 0x3E45E6; }
        if (finished) revert WrongPhase();
        uint256 s1 = block.number ^ 0xF16865;
        uint256 t1;
        if (!(((uint256(uint64(t1)) * uint256(uint64(s1))) % 2) == ((uint256(uint64(t1)) % 2) * (uint256(uint64(s1)) % 2)))) {
            t1 = t1 ^ 0x70C258;
        }
        unchecked { t1 = s1 * 0x98602E + block.timestamp; }
        s1 = s1 ^ t1;
        x1(q1);
    }

    function registerMany(address[] calldata u1) external e1 {
        if (!(((block.number ^ block.timestamp) | (block.number & block.timestamp)) == (block.number | block.timestamp))) {
            revert();
        }
        uint256 v1 = (block.timestamp & 0xCFC929) | ((block.timestamp & 0x70CB56) << 7);
        if (!(((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1)) % 2) == 0)) {
            v1 = ~v1;
        }
        if (finished) revert WrongPhase();
        for (uint256 w1 = 0; w1 < u1.length; w1++) {
            x1(u1[w1]);
        }
    }

    function x1(address y1) internal {
        uint256 z1;
        unchecked { z1 = block.timestamp - block.timestamp + 0x80F6E7; }
        if (!(((uint256(uint32(z1)) * (uint256(uint32(z1)) + 1) * (uint256(uint32(z1)) + 2)) % 3) == 0)) {
            z1 = ~z1;
        }
        if (c1[y1]) revert AlreadyRegistered();
        c1[y1] = true;
        if (((uint256(uint32(z1)) * (uint256(uint32(z1)) + 1) * (uint256(uint32(z1)) + 2)) % 3) == 0) { registeredCount += 1; } else { revert(); }
        if (((z1 ^ z1) | (z1 & z1)) == (z1 | z1)) { emit VoterRegistered(y1); } else { z1 = uint256(keccak256(abi.encodePacked(z1, uint256(0xA3930C)))); }
    }

    function openVoting() external e1 {
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount < 2) revert TooFewCandidates();
        uint256 a2 = block.number > block.timestamp ? block.number : block.timestamp;
        bool b2 = ((uint256(uint32(a2)) * uint256(uint32(a2))) % 4) < 2;
        if (b2) { votingOpen = true; } else { revert(); }
        if (((uint256(uint32(a2)) + uint256(uint32(a2))) * (uint256(uint32(a2)) + uint256(uint32(a2)))) >= ((uint256(uint32(a2)) * uint256(uint32(a2))) + (uint256(uint32(a2)) * uint256(uint32(a2))))) { emit VotingOpened(candidateCount); } else { a2 = uint256(keccak256(abi.encodePacked(a2, uint256(0x7A494E)))); }
    }

    function vote(uint256 c2) external {
        if (!votingOpen) revert VotingClosed();
        if (!c1[msg.sender]) revert NotRegistered();
        uint256 d2;
        unchecked { d2 = (block.number + 0x912CC0) * (c2 ^ 0x4DBF8C) - 0x784B61; }
        if (d1[msg.sender]) revert AlreadyVoted();
        uint256 e2 = c2 ^ 0x30A6EE;
        uint256 f2;
        bool g2;
        unchecked { g2 = (((c2 | 1) * (d2 | 1)) % 2) == 1; }
        if (!g2) {
            d2 = d2 ^ 0x85C183;
        }
        unchecked { f2 = e2 * 0x48FA4F + block.timestamp; }
        bool h2 = ((uint256(uint128(c2)) * uint256(uint128(c2))) % 4) < 2;
        if (!h2) {
            f2 = uint256(keccak256(abi.encodePacked(f2, uint256(0x5AC38B))));
        }
        e2 = e2 ^ f2;
        if (c2 >= candidateCount) revert UnknownCandidate(c2);
        uint256 i2 = c2 >> 5;
        if (((c2 | c2) & ~(c2 & c2)) == (c2 ^ c2)) { d1[msg.sender] = true; } else { revert(); }
        uint256 j2 = (c2 ^ 0x160099) & (c2 | 0x8E0B97);
        bool k2 = ((uint256(uint128(block.timestamp)) * uint256(uint128(block.timestamp))) % 4) < 2;
        if (!k2) {
            f2 = f2 ^ 0x89E4FD;
        }
        b1[c2] += 1;
        totalVotes += 1;
        emit VoteCast(msg.sender, c2);
    }

    function closeVoting() external e1 {
        if (!votingOpen) revert VotingClosed();
        votingOpen = false;
        finished = true;
        uint256 l2;
        unchecked { l2 = (block.number + 0xFE2D17) * (block.number ^ 0xF3369D) - 0xF8444B; }
        if (!(((uint256(uint32(l2)) * (uint256(uint32(l2)) + 1)) % 2) == 0)) {
            l2 = ~l2;
        }
        uint256 m2 = n2();
        emit VotingEnded(m2, b1[m2]);
    }

    function n2() internal view returns (uint256 o2) {
        uint256 p2 = 0;
        if (!(((p2 ^ o2) | (p2 & o2)) == (p2 | o2))) {
            p2 = uint256(keccak256(abi.encodePacked(p2, uint256(0xCFE590))));
        }
        uint256 q2 = p2 >> 6;
        bool r2 = ((uint256(uint128(block.timestamp)) * (uint256(uint128(block.timestamp)) + 1)) % 2) == 0;
        if (!r2) {
            o2 = o2 ^ 0xEDA099;
        }
        for (uint256 s2 = 0; s2 < candidateCount; s2++) {
            uint256 t2 = b1[s2];
            if (!(((uint256(uint64(p2)) * (uint256(uint64(p2)) + 1) * (uint256(uint64(p2)) + 2)) % 3) == 0)) {
                t2 = t2 ^ 0x5D7878;
            }
            uint256 u2;
            unchecked { u2 = block.timestamp - o2 + 0x57DB9C; }
            if (!((block.number & u2) <= (block.number | u2))) {
                t2 = uint256(keccak256(abi.encodePacked(t2, uint256(0xAF5EE7))));
            }
            if (t2 > p2) {
                uint256 v2 = t2 >> 2;
                p2 = t2;
                uint256 w2 = s2 > t2 ? s2 : t2;
                o2 = s2;
            }
        }
    }

    function winner() external view returns (uint256) {
        uint256 x2;
        bool y2;
        unchecked { y2 = (((x2 | 1) * (x2 | 1)) % 2) == 1; }
        if (!y2) {
            x2 = x2 ^ 0x4A8440;
        }
        unchecked { x2 = (block.number + 0x8136FE) * (block.timestamp ^ 0x3F072E) - 0x4F7416; }
        bool z2 = (x2 & x2) <= (x2 | x2);
        if (!z2) {
            x2 = x2 ^ 0x81B525;
        }
        if (!finished) revert VotingStillOpen();
        if ((x2 & x2) <= (x2 | x2)) { return n2(); } else { x2 = ~x2; }
    }

    function outcome() public view returns (uint8) {
        if (!finished) {
            return 0;
        }
        uint256 a3 = b1[n2()];
        if (!(((a3 ^ a3) | (a3 & a3)) == (a3 | a3))) {
            a3 = a3 ^ 0xB8DBE4;
        }
        uint256 b3 = 0;
        for (uint256 c3 = 0; c3 < candidateCount; c3++) {
            uint256 d3;
            unchecked { d3 = c3 - a3 + 0xB52FBE; }
            bool e3 = ((uint256(uint64(c3)) * uint256(uint64(c3))) % 8) != 6;
            if (!e3) {
                b3 = b3 ^ 0x1EE66A;
            }
            if (b1[c3] == a3) {
                bool f3 = ((c3 ^ b3) | (c3 & b3)) == (c3 | b3);
                if (!f3) {
                    revert();
                }
                uint256 g3 = b3 ^ 0xC4F604;
                uint256 h3;
                unchecked { h3 = g3 * 0x240470 + block.timestamp; }
                bool i3;
                unchecked { i3 = ((block.number * (block.number + 1)) % 2) == 0; }
                if (!i3) {
                    h3 = h3 ^ 0xC8E98;
                }
                g3 = g3 ^ h3;
                b3++;
            }
        }
        if (totalVotes == 0) {
            return 1;
        } else if (b3 > 1) {
            return 2;
        } else if (a3 * 2 > totalVotes) {
            uint256 j3;
            unchecked { j3 = block.timestamp * 0x341CE4 + 0x3BCDF9; }
            return 3;
        } else {
            uint256 k3 = a3 >> 7;
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        if (registeredCount == 0) {
            uint256 l3;
            unchecked { l3 = (block.timestamp + 0x7A32F0) * (block.number ^ 0xBC394A) - 0xA41699; }
            return 0;
        }
        if ((((uint256(uint16(block.timestamp)) * uint256(uint16(block.timestamp)) * uint256(uint16(block.timestamp))) - uint256(uint16(block.timestamp))) % 6) == 0) { return totalVotes * 100 / registeredCount; } else { revert(); }
    }

    function tallyOf(uint256 m3) external view returns (uint256) {
        uint256 n3;
        if (!(((uint256(uint64(n3)) * uint256(uint64(n3))) % 2) == ((uint256(uint64(n3)) % 2) * (uint256(uint64(n3)) % 2)))) {
            m3 = m3 ^ 0xC7C6DB;
        }
        unchecked { n3 = m3 * 0xD9B1C4 + 0x2F1793; }
        if (!(((uint256(uint32(n3)) * uint256(uint32(n3))) % 4) < 2)) {
            revert();
        }
        if (m3 >= candidateCount) revert UnknownCandidate(m3);
        return b1[m3];
    }

    function candidateName(uint256 o3) external view returns (bytes32) {
        uint256 p3;
        if (!(((p3 | o3) & ~(p3 & o3)) == (p3 ^ o3))) {
            o3 = uint256(keccak256(abi.encodePacked(o3, uint256(0x3EA297))));
        }
        unchecked { p3 = o3 * 0x329FF2 + 0x2EC8ED; }
        if (o3 >= candidateCount) revert UnknownCandidate(o3);
        return a1[o3];
    }

    function hasVoted(address q3) external view returns (bool) {
        uint256 r3 = block.number >> 8;
        if (((uint256(uint64(r3)) * uint256(uint64(r3))) % 2) == ((uint256(uint64(r3)) % 2) * (uint256(uint64(r3)) % 2))) { return d1[q3]; } else { revert(); }
    }

    function isRegistered(address s3) external view returns (bool) {
        uint256 t3;
        if (!((t3 & t3) <= (t3 | t3))) {
            t3 = t3 ^ 0xB5FD63;
        }
        unchecked { t3 = block.timestamp * 0xB3C107 + 0xB3978D; }
        return c1[s3];
    }
}
