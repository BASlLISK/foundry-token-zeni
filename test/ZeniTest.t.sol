// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/Zeni.sol";

// Minimal OZ v5 error interface (so we don't depend on import paths)
interface IERC20Errors {
    error ERC20InsufficientBalance(address sender, uint256 balance, uint256 needed);
    error ERC20InsufficientAllowance(address spender, uint256 allowance, uint256 needed);
}

contract ZeniTest is Test {
    Zeni internal zeni;

    address internal DEPLOYER = address(0xDeaD);
    address internal ALICE = address(0xA11CE);
    address internal BOB = address(0xB0B);

    uint256 internal constant INITIAL_SUPPLY = 1000 ether;

    // ERC20 events to check emits
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    function setUp() public {
        vm.label(DEPLOYER, "Deployer");
        vm.label(ALICE, "Alice");
        vm.label(BOB, "Bob");

        vm.prank(DEPLOYER);
        zeni = new Zeni(INITIAL_SUPPLY);
    }

    function test_Metadata() public {
        assertEq(zeni.name(), "Zeni");
        assertEq(zeni.symbol(), "ZEN");
        assertEq(zeni.decimals(), 18);
    }

    function test_InitialMintedToDeployer() public {
        assertEq(zeni.totalSupply(), INITIAL_SUPPLY);
        assertEq(zeni.balanceOf(DEPLOYER), INITIAL_SUPPLY);
    }

    function test_TransferUpdatesBalances() public {
        uint256 amt = 10 ether;

        vm.prank(DEPLOYER);
        zeni.transfer(ALICE, amt);

        assertEq(zeni.balanceOf(ALICE), amt);
        assertEq(zeni.balanceOf(DEPLOYER), INITIAL_SUPPLY - amt);
    }

    function test_Transfer_EmitsEvent() public {
        uint256 amt = 1 ether;

        vm.expectEmit(true, true, false, true);
        emit Transfer(DEPLOYER, ALICE, amt);

        vm.prank(DEPLOYER);
        zeni.transfer(ALICE, amt);
    }

    // v5: expect the custom error instead of a revert string
    function test_Transfer_RevertsWhenInsufficientBalance() public {
        vm.prank(ALICE);
        vm.expectRevert(
            abi.encodeWithSelector(
                IERC20Errors.ERC20InsufficientBalance.selector,
                ALICE, // sender
                0, // current balance
                1 ether // needed
            )
        );
        zeni.transfer(BOB, 1 ether);
    }

    function test_Approve_And_TransferFrom() public {
        uint256 allowanceAmt = 50 ether;

        vm.prank(DEPLOYER);
        zeni.approve(BOB, allowanceAmt);
        assertEq(zeni.allowance(DEPLOYER, BOB), allowanceAmt);

        uint256 spend = 20 ether;
        vm.prank(BOB);
        zeni.transferFrom(DEPLOYER, ALICE, spend);

        assertEq(zeni.balanceOf(ALICE), spend);
        assertEq(zeni.balanceOf(DEPLOYER), INITIAL_SUPPLY - spend);
        assertEq(zeni.allowance(DEPLOYER, BOB), allowanceAmt - spend);
    }

    function test_Approve_EmitsEvent() public {
        uint256 amt = 7 ether;

        vm.expectEmit(true, true, false, true);
        emit Approval(DEPLOYER, BOB, amt);

        vm.prank(DEPLOYER);
        zeni.approve(BOB, amt);
    }

    function testFuzz_TransferFromDeployer(uint96 amount) public {
        uint256 amt = uint256(amount) % INITIAL_SUPPLY;

        vm.prank(DEPLOYER);
        zeni.transfer(ALICE, amt);

        assertEq(zeni.balanceOf(ALICE), amt);
        assertEq(zeni.balanceOf(DEPLOYER), INITIAL_SUPPLY - amt);
    }
}
