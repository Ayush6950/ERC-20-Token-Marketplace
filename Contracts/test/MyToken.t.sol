// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken public myToken;

    address public owner = makeAddr("owner");
    address public user = makeAddr("user");
    address public zero = address(0);

    uint256 constant INITIAL_SUPPLY = 1000 * 10**18;
    uint256 constant MAX_SUPPLY = 1_000_000 * 10**18;

    event TokensMinted(address indexed to, uint256 amount);
    event TokensBurned(address indexed from, uint256 amount);

    function setUp() public {
        vm.startPrank(owner);
        myToken = new MyToken(INITIAL_SUPPLY);
        vm.stopPrank();
    }

    function testInitialSupply() public view {
        assertEq(myToken.totalSupply(), INITIAL_SUPPLY);
        assertEq(myToken.balanceOf(owner), INITIAL_SUPPLY);
        assertEq(myToken.name(), "Market Token");
        assertEq(myToken.symbol(), "AMT");
        assertEq(myToken.decimals(), 18);
    }

    function testConstructorExceedsMaxSupply() public {
        vm.expectRevert("Exceeds max supply");
        new MyToken(MAX_SUPPLY + 1);
    }

    function testMintByOwner() public {
        uint256 mintAmount = 500 * 10**18;

        vm.startPrank(owner);
        uint256 prevSupply = myToken.totalSupply();

        myToken.mint(user, mintAmount);

        assertEq(myToken.totalSupply(), prevSupply + mintAmount);
        assertEq(myToken.balanceOf(user), mintAmount);

        vm.stopPrank();
    }

    function testMintMaxSupplyReached() public {
        vm.startPrank(owner);

        uint256 toMint = MAX_SUPPLY - INITIAL_SUPPLY;
        myToken.mint(user, toMint);

        vm.expectRevert("Max supply exceeded");
        myToken.mint(user, 1);

        vm.stopPrank();
    }

    function testMintZeroAmount() public {
        vm.startPrank(owner);

        vm.expectRevert("Amount must be greater than zero");
        myToken.mint(user, 0);

        vm.stopPrank();
    }

    function testMintToZeroAddress() public {
        vm.startPrank(owner);

        vm.expectRevert("Mint to zero address");
        myToken.mint(zero, 100 * 10**18);

        vm.stopPrank();
    }

    function testMintUnauthorized() public {
        vm.expectRevert();
        myToken.mint(user, 100 * 10**18);
    }

    function testBurn() public {
        uint256 burnAmount = 100 * 1e18;

        uint256 prevSupply  = myToken.totalSupply();
        uint256 prevBalance = myToken.balanceOf(owner);

        vm.prank(owner);
        myToken.burn(burnAmount);

        assertEq(myToken.totalSupply(), prevSupply - burnAmount);
        assertEq(myToken.balanceOf(owner), prevBalance - burnAmount);
    }

    function testBurnZeroAmount() public {
        vm.prank(owner);
        vm.expectRevert("Amount must be greater than zero");
        myToken.burn(0);
    }

    function testBurnInsufficientBalance() public {
        uint256 burnAmount = INITIAL_SUPPLY + 1;

        vm.prank(user);

        // OpenZeppelin throws custom error, not string
        vm.expectRevert();
        myToken.burn(burnAmount);
    }

    function testMintEvent() public {
        uint256 mintAmount = 200 * 10**18;

        vm.expectEmit(true, true, false, true, address(myToken));
        emit TokensMinted(user, mintAmount);

        vm.prank(owner);
        myToken.mint(user, mintAmount);
    }

    function testBurnEvent() public {
        uint256 burnAmount = 50 * 10**18;

        vm.expectEmit(true, true, false, true, address(myToken));
        emit TokensBurned(owner, burnAmount);

        vm.prank(owner);
        myToken.burn(burnAmount);
    }
}