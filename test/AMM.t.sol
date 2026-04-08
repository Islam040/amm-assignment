// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/AMM.sol";
import "../src/Counter.sol";

contract AMMTest is Test {
    MyToken tokenA;
    MyToken tokenB;
    AMM amm;

    address user = address(1);

    function setUp() public {
        tokenA = new MyToken();
        tokenB = new MyToken();

        amm = new AMM(address(tokenA), address(tokenB));

        tokenA.mint(user, 1000);
        tokenB.mint(user, 1000);

        vm.startPrank(user);

        tokenA.approve(address(amm), 1000);
        tokenB.approve(address(amm), 1000);

        vm.stopPrank();
    }

    function testAddLiquidity() public {
        vm.prank(user);
        amm.addLiquidity(500, 500);

        assertEq(amm.reserveA(), 500);
        assertEq(amm.reserveB(), 500);
    }

    function testSwap() public {
        vm.startPrank(user);

        amm.addLiquidity(500, 500);

        amm.swapAforB(100, 1);

        assertGt(tokenB.balanceOf(user), 0);

        vm.stopPrank();
    }

    function testSwapBforA() public {
        vm.startPrank(user);

        amm.addLiquidity(500, 500);

        amm.swapBforA(100, 1);

        assertGt(tokenA.balanceOf(user), 0);

        vm.stopPrank();
    }

    function testPriceCalculation() public view {
        uint price = amm.getPrice(100, 500, 500);

        assertGt(price, 0);
    }

    function testRemoveLiquidity() public {
        vm.startPrank(user);

        amm.addLiquidity(500, 500);
        amm.removeLiquidity(500);

        assertEq(amm.reserveA(), 0);
        assertEq(amm.reserveB(), 0);

        vm.stopPrank();
    }
}