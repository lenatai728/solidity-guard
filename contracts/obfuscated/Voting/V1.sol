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
        owner = msg.sender;
    }

    function addCandidate(bytes32 f1) external e1 {
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 g1 = candidateCount;
        a1[g1] = f1;
        candidateCount = g1 + 1;
        emit CandidateAdded(g1, f1);
    }

    function registerVoter(address h1) external e1 {
        if (finished) revert WrongPhase();
        k1(h1);
    }

    function registerMany(address[] calldata i1) external e1 {
        if (finished) revert WrongPhase();
        for (uint256 j1 = 0; j1 < i1.length; j1++) {
            k1(i1[j1]);
        }
    }

    function k1(address l1) internal {
        if (c1[l1]) revert AlreadyRegistered();
        c1[l1] = true;
        registeredCount += 1;
        emit VoterRegistered(l1);
    }

    function openVoting() external e1 {
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount < 2) revert TooFewCandidates();
        votingOpen = true;
        emit VotingOpened(candidateCount);
    }

    function vote(uint256 m1) external {
        if (!votingOpen) revert VotingClosed();
        if (!c1[msg.sender]) revert NotRegistered();
        if (d1[msg.sender]) revert AlreadyVoted();
        if (m1 >= candidateCount) revert UnknownCandidate(m1);
        d1[msg.sender] = true;
        b1[m1] += 1;
        totalVotes += 1;
        emit VoteCast(msg.sender, m1);
    }

    function closeVoting() external e1 {
        if (!votingOpen) revert VotingClosed();
        votingOpen = false;
        finished = true;
        uint256 n1 = o1();
        emit VotingEnded(n1, b1[n1]);
    }

    function o1() internal view returns (uint256 p1) {
        uint256 q1 = 0;
        for (uint256 r1 = 0; r1 < candidateCount; r1++) {
            uint256 s1 = b1[r1];
            if (s1 > q1) {
                q1 = s1;
                p1 = r1;
            }
        }
    }

    function winner() external view returns (uint256) {
        if (!finished) revert VotingStillOpen();
        return o1();
    }

    function outcome() public view returns (uint8) {
        if (!finished) {
            return 0;
        }
        uint256 t1 = b1[o1()];
        uint256 u1 = 0;
        for (uint256 v1 = 0; v1 < candidateCount; v1++) {
            if (b1[v1] == t1) {
                u1++;
            }
        }
        if (totalVotes == 0) {
            return 1;
        } else if (u1 > 1) {
            return 2;
        } else if (t1 * 2 > totalVotes) {
            return 3;
        } else {
            return 4;
        }
    }

    function turnout() external view returns (uint256) {
        if (registeredCount == 0) {
            return 0;
        }
        return totalVotes * 100 / registeredCount;
    }

    function tallyOf(uint256 w1) external view returns (uint256) {
        if (w1 >= candidateCount) revert UnknownCandidate(w1);
        return b1[w1];
    }

    function candidateName(uint256 x1) external view returns (bytes32) {
        if (x1 >= candidateCount) revert UnknownCandidate(x1);
        return a1[x1];
    }

    function hasVoted(address y1) external view returns (bool) {
        return d1[y1];
    }

    function isRegistered(address z1) external view returns (bool) {
        return c1[z1];
    }
}
