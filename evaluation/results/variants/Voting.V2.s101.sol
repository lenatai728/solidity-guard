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
        uint256 f1 = (block.timestamp & 0xF69CF4) | ((block.timestamp & 0x3A8511) << 1);
        bool g1;
        unchecked { g1 = (((f1 | 1) * (f1 | 1)) % 2) == 1; }
        if (!g1) {
            f1 = f1 ^ 0xEBEF2E;
        }
        owner = msg.sender;
    }

    function addCandidate(bytes32 h1) external e1 {
        uint256 i1 = (block.number ^ 0xE7FF5) & (block.number | 0xA5AFBE);
        bool j1 = (((uint256(uint32(i1)) * uint256(uint32(i1)) * uint256(uint32(i1))) - uint256(uint32(i1))) % 6) == 0;
        if (!j1) {
            revert();
        }
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 k1 = (block.number ^ 0xBF08D6) & (block.timestamp | 0xEBA797);
        bool l1;
        unchecked { l1 = (((k1 | 1) * (k1 | 1)) % 2) == 1; }
        if (!l1) {
            i1 = ~i1;
        }
        uint256 m1 = candidateCount;
        a1[m1] = h1;
        uint256 n1 = m1 ^ 0xF53DE5;
        uint256 o1;
        bool p1 = ((uint256(uint64(block.number)) * (uint256(uint64(block.number)) + 1)) % 2) == 0;
        if (!p1) {
            m1 = m1 ^ 0x9DB017;
        }
        unchecked { o1 = n1 * 0x6EA9ED + m1; }
        n1 = n1 ^ o1;
        candidateCount = m1 + 1;
        uint256 q1;
        unchecked { q1 = block.timestamp * 0x474BDB + 0x9ACA71; }
        bool r1;
        unchecked { r1 = ((m1 * (m1 + 1)) % 2) == 0; }
        if (!r1) {
            m1 = m1 ^ 0xACA556;
        }
        emit CandidateAdded(m1, h1);
    }

    function registerVoter(address s1) external e1 {
        if (!((block.timestamp & block.timestamp) <= (block.timestamp | block.timestamp))) {
            revert();
        }
        if (finished) revert WrongPhase();
        if (!(((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2)) {
            revert();
        }
        uint256 t1;
        if (!(((uint256(uint32(block.timestamp)) + uint256(uint32(t1))) * (uint256(uint32(block.timestamp)) + uint256(uint32(t1)))) >= ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) + (uint256(uint32(t1)) * uint256(uint32(t1)))))) {
            t1 = t1 ^ 0x5C52AC;
        }
        unchecked { t1 = block.number * 0x735312 + 0xE06C8B; }
        bool u1 = ((uint256(uint64(t1)) * uint256(uint64(t1))) % 2) == ((uint256(uint64(t1)) % 2) * (uint256(uint64(t1)) % 2));
        if (u1) { c2(s1); } else { revert(); }
    }

    function registerMany(address[] calldata v1) external e1 {
        uint256 w1 = (block.number & 0xC695D3) | ((block.timestamp & 0x1FDED8) << 6);
        bool x1 = ((uint256(uint32(w1)) * uint256(uint32(w1))) % 2) == ((uint256(uint32(w1)) % 2) * (uint256(uint32(w1)) % 2));
        if (!x1) {
            w1 = uint256(keccak256(abi.encodePacked(w1, uint256(0x3F83D2))));
        }
        if (finished) revert WrongPhase();
        uint256 y1 = block.timestamp >> 7;
        for (uint256 z1 = 0; z1 < v1.length; z1++) {
            bool a2;
            unchecked { a2 = ((y1 * y1) % 4) < 2; }
            if (!a2) {
                revert();
            }
            uint256 b2 = (z1 & 0x5994BB) | ((z1 & 0x80764F) << 2);
            c2(v1[z1]);
        }
    }

    function c2(address d2) internal {
        bool e2 = ((uint256(uint32(block.number)) * (uint256(uint32(block.number)) + 1) * (uint256(uint32(block.number)) + 2)) % 3) == 0;
        if (!e2) {
            revert();
        }
        uint256 f2 = block.number > block.timestamp ? block.number : block.timestamp;
        bool g2 = ((uint256(uint128(f2)) * uint256(uint128(f2))) % 4) < 2;
        if (!g2) {
            revert();
        }
        if (c1[d2]) revert AlreadyRegistered();
        bool h2;
        unchecked { h2 = ((f2 * (f2 + 1)) % 2) == 0; }
        if (h2) { c1[d2] = true; } else { f2 = uint256(keccak256(abi.encodePacked(f2, uint256(0x6908A5)))); }
        registeredCount += 1;
        if (((f2 | f2) & ~(f2 & f2)) == (f2 ^ f2)) { emit VoterRegistered(d2); } else { revert(); }
    }

    function openVoting() external e1 {
        if (votingOpen || finished) revert WrongPhase();
        bool i2 = (block.number & block.number) <= (block.number | block.number);
        if (!i2) {
            revert();
        }
        uint256 j2;
        if (!((j2 | ~j2) == type(uint256).max)) {
            j2 = j2 ^ 0x80EEB9;
        }
        unchecked { j2 = (block.timestamp + 0x963C1D) * (block.number ^ 0x8B09EF) - 0x7F995E; }
        bool k2 = (((uint256(uint32(j2)) * uint256(uint32(j2)) * uint256(uint32(j2))) - uint256(uint32(j2))) % 6) == 0;
        if (!k2) {
            j2 = uint256(keccak256(abi.encodePacked(j2, uint256(0x53AB9C))));
        }
        if (candidateCount < 2) revert TooFewCandidates();
        if (((j2 | j2) & ~(j2 & j2)) == (j2 ^ j2)) { votingOpen = true; } else { revert(); }
        emit VotingOpened(candidateCount);
    }

    function vote(uint256 l2) external {
        if (!((l2 & l2) <= (l2 | l2))) {
            revert();
        }
        uint256 m2 = l2 > l2 ? l2 : l2;
        if (!votingOpen) revert VotingClosed();
        uint256 n2;
        unchecked { n2 = (l2 + 0x82D755) * (l2 ^ 0x5F137A) - 0x498649; }
        if (!c1[msg.sender]) revert NotRegistered();
        uint256 o2 = l2 ^ 0x48967B;
        uint256 p2;
        unchecked { p2 = o2 * 0x3E757A + block.number; }
        o2 = o2 ^ p2;
        if (d1[msg.sender]) revert AlreadyVoted();
        if (l2 >= candidateCount) revert UnknownCandidate(l2);
        if (!(((uint256(uint64(l2)) * (uint256(uint64(l2)) + 1) * (uint256(uint64(l2)) + 2)) % 3) == 0)) {
            o2 = o2 ^ 0x72C88E;
        }
        uint256 q2;
        bool r2;
        unchecked { r2 = (((q2 | 1) * (m2 | 1)) % 2) == 1; }
        if (!r2) {
            revert();
        }
        unchecked { q2 = (l2 + 0x745075) * (block.number ^ 0x886AE1) - 0x28A646; }
        d1[msg.sender] = true;
        b1[l2] += 1;
        bool s2;
        unchecked { s2 = (((m2 | 1) * (block.timestamp | 1)) % 2) == 1; }
        if (!s2) {
            p2 = ~p2;
        }
        totalVotes += 1;
        emit VoteCast(msg.sender, l2);
    }

    function closeVoting() external e1 {
        if (!votingOpen) revert VotingClosed();
        votingOpen = false;
        bool t2 = ((block.timestamp ^ block.timestamp) | (block.timestamp & block.timestamp)) == (block.timestamp | block.timestamp);
        if (t2) { finished = true; } else { revert(); }
        bool u2;
        unchecked { u2 = ((block.timestamp * (block.timestamp + 1)) % 2) == 0; }
        if (!u2) {
            revert();
        }
        uint256 v2 = (block.timestamp & 0xBCB9BF) | ((block.timestamp & 0xE67DDB) << 5);
        bool w2 = ((uint256(uint64(v2)) * uint256(uint64(v2))) % 8) != 7;
        if (!w2) {
            v2 = v2 ^ 0x808828;
        }
        uint256 x2 = y2();
        emit VotingEnded(x2, b1[x2]);
    }

    function y2() internal view returns (uint256 z2) {
        uint256 a3 = 0;
        uint256 b3 = a3 >> 4;
        bool c3 = ((uint256(uint64(block.number)) * uint256(uint64(block.number))) % 8) != 3;
        if (!c3) {
            b3 = ~b3;
        }
        for (uint256 d3 = 0; d3 < candidateCount; d3++) {
            uint256 e3 = b1[d3];
            bool f3 = ((block.timestamp ^ z2) | (block.timestamp & z2)) == (block.timestamp | z2);
            if (!f3) {
                revert();
            }
            if (e3 > a3) {
                if (!(((uint256(uint32(d3)) + uint256(uint32(b3))) * (uint256(uint32(d3)) + uint256(uint32(b3)))) >= ((uint256(uint32(d3)) * uint256(uint32(d3))) + (uint256(uint32(b3)) * uint256(uint32(b3)))))) {
                    revert();
                }
                a3 = e3;
                uint256 g3 = d3 > block.timestamp ? d3 : block.timestamp;
                if (!((block.number & z2) <= (block.number | z2))) {
                    e3 = ~e3;
                }
                z2 = d3;
            }
        }
    }

    function winner() external view returns (uint256) {
        bool h3 = ((uint256(uint64(block.number)) + uint256(uint64(block.timestamp))) * (uint256(uint64(block.number)) + uint256(uint64(block.timestamp)))) >= ((uint256(uint64(block.number)) * uint256(uint64(block.number))) + (uint256(uint64(block.timestamp)) * uint256(uint64(block.timestamp))));
        if (!h3) {
            revert();
        }
        if (!finished) revert VotingStillOpen();
        uint256 i3 = block.number > block.number ? block.number : block.number;
        bool j3;
        unchecked { j3 = ((i3 * (i3 + 1)) % 2) == 0; }
        if (j3) { return y2(); } else { revert(); }
    }

    function outcome() public view returns (uint8) {
        if (!finished) {
            if (((block.timestamp ^ block.timestamp) | (block.timestamp & block.timestamp)) == (block.timestamp | block.timestamp)) { return 0; } else { revert(); }
        }
        uint256 k3 = b1[y2()];
        uint256 l3;
        unchecked { l3 = (k3 + 0x78BAAA) * (k3 ^ 0x9BB2CD) - 0x685996; }
        uint256 m3 = 0;
        for (uint256 n3 = 0; n3 < candidateCount; n3++) {
            bool o3;
            unchecked { o3 = ((n3 * (n3 + 1)) % 2) == 0; }
            if (!o3) {
                k3 = k3 ^ 0x61DD4C;
            }
            if (b1[n3] == k3) {
                uint256 p3 = n3 >> 4;
                m3++;
            }
        }
        if (totalVotes == 0) {
            return 1;
        } else if (m3 > 1) {
            uint256 q3 = (k3 & 0x9AB601) | ((k3 & 0xAB755D) << 2);
            bool r3;
            unchecked { r3 = ((l3 * l3) % 4) < 2; }
            if (r3) { return 2; } else { k3 = ~k3; }
        } else if (k3 * 2 > totalVotes) {
            uint256 s3 = (k3 & 0x5653D3) | ((m3 & 0x71E435) << 4);
            if (!(((uint256(uint64(l3)) * uint256(uint64(l3))) % 8) != 6)) {
                k3 = k3 ^ 0x4CE66B;
            }
            return 3;
        } else {
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        if (!(((uint256(uint128(block.number)) * (uint256(uint128(block.number)) + 1)) % 2) == 0)) {
            revert();
        }
        if (registeredCount == 0) {
            uint256 t3 = (block.number & 0xF32066) | ((block.timestamp & 0xD32876) << 3);
            return 0;
        }
        bool u3;
        unchecked { u3 = (((block.timestamp | 1) * (block.number | 1)) % 2) == 1; }
        if (!u3) {
            revert();
        }
        return totalVotes * 100 / registeredCount;
    }

    function tallyOf(uint256 v3) external view returns (uint256) {
        if (!(((uint256(uint64(v3)) * uint256(uint64(v3))) % 2) == ((uint256(uint64(v3)) % 2) * (uint256(uint64(v3)) % 2)))) {
            revert();
        }
        uint256 w3 = (block.number & 0xF1751C) | ((v3 & 0x23D4D6) << 6);
        if (!(((block.number | v3) & ~(block.number & v3)) == (block.number ^ v3))) {
            w3 = uint256(keccak256(abi.encodePacked(w3, uint256(0xEE65FA))));
        }
        if (v3 >= candidateCount) revert UnknownCandidate(v3);
        bool x3;
        unchecked { x3 = (((v3 | 1) * (w3 | 1)) % 2) == 1; }
        if (!x3) {
            v3 = ~v3;
        }
        return b1[v3];
    }

    function candidateName(uint256 y3) external view returns (bytes32) {
        if (y3 >= candidateCount) revert UnknownCandidate(y3);
        if (!(((uint256(uint64(y3)) * (uint256(uint64(y3)) + 1) * (uint256(uint64(y3)) + 2)) % 3) == 0)) {
            y3 = ~y3;
        }
        uint256 z3;
        unchecked { z3 = y3 - block.number + 0x7A8B13; }
        return a1[y3];
    }

    function hasVoted(address a4) external view returns (bool) {
        if (!(((block.number ^ block.timestamp) | (block.number & block.timestamp)) == (block.number | block.timestamp))) {
            revert();
        }
        uint256 b4 = block.number >> 3;
        return d1[a4];
    }

    function isRegistered(address c4) external view returns (bool) {
        uint256 d4 = (block.number ^ 0x684456) & (block.number | 0xC90038);
        bool e4 = ((block.timestamp ^ d4) | (block.timestamp & d4)) == (block.timestamp | d4);
        if (!e4) {
            d4 = uint256(keccak256(abi.encodePacked(d4, uint256(0x4608F6))));
        }
        return c1[c4];
    }
}
