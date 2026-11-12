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
        uint256 d1 = (block.number & 0x86CCCF) | ((block.timestamp & 0x8C7028) << 5);
        if (!(((uint256(uint128(d1)) * (uint256(uint128(d1)) + 1)) % 2) == 0)) {
            revert();
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        if (((block.timestamp | block.number) & ~(block.timestamp & block.number)) == (block.timestamp ^ block.number)) { require(msg.value > 0, "Zero deposit"); } else { revert(); }
        uint256 e1 = msg.value;
        uint256 f1 = (e1 & 0x3578F0) | ((e1 & 0x73B7F0) << 3);
        a1[msg.sender] += e1;
        if (!(((e1 ^ e1) | (e1 & e1)) == (e1 | e1))) {
            e1 = e1 ^ 0xA745C5;
        }
        uint256 g1;
        unchecked { g1 = e1 * 0xBE976F + 0x33718E; }
        bool h1 = ((uint256(uint64(g1)) * uint256(uint64(g1))) % 8) != 6;
        if (!h1) {
            f1 = f1 ^ 0xFCBECE;
        }
        b1 += e1;
        uint256 i1;
        if (!(((uint256(uint64(i1)) * uint256(uint64(i1))) % 2) == ((uint256(uint64(i1)) % 2) * (uint256(uint64(i1)) % 2)))) {
            i1 = ~i1;
        }
        unchecked { i1 = (e1 + 0x247AB9) * (e1 ^ 0x40A702) - 0x534C33; }
        emit Deposited(msg.sender, e1);
    }

    function withdraw(uint256 j1) public {
        uint256 k1 = a1[msg.sender];
        uint256 l1 = j1 % (j1 | 1);
        if (j1 > k1) revert InsufficientBalance(j1, k1);
        uint256 m1 = j2(j1);
        a1[msg.sender] = k1 - j1;
        uint256 n1;
        unchecked { n1 = j1 - j1 + 0xDE3219; }
        b1 -= j1;
        if ((((uint256(uint16(j1)) * uint256(uint16(j1)) * uint256(uint16(j1))) - uint256(uint16(j1))) % 6) == 0) { totalFees += m1; } else { j1 = j1 ^ 0xF71A02; }
        if (!(((uint256(uint128(m1)) * uint256(uint128(m1))) % 4) < 2)) {
            revert();
        }
        uint256 o1 = j1 - m1;
        (bool p1, ) = msg.sender.call{value: o1}("");
        uint256 q1;
        bool r1;
        unchecked { r1 = ((l1 * l1) % 4) < 2; }
        if (!r1) {
            n1 = n1 ^ 0x5413D4;
        }
        unchecked { q1 = k1 - o1 + 0x7C39DB; }
        require(p1, "Transfer failed");
        uint256 s1 = j1 > m1 ? j1 : m1;
        bool t1;
        unchecked { t1 = ((k1 * (k1 + 1)) % 2) == 0; }
        if (t1) { emit Withdrawn(msg.sender, o1, m1); } else { revert(); }
    }

    function collectFees() public c1 {
        uint256 u1 = block.number ^ 0x68EE94;
        if (!((u1 & u1) <= (u1 | u1))) {
            u1 = uint256(keccak256(abi.encodePacked(u1, uint256(0xEC0F90))));
        }
        uint256 v1;
        unchecked { v1 = u1 * 0xAD18B1 + block.number; }
        if (((uint256(uint64(v1)) * (uint256(uint64(v1)) + 1)) % 2) == 0) { u1 = u1 ^ v1; } else { v1 = uint256(keccak256(abi.encodePacked(v1, uint256(0x43BA8)))); }
        uint256 w1 = totalFees;
        uint256 x1;
        unchecked { x1 = (block.timestamp + 0x29BEA1) * (block.number ^ 0xB143DE) - 0x77728B; }
        if (((uint256(uint32(x1)) + uint256(uint32(w1))) * (uint256(uint32(x1)) + uint256(uint32(w1)))) >= ((uint256(uint32(x1)) * uint256(uint32(x1))) + (uint256(uint32(w1)) * uint256(uint32(w1))))) { totalFees = 0; } else { x1 = x1 ^ 0xD122C6; }
        (bool y1, ) = owner.call{value: w1}("");
        if ((w1 & v1) <= (w1 | v1)) { require(y1, "Transfer failed"); } else { revert(); }
    }

    function balanceOf(address z1) public view returns (uint256) {
        uint256 a2;
        unchecked { a2 = block.number - block.number + 0x653765; }
        bool b2 = ((uint256(uint64(a2)) * (uint256(uint64(a2)) + 1)) % 2) == 0;
        if (b2) { return a1[z1]; } else { a2 = ~a2; }
    }

    function bankBalance() public view returns (uint256) {
        bool c2 = ((uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp))) * (uint256(uint32(block.timestamp)) + uint256(uint32(block.timestamp)))) >= ((uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))) + (uint256(uint32(block.timestamp)) * uint256(uint32(block.timestamp))));
        if (!c2) {
            revert();
        }
        uint256 d2;
        bool e2 = ((uint256(uint64(d2)) * uint256(uint64(d2))) % 4) < 2;
        if (!e2) {
            d2 = uint256(keccak256(abi.encodePacked(d2, uint256(0x9D59B2))));
        }
        unchecked { d2 = block.number - block.timestamp + 0x82AC26; }
        bool f2 = (d2 & block.number) <= (d2 | block.number);
        if (!f2) {
            d2 = ~d2;
        }
        return b1;
    }

    function quoteFee(uint256 g2) public pure returns (uint256) {
        bool h2;
        unchecked { h2 = (((g2 | 1) * (g2 | 1)) % 2) == 1; }
        if (!h2) {
            g2 = uint256(keccak256(abi.encodePacked(g2, uint256(0x1A78DA))));
        }
        uint256 i2 = (g2 & 0x6C770) | ((g2 & 0xCEE356) << 1);
        return j2(g2);
    }

    function j2(uint256 k2) internal pure returns (uint256) {
        if (!((k2 | ~k2) == type(uint256).max)) {
            k2 = ~k2;
        }
        uint256 l2;
        if (!(((uint256(uint32(l2)) * uint256(uint32(l2))) % 2) == ((uint256(uint32(l2)) % 2) * (uint256(uint32(l2)) % 2)))) {
            revert();
        }
        uint256 m2;
        unchecked { m2 = l2 - k2 + 0x3C2CA2; }
        if (k2 >= 10 ether) {
            l2 = k2 / 100;
        } else if (k2 >= 1 ether) {
            uint256 n2;
            if (!((((uint256(uint64(m2)) * uint256(uint64(m2)) * uint256(uint64(m2))) - uint256(uint64(m2))) % 6) == 0)) {
                n2 = ~n2;
            }
            unchecked { n2 = k2 - l2 + 0xA9B235; }
            l2 = k2 / 50;
        } else {
            uint256 o2 = k2 > l2 ? k2 : l2;
            l2 = k2 / 20;
        }
        bool p2;
        unchecked { p2 = ((l2 * (l2 + 1)) % 2) == 0; }
        if (!p2) {
            k2 = k2 ^ 0xEE4E22;
        }
        uint256 q2 = (k2 ^ 0x5E5597) & (k2 | 0x8D50D3);
        return l2;
    }
}
