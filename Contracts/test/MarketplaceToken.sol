// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken public token;

    address public owner = address(this);
    address public user  = makeAddr("user");

    uint256 constant INITIAL_SUPPLY = 100_000e18;
    uint256 constant MAX_SUPPLY     = 1_000_000e18;

    event TokensMinted(address indexed to, uint256 amount);
    event TokensBurned(address indexed from, uint256 amount);

    function setUp() public {
        token = new MyToken(INITIAL_SUPPLY);
    }

    // ═══════════════════════════════════════
    // Constructor
    // ═══════════════════════════════════════

    function testInitialSupply() public view {
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY);
    }

    function testConstructorExceedsMaxSupply() public {
        vm.expectRevert("Exceeds max supply");
        new MyToken(MAX_SUPPLY + 1);
    }

    // ═══════════════════════════════════════
    // Mint
    // ═══════════════════════════════════════

    function testMintByOwner() public {
        token.mint(user, 100e18);
        assertEq(token.balanceOf(user), 100e18);
    }

    function testMintUnauthorized() public {
        vm.prank(user);
        vm.expectRevert();
        token.mint(user, 100e18);
    }

    function testMintZeroAmount() public {
        vm.expectRevert("Amount must be greater than zero");
        token.mint(user, 0);
    }

    function testMintToZeroAddress() public {
        vm.expectRevert("Mint to zero address");
        token.mint(address(0), 100e18);
    }

    function testMintMaxSupplyReached() public {
        uint256 remaining = MAX_SUPPLY - INITIAL_SUPPLY;
        token.mint(user, remaining);

        vm.expectRevert("Max supply exceeded");
        token.mint(user, 1);
    }

    function testMintEvent() public {
        vm.expectEmit(true, false, false, true);
        emit TokensMinted(user, 100e18);

        token.mint(user, 100e18);
    }

    // ═══════════════════════════════════════
    // Burn
    // ═══════════════════════════════════════

    function testBurn() public {
        token.burn(10e18);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - 10e18);
    }

    function testBurnZeroAmount() public {
        vm.expectRevert("Amount must be greater than zero");
        token.burn(0);
    }

    function testBurnInsufficientBalance() public {
        vm.prank(user);
        vm.expectRevert(); // OpenZeppelin custom error
        token.burn(1e18);
    }

    function testBurnEvent() public {
        vm.expectEmit(true, false, false, true);
        emit TokensBurned(owner, 10e18);

        token.burn(10e18);
    }
}