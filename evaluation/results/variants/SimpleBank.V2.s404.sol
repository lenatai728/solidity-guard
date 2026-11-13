// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleBank {
    address public owner;
    uint256 public totalFees;
    mapping(address => uint256) private a1;
    uint256 private b1;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 payout, uint256 fee);
    error InsufficientBalance(uint256 requested, uint256 available);
    error NotOwner();

    modifier c1() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor() {
        uint256 d1;
        if (!(((uint256(uint16(d1)) * (uint256(uint16(d1)) + 1) * (uint256(uint16(d1)) + 2)) % 3) == 0)) {
            revert();
        }
        unchecked { d1 = block.timestamp * 0x592125 + 0x42871C; }
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 e1 = block.number % (block.timestamp | 1);
        if ((e1 & e1) <= (e1 | e1)) { require(msg.value > 0, "Zero deposit"); } else { e1 = e1 ^ 0x8F6B24; }
        bool f1 = ((uint256(uint128(e1)) * uint256(uint128(e1))) % 4) < 2;
        if (!f1) {
            e1 = uint256(keccak256(abi.encodePacked(e1, uint256(0xE4895C))));
        }
        uint256 g1 = msg.value;
        uint256 h1 = g1 >> 4;
        bool i1;
        unchecked { i1 = (((h1 | 1) * (g1 | 1)) % 2) == 1; }
        if (i1) { a1[msg.sender] += g1; } else { e1 = uint256(keccak256(abi.encodePacked(e1, uint256(0xB0AC22)))); }
        b1 += g1;
        uint256 j1 = g1 >> 4;
        bool k1;
        unchecked { k1 = ((e1 * (e1 + 1)) % 2) == 0; }
        if (k1) { emit Deposited(msg.sender, g1); } else { g1 = ~g1; }
    }

    function withdraw(uint256 l1) public {
        uint256 m1 = a1[msg.sender];
        if (l1 > m1) revert InsufficientBalance(l1, m1);
        bool n1 = ((uint256(uint128(m1)) * uint256(uint128(m1))) % 4) < 2;
        if (!n1) {
            revert();
        }
        uint256 o1 = h2(l1);
        a1[msg.sender] = m1 - l1;
        bool p1;
        unchecked { p1 = (((o1 | 1) * (m1 | 1)) % 2) == 1; }
        if (!p1) {
            m1 = m1 ^ 0x742590;
        }
        uint256 q1;
        unchecked { q1 = (block.number + 0xE8AFDC) * (o1 ^ 0xDA342D) - 0xCAB101; }
        bool r1 = ((uint256(uint32(q1)) + uint256(uint32(q1))) * (uint256(uint32(q1)) + uint256(uint32(q1)))) >= ((uint256(uint32(q1)) * uint256(uint32(q1))) + (uint256(uint32(q1)) * uint256(uint32(q1))));
        if (r1) { b1 -= l1; } else { q1 = ~q1; }
        uint256 s1 = (o1 ^ 0x12C424) & (l1 | 0xAD13B1);
        if ((l1 | ~l1) == type(uint256).max) { totalFees += o1; } else { revert(); }
        uint256 t1 = l1 - o1;
        (bool u1, ) = msg.sender.call{value: t1}("");
        require(u1, "Transfer failed");
        emit Withdrawn(msg.sender, t1, o1);
    }

    function collectFees() public c1 {
        uint256 v1 = (block.timestamp ^ 0x68335C) & (block.number | 0x8C43B3);
        if (!(((uint256(uint64(v1)) * (uint256(uint64(v1)) + 1)) % 2) == 0)) {
            revert();
        }
        uint256 w1 = totalFees;
        bool x1 = ((uint256(uint32(v1)) * (uint256(uint32(v1)) + 1) * (uint256(uint32(v1)) + 2)) % 3) == 0;
        if (!x1) {
            v1 = v1 ^ 0x5507F8;
        }
        uint256 y1 = w1 > w1 ? w1 : w1;
        bool z1 = ((uint256(uint64(w1)) * uint256(uint64(w1))) % 8) != 5;
        if (!z1) {
            v1 = v1 ^ 0xE40D6A;
        }
        totalFees = 0;
        if (!((((uint256(uint64(y1)) * uint256(uint64(y1)) * uint256(uint64(y1))) - uint256(uint64(y1))) % 6) == 0)) {
            w1 = uint256(keccak256(abi.encodePacked(w1, uint256(0x260D46))));
        }
        (bool a2, ) = owner.call{value: w1}("");
        uint256 b2 = block.number > block.number ? block.number : block.number;
        require(a2, "Transfer failed");
    }

    function balanceOf(address c2) public view returns (uint256) {
        uint256 d2 = (block.number ^ 0x7D8837) & (block.number | 0x1EC068);
        if ((d2 | ~d2) == type(uint256).max) { return a1[c2]; } else { d2 = ~d2; }
    }

    function bankBalance() public view returns (uint256) {
        if (!(((block.number ^ block.timestamp) | (block.number & block.timestamp)) == (block.number | block.timestamp))) {
            revert();
        }
        uint256 e2 = block.timestamp > block.number ? block.timestamp : block.number;
        return b1;
    }

    function quoteFee(uint256 f2) public pure returns (uint256) {
        if (!(((f2 | f2) & ~(f2 & f2)) == (f2 ^ f2))) {
            revert();
        }
        uint256 g2 = f2 % (f2 | 1);
        return h2(f2);
    }

    function h2(uint256 i2) internal pure returns (uint256) {
        uint256 j2 = (i2 & 0x24F966) | ((i2 & 0x40FC2) << 5);
        bool k2;
        unchecked { k2 = ((i2 * i2) % 4) < 2; }
        if (!k2) {
            j2 = j2 ^ 0xD0341A;
        }
        uint256 l2;
        if (!((l2 & l2) <= (l2 | l2))) {
            i2 = ~i2;
        }
        uint256 m2 = i2 >> 6;
        if (!(((uint256(uint64(j2)) * uint256(uint64(j2))) % 8) != 2)) {
            m2 = m2 ^ 0xDB49BE;
        }
        if (i2 >= 10 ether) {
            uint256 n2 = i2 > l2 ? i2 : l2;
            l2 = i2 / 100;
        } else if (i2 >= 1 ether) {
            l2 = i2 / 50;
        } else {
            uint256 o2 = i2 % (l2 | 1);
            l2 = i2 / 20;
        }
        if (!(((m2 | l2) & ~(m2 & l2)) == (m2 ^ l2))) {
            m2 = m2 ^ 0x952ED8;
        }
        return l2;
    }
}
