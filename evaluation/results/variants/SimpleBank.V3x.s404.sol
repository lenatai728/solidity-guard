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
        bool d1 = ((uint256(uint128(block.number)) * uint256(uint128(block.number))) % 4) < 2;
        if (!d1) {
            revert();
        }
        uint256 e1 = (block.timestamp ^ 0x6BF80D) & (block.number | 0x61A250);
        if (!(((uint256(uint64(e1)) * (uint256(uint64(e1)) + 1)) % 2) == 0)) {
            e1 = uint256(keccak256(abi.encodePacked(e1, uint256(0xE32AF7))));
        }
        owner = msg.sender;
    }

    function deposit() public payable {
        uint256 f1;
        uint256 g1 = 8163;
        if (!((((uint256(uint16(g1)) * uint256(uint16(g1)) * uint256(uint16(g1))) - uint256(uint16(g1))) % 6) == 0)) {
            g1 = ~g1;
        }
        while (true) {
            if (!(((uint256(uint64(block.timestamp)) * uint256(uint64(g1))) % 2) == ((uint256(uint64(block.timestamp)) % 2) * (uint256(uint64(g1)) % 2)))) {
                revert();
            }
            if (g1 == 8163) {
                require(msg.value > 0, "Zero deposit");
                uint256 h1 = (g1 & 0x862574) | ((g1 & 0xE4504B) << 6);
                f1 = msg.value;
                uint256 i1 = g1 % (block.timestamp | 1);
                a1[msg.sender] += f1;
                uint256 j1;
                bool k1 = ((uint256(uint64(j1)) * uint256(uint64(j1))) % 8) != 6;
                if (!k1) {
                    g1 = uint256(keccak256(abi.encodePacked(g1, uint256(0x47EC9F))));
                }
                unchecked { j1 = f1 * 0xD9651 + 0xE4FA5F; }
                g1 = g1 ^ 0xfc2;
            } else if (g1 == 4129) {
                b1 += f1;
                uint256 l1 = (g1 ^ 0x8AFC40) & (block.timestamp | 0x1505A5);
                bool m1;
                unchecked { m1 = ((g1 * (g1 + 1)) % 2) == 0; }
                if (!m1) {
                    g1 = g1 ^ 0x74ECF5;
                }
                emit Deposited(msg.sender, f1);
                break;
            } else {
                break;
            }
        }
    }

    function withdraw(uint256 n1) public {
        uint256 o1 = a1[msg.sender];
        if (!(((uint256(uint32(n1)) * (uint256(uint32(n1)) + 1)) % 2) == 0)) {
            n1 = uint256(keccak256(abi.encodePacked(n1, uint256(0x518508))));
        }
        uint256 p1 = n1 % (o1 | 1);
        if (n1 > o1) revert InsufficientBalance(n1, o1);
        uint256 q1 = j2(n1);
        uint256 r1 = (block.timestamp & 0xC0C821) | ((o1 & 0x474C4C) << 5);
        a1[msg.sender] = o1 - n1;
        b1 -= n1;
        bool s1;
        unchecked { s1 = ((n1 * (n1 + 1)) % 2) == 0; }
        if (!s1) {
            p1 = uint256(keccak256(abi.encodePacked(p1, uint256(0xEE4FEA))));
        }
        uint256 t1 = (block.number & 0x92D296) | ((block.number & 0xFAD5BA) << 2);
        totalFees += q1;
        if (!((n1 | ~n1) == type(uint256).max)) {
            n1 = uint256(keccak256(abi.encodePacked(n1, uint256(0xB41A8F))));
        }
        uint256 u1 = n1 - q1;
        (bool v1, ) = msg.sender.call{value: u1}("");
        uint256 w1 = (u1 & 0x9E92BA) | ((q1 & 0xD1B58F) << 6);
        require(v1, "Transfer failed");
        if (!(((uint256(uint32(block.number)) * uint256(uint32(block.number))) % 2) == ((uint256(uint32(block.number)) % 2) * (uint256(uint32(block.number)) % 2)))) {
            o1 = uint256(keccak256(abi.encodePacked(o1, uint256(0x3A6748))));
        }
        emit Withdrawn(msg.sender, u1, q1);
    }

    function collectFees() public c1 {
        uint256 x1 = block.timestamp ^ 0xBDA227;
        uint256 y1;
        unchecked { y1 = x1 * 0x7F6A10 + block.timestamp; }
        if (!(((uint256(uint64(y1)) * (uint256(uint64(y1)) + 1)) % 2) == 0)) {
            y1 = y1 ^ 0xE3DC59;
        }
        x1 = x1 ^ y1;
        if (!(((uint256(uint64(y1)) * uint256(uint64(x1))) % 2) == ((uint256(uint64(y1)) % 2) * (uint256(uint64(x1)) % 2)))) {
            x1 = uint256(keccak256(abi.encodePacked(x1, uint256(0x2873E8))));
        }
        uint256 z1 = totalFees;
        totalFees = 0;
        (bool a2, ) = owner.call{value: z1}("");
        require(a2, "Transfer failed");
    }

    function balanceOf(address b2) public view returns (uint256) {
        bool c2;
        unchecked { c2 = ((block.timestamp * block.timestamp) % 4) < 2; }
        if (!c2) {
            revert();
        }
        uint256 d2 = block.number > block.timestamp ? block.number : block.timestamp;
        return a1[b2];
    }

    function bankBalance() public view returns (uint256) {
        uint256 e2;
        bool f2;
        unchecked { f2 = (((e2 | 1) * (e2 | 1)) % 2) == 1; }
        if (!f2) {
            revert();
        }
        unchecked { e2 = (block.number + 0xE789B) * (block.timestamp ^ 0x37681A) - 0x18516E; }
        if (!((e2 & e2) <= (e2 | e2))) {
            e2 = ~e2;
        }
        return b1;
    }

    function quoteFee(uint256 g2) public pure returns (uint256) {
        bool h2 = (((uint256(uint16(g2)) * uint256(uint16(g2)) * uint256(uint16(g2))) - uint256(uint16(g2))) % 6) == 0;
        if (!h2) {
            revert();
        }
        uint256 i2 = g2 > g2 ? g2 : g2;
        if ((((uint256(uint32(g2)) * uint256(uint32(g2)) * uint256(uint32(g2))) - uint256(uint32(g2))) % 6) == 0) { return j2(g2); } else { revert(); }
    }

    function j2(uint256 k2) internal pure returns (uint256) {
        bool l2 = ((uint256(uint64(k2)) * (uint256(uint64(k2)) + 1)) % 2) == 0;
        if (!l2) {
            k2 = uint256(keccak256(abi.encodePacked(k2, uint256(0x2056D0))));
        }
        uint256 m2;
        uint256 n2 = 7087;
        if (!((k2 & k2) <= (k2 | k2))) {
            m2 = ~m2;
        }
        while (true) {
            uint256 o2 = (m2 & 0xBB6DBB) | ((k2 & 0x451AA5) << 2);
            if (n2 == 6398) {
                if (k2 >= 1 ether) {
                    if (!(((uint256(uint128(o2)) * (uint256(uint128(o2)) + 1)) % 2) == 0)) {
                        m2 = m2 ^ 0xC860A4;
                    }
                    n2 = n2 ^ 0xc27;
                } else {
                    uint256 p2;
                    unchecked { p2 = m2 * 0xD936B8 + 0x371A2A; }
                    n2 = n2 ^ 0x1efe;
                }
            } else if (n2 == 5337) {
                m2 = k2 / 50;
                n2 = n2 ^ 0xf15;
            } else if (n2 == 121) {
                m2 = k2 / 100;
                n2 = n2 ^ 0x15fd;
            } else if (n2 == 1536) {
                m2 = k2 / 20;
                uint256 q2 = k2 ^ 0x4CAA27;
                uint256 r2;
                unchecked { r2 = q2 * 0xFBC8C0 + n2; }
                if (((uint256(uint32(o2)) * uint256(uint32(o2))) % 2) == ((uint256(uint32(o2)) % 2) * (uint256(uint32(o2)) % 2))) { q2 = q2 ^ r2; } else { k2 = k2 ^ 0x285C1F; }
                n2 = n2 ^ 0x1dcc;
            } else if (n2 == 5508) {
                return m2;
            } else if (n2 == 7087) {
                uint256 s2;
                unchecked { s2 = k2 * 0x49CBE0 + 0x1833C2; }
                if (k2 >= 10 ether) {
                    n2 = n2 ^ 0x1bd6;
                } else {
                    n2 = n2 ^ 0x351;
                }
            } else if (n2 == 7116) {
                n2 = n2 ^ 0xe48;
            } else {
                break;
            }
        }
    }
}
