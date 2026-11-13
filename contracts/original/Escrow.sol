// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Buyer-funded escrow with a seller and an arbiter. Payouts are pull-based.
contract Escrow {
    enum State { Created, Funded, Delivered, Released, Refunded, Disputed }

    error NotBuyer();
    error NotSeller();
    error NotArbiter();
    error NotAuthorized();
    error WrongState();
    error PartiesNotSet();
    error InvalidParty();
    error ZeroValue();
    error NothingToWithdraw();

    event PartiesAssigned(address indexed sellerAddr, address indexed arbiterAddr);
    event FundsDeposited(address indexed from, uint256 value);
    event DeliveryConfirmed(address indexed from);
    event DisputeRaised(address indexed by);
    event PaymentReleased(address indexed to, uint256 payout, uint256 fee);
    event RefundIssued(address indexed to, uint256 value);
    event Withdrawn(address indexed account, uint256 value);

    uint256 private constant MIN_FEE = 1000;

    address public buyer;
    address public seller;
    address public arbiter;
    State public state;
    uint256 public amount;
    mapping(address => uint256) public owed;

    modifier onlyBuyer() {
        if (msg.sender != buyer) revert NotBuyer();
        _;
    }

    modifier inState(State expected) {
        if (state != expected) revert WrongState();
        _;
    }

    constructor() {
        buyer = msg.sender;
    }

    function assign(address sellerAddr, address arbiterAddr) external onlyBuyer inState(State.Created) {
        if (sellerAddr == address(0) || arbiterAddr == address(0)) revert InvalidParty();
        if (sellerAddr == buyer || arbiterAddr == buyer || sellerAddr == arbiterAddr) revert InvalidParty();
        seller = sellerAddr;
        arbiter = arbiterAddr;
        emit PartiesAssigned(sellerAddr, arbiterAddr);
    }

    function fund() external payable onlyBuyer inState(State.Created) {
        if (seller == address(0)) revert PartiesNotSet();
        if (msg.value == 0) revert ZeroValue();
        amount = msg.value;
        state = State.Funded;
        emit FundsDeposited(msg.sender, msg.value);
    }

    function confirmDelivery() external onlyBuyer inState(State.Funded) {
        state = State.Delivered;
        emit DeliveryConfirmed(msg.sender);
    }

    function dispute() external {
        if (msg.sender != buyer && msg.sender != seller) revert NotAuthorized();
        if (state != State.Funded && state != State.Delivered) revert WrongState();
        state = State.Disputed;
        emit DisputeRaised(msg.sender);
    }

    function release() external {
        if (state == State.Delivered) {
            if (msg.sender != buyer && msg.sender != arbiter) revert NotAuthorized();
        } else if (state == State.Disputed) {
            if (msg.sender != arbiter) revert NotArbiter();
        } else {
            revert WrongState();
        }
        uint256 fee = quoteFee(amount);
        uint256 payout = amount - fee;
        state = State.Released;
        owed[seller] += payout;
        owed[arbiter] += fee;
        emit PaymentReleased(seller, payout, fee);
    }

    function refund() external {
        if (state == State.Funded || state == State.Delivered) {
            if (msg.sender != seller) revert NotSeller();
        } else if (state == State.Disputed) {
            if (msg.sender != arbiter) revert NotArbiter();
        } else {
            revert WrongState();
        }
        state = State.Refunded;
        owed[buyer] += amount;
        emit RefundIssued(buyer, amount);
    }

    function withdraw() external {
        uint256 due = owed[msg.sender];
        if (due == 0) revert NothingToWithdraw();
        owed[msg.sender] = 0;
        payable(msg.sender).transfer(due);
        emit Withdrawn(msg.sender, due);
    }

    // Tiered arbiter fee in basis points: 3% < 1 ether, 2% < 10, 1% < 100, else 0.5%; at least MIN_FEE.
    function quoteFee(uint256 value) public pure returns (uint256 fee) {
        if (value < 1 ether) {
            fee = value * 300 / 10000;
        } else if (value < 10 ether) {
            fee = value * 200 / 10000;
        } else if (value < 100 ether) {
            fee = value * 100 / 10000;
        } else {
            fee = value * 50 / 10000;
        }
        if (fee < MIN_FEE && value > MIN_FEE * 2) {
            fee = MIN_FEE;
        }
    }

    // Deliberately uses inline assembly: every transformation must skip and report this function.
    function codeSize(address account) public view returns (uint256 size) {
        assembly { size := extcodesize(account) }
    }
}