// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

import "lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";
import "lib/openzeppelin-contracts/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {

    uint256 public constant MAX_SUPPLY = 1_000_000 * 10 ** 18;
    uint256 public constant initialSupply = 100_000 * 10 ** 18;

    event TokensMinted(address indexed to, uint256 amount);
    event TokensBurned(address indexed from, uint256 amount);

    constructor(uint256 _initialSupply)
    ERC20("Market Token", "AMT")
    Ownable(msg.sender)
{
    require(_initialSupply <= MAX_SUPPLY, "Exceeds max supply");
    require(_initialSupply > 0, "Amount must be greater than zero");

    _mint(msg.sender, _initialSupply);
    emit TokensMinted(msg.sender, _initialSupply);
}

    function mint(address to, uint256 amount) public onlyOwner {
        require(to != address(0), "Mint to zero address");
        require(amount > 0, "Amount must be greater than zero");
        require(totalSupply() + amount <= MAX_SUPPLY, "Max supply exceeded");

        _mint(to, amount);
        emit TokensMinted(to, amount);
    }

    function burn(uint256 amount) public {
        require(amount > 0, "Amount must be greater than zero");

        _burn(msg.sender, amount);
        emit TokensBurned(msg.sender, amount);
    }
}