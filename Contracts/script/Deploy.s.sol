// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/MyToken.sol";
import "../src/MarketplaceToken.sol"; // if exists

contract Deploy is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerKey);

        // Deploy token
        MyToken token = new MyToken(1000 ether);

        // Deploy marketplace (if exists)
        Marketplace market = new Marketplace(address(token));

        vm.stopBroadcast();

        console.log("Token deployed at:", address(token));
        console.log("Marketplace deployed at:", address(market));
    }
}

