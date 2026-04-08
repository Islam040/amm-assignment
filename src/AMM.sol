// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract AMM {
    address public tokenA;
    address public tokenB;

    uint public reserveA;
    uint public reserveB;

    constructor(address _tokenA, address _tokenB) {
        tokenA = _tokenA;
        tokenB = _tokenB;
    }

    function addLiquidity(uint amountA, uint amountB) public {
        reserveA += amountA;
        reserveB += amountB;
    }

    function removeLiquidity(uint amount) public {
        require(reserveA >= amount, "not enough A");
        require(reserveB >= amount, "not enough B");

        reserveA -= amount;
        reserveB -= amount;
    }

    function getPrice(uint amountIn, uint reserveIn, uint reserveOut) public pure returns (uint) {
        require(amountIn > 0, "invalid");
        require(reserveIn > 0 && reserveOut > 0, "no liquidity");
        return (amountIn * reserveOut) / (reserveIn + amountIn);
    }

    function swapAforB(uint amountIn, uint minAmountOut) public {
        uint amountOut = getPrice(amountIn, reserveA, reserveB);
        require(amountOut >= minAmountOut, "slippage");
        require(reserveB >= amountOut, "liquidity");

        reserveA += amountIn;
        reserveB -= amountOut;
    }

    function swapBforA(uint amountIn, uint minAmountOut) public {
        uint amountOut = getPrice(amountIn, reserveB, reserveA);
        require(amountOut >= minAmountOut, "slippage");
        require(reserveA >= amountOut, "liquidity");

        reserveB += amountIn;
        reserveA -= amountOut;
    }
}