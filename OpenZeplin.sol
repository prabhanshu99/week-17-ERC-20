// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyMintableToken is ERC20, Ownable {

    constructor() ERC20("FLEXCoin", "FLX") Ownable(msg.sender) {
        _mint(msg.sender, 1000000000);
    }

    function mintTo(address account, uint256 amount) public onlyOwner {
        _mint(account, amount);
    }
}

// Renounce ownship transfers the ownership to a new null address which we usually do to limit the supply for any token 