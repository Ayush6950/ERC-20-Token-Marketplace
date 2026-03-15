// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MyToken.sol";

/// @title Marketplace — Phase 4 (Steps 12–14)
contract Marketplace {

    // ── Step 12 ─ Storage ────────────────────────────────────────────────────

    MyToken public immutable token;

    struct Item {
        uint256 id;
        address seller;
        uint256 price;
        bool    isSold;
    }

    mapping(uint256 => Item) public items;
    uint256 private _nextItemId;          // 0 at deploy; first live ID = 1

    // ── Events ───────────────────────────────────────────────────────────────

    event ItemListed(uint256 indexed itemId, address indexed seller, uint256 price);
    event ItemSold(
        uint256 indexed itemId,
        address indexed buyer,
        address indexed seller,
        uint256 price
    );

    // ── Constructor ──────────────────────────────────────────────────────────

    constructor(address tokenAddress) {
        require(tokenAddress != address(0), "Marketplace: zero address");
        token = MyToken(tokenAddress);
    }

    // ── Step 13 ─ listItem ───────────────────────────────────────────────────

    function listItem(uint256 price) external returns (uint256 itemId) {
        require(price > 0, "Marketplace: price must be > 0");

        _nextItemId++;
        itemId = _nextItemId;

        items[itemId] = Item({
            id:     itemId,
            seller: msg.sender,
            price:  price,
            isSold: false
        });

        emit ItemListed(itemId, msg.sender, price);
    }

    // ── Step 14 ─ buyItem ────────────────────────────────────────────────────

    function buyItem(uint256 itemId) external {
        Item storage item = items[itemId];

        require(item.seller != address(0), "Marketplace: item does not exist");
        require(!item.isSold,              "Marketplace: already sold");
        require(msg.sender != item.seller, "Marketplace: seller cannot buy own item");

        // Checks-Effects-Interactions: mark sold before external call
        item.isSold = true;

        bool ok = token.transferFrom(msg.sender, item.seller, item.price);
        require(ok, "Marketplace: token transfer failed");

        emit ItemSold(itemId, msg.sender, item.seller, item.price);
    }

    // ── Bonus view ───────────────────────────────────────────────────────────

    function totalItems() external view returns (uint256) {
        return _nextItemId;
    }
}