// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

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

    uint256 private constant a1 = 1000;

    address public buyer;
    address public seller;
    address public arbiter;
    State public state;
    uint256 public amount;
    mapping(address => uint256) public owed;

    modifier b1() {
        if (msg.sender != buyer) revert NotBuyer();
        _;
    }

    modifier c1(State d1) {
        if (state != d1) revert WrongState();
        _;
    }

    constructor() {
        buyer = msg.sender;
    }

    function assign(address e1, address f1) external b1 c1(State.Created) {
        if (e1 == address(0) || f1 == address(0)) revert InvalidParty();
        if (e1 == buyer || f1 == buyer || e1 == f1) revert InvalidParty();
        seller = e1;
        arbiter = f1;
        emit PartiesAssigned(e1, f1);
    }

    function fund() external payable b1 c1(State.Created) {
        if (seller == address(0)) revert PartiesNotSet();
        if (msg.value == 0) revert ZeroValue();
        amount = msg.value;
        state = State.Funded;
        emit FundsDeposited(msg.sender, msg.value);
    }

    function confirmDelivery() external b1 c1(State.Funded) {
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
        uint256 g1 = quoteFee(amount);
        uint256 h1 = amount - g1;
        state = State.Released;
        owed[seller] += h1;
        owed[arbiter] += g1;
        emit PaymentReleased(seller, h1, g1);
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
        uint256 i1 = owed[msg.sender];
        if (i1 == 0) revert NothingToWithdraw();
        owed[msg.sender] = 0;
        payable(msg.sender).transfer(i1);
        emit Withdrawn(msg.sender, i1);
    }

    function quoteFee(uint256 j1) public pure returns (uint256 k1) {
        if (j1 < 1 ether) {
            k1 = j1 * 300 / 10000;
        } else if (j1 < 10 ether) {
            k1 = j1 * 200 / 10000;
        } else if (j1 < 100 ether) {
            k1 = j1 * 100 / 10000;
        } else {
            k1 = j1 * 50 / 10000;
        }
        if (k1 < a1 && j1 > a1 * 2) {
            k1 = a1;
        }
    }

    function codeSize(address account) public view returns (uint256 size) {
        assembly { size := extcodesize(account) }
    }
}
