// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Single-ballot voting. Lifecycle: setup (candidates, voters) -> open -> closed.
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

    mapping(uint256 => bytes32) private names;
    mapping(uint256 => uint256) private tallies;
    mapping(address => bool) private registered;
    mapping(address => bool) private voted;

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function addCandidate(bytes32 name) external onlyOwner {
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount >= MAX_CANDIDATES) revert TooManyCandidates();
        uint256 id = candidateCount;
        names[id] = name;
        candidateCount = id + 1;
        emit CandidateAdded(id, name);
    }

    function registerVoter(address voter) external onlyOwner {
        if (finished) revert WrongPhase();
        _register(voter);
    }

    function registerMany(address[] calldata list) external onlyOwner {
        if (finished) revert WrongPhase();
        for (uint256 i = 0; i < list.length; i++) {
            _register(list[i]);
        }
    }

    function _register(address voter) internal {
        if (registered[voter]) revert AlreadyRegistered();
        registered[voter] = true;
        registeredCount += 1;
        emit VoterRegistered(voter);
    }

    function openVoting() external onlyOwner {
        if (votingOpen || finished) revert WrongPhase();
        if (candidateCount < 2) revert TooFewCandidates();
        votingOpen = true;
        emit VotingOpened(candidateCount);
    }

    function vote(uint256 candidateId) external {
        if (!votingOpen) revert VotingClosed();
        if (!registered[msg.sender]) revert NotRegistered();
        if (voted[msg.sender]) revert AlreadyVoted();
        if (candidateId >= candidateCount) revert UnknownCandidate(candidateId);
        voted[msg.sender] = true;
        tallies[candidateId] += 1;
        totalVotes += 1;
        emit VoteCast(msg.sender, candidateId);
    }

    function closeVoting() external onlyOwner {
        if (!votingOpen) revert VotingClosed();
        votingOpen = false;
        finished = true;
        uint256 w = _leader();
        emit VotingEnded(w, tallies[w]);
    }

    // Lowest id wins ties (strict '>' below).
    function _leader() internal view returns (uint256 best) {
        uint256 top = 0;
        for (uint256 i = 0; i < candidateCount; i++) {
            uint256 v = tallies[i];
            if (v > top) {
                top = v;
                best = i;
            }
        }
    }

    function winner() external view returns (uint256) {
        if (!finished) revert VotingStillOpen();
        return _leader();
    }

    // 0 not finished, 1 no votes, 2 tie for first, 3 absolute majority, 4 plurality only
    function outcome() public view returns (uint8) {
        if (!finished) {
            return 0;
        }
        uint256 top = tallies[_leader()];
        uint256 tied = 0;
        for (uint256 i = 0; i < candidateCount; i++) {
            if (tallies[i] == top) {
                tied++;
            }
        }
        if (totalVotes == 0) {
            return 1;
        } else if (tied > 1) {
            return 2;
        } else if (top * 2 > totalVotes) {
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

    function tallyOf(uint256 id) external view returns (uint256) {
        if (id >= candidateCount) revert UnknownCandidate(id);
        return tallies[id];
    }

    function candidateName(uint256 id) external view returns (bytes32) {
        if (id >= candidateCount) revert UnknownCandidate(id);
        return names[id];
    }

    function hasVoted(address who) external view returns (bool) {
        return voted[who];
    }

    function isRegistered(address who) external view returns (bool) {
        return registered[who];
    }
}