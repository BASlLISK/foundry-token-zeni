// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Zeni is ERC20 {
    //constructor goes here
    constructor(uint256 initialSupply) ERC20("Zeni", "ZEN") {
        _mint(msg.sender, initialSupply);
    }
}
