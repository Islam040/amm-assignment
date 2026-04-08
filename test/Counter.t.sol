// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/Counter.sol";

interface IERC20 {
    function balanceOf(address) external view returns (uint);
    function transfer(address, uint) external returns (bool);
    function approve(address, uint) external returns (bool);
}

contract MyTokenTest is Test {
    address constant USDC = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;

    MyToken token;

    address user1 = address(1);
    address user2 = address(2);

    function setUp() public {
        token = new MyToken();
        token.mint(address(this), 1000);
    }

    function testMint() public {
        token.mint(user1, 100);
        assertEq(token.balanceOf(user1), 100);
    }

    function testTransfer() public {
        token.transfer(user1, 100);
        assertEq(token.balanceOf(user1), 100);
    }

    function testTransferFail() public {
        vm.expectRevert();
        vm.prank(user1);
        token.transfer(user2, 100);
    }

    function testApprove() public {
        token.approve(user1, 200);
        assertEq(token.allowance(address(this), user1), 200);
    }

    function testTransferFrom() public {
        token.approve(user1, 100);

        vm.prank(user1);
        token.transferFrom(address(this), user2, 100);

        assertEq(token.balanceOf(user2), 100);
    }

    function testTransferFromFail() public {
        vm.expectRevert();

        vm.prank(user1);
        token.transferFrom(address(this), user2, 100);
    }

    function testBalanceUpdate() public {
        token.transfer(user1, 50);
        assertEq(token.balanceOf(address(this)), 950);
    }

    function testMultipleTransfers() public {
        token.transfer(user1, 100);
        token.transfer(user2, 200);

        assertEq(token.balanceOf(user1), 100);
        assertEq(token.balanceOf(user2), 200);
    }

    function testZeroTransfer() public {
        token.transfer(user1, 0);
        assertEq(token.balanceOf(user1), 0);
    }

    function testAllowanceDecrease() public {
        token.approve(user1, 100);

        vm.prank(user1);
        token.transferFrom(address(this), user2, 50);

        assertEq(token.allowance(address(this), user1), 50);
    }

    function testFuzz_Transfer(address to, uint amount) public {
        vm.assume(to != address(0));
        vm.assume(amount > 0 && amount <= token.balanceOf(address(this)));

        uint beforeBalance = token.balanceOf(to);

        token.transfer(to, amount);

        assertEq(token.balanceOf(to), beforeBalance + amount);
    }

    function invariant_TotalSupplyNeverChanges() public view {
        assertGe(token.totalSupply(), 1000);
    }

    function invariant_BalanceNeverExceedsTotalSupply() public view {
        uint total =
            token.balanceOf(address(this)) +
            token.balanceOf(user1) +
            token.balanceOf(user2);

        assertLe(total, token.totalSupply());
    }
}