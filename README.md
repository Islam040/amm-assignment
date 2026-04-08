# AMM Project (Foundry)

This project implements a simplified Automated Market Maker (AMM) similar to Uniswap, along with a custom ERC20 token and LP token system.

---

## Features

### ERC20 Token (MyToken)
- Mint / transfer / approve / transferFrom
- Full test coverage
- Invariants:
  - Total supply consistency
  - Balance never exceeds total supply

### AMM (Automated Market Maker)
- Add liquidity
- Remove liquidity
- Swap A → B
- Swap B → A
- Constant product formula:  
  ```
  x * y = k
  ```

### LP Token
- Minted when liquidity is added
- Burned when liquidity is removed
- Tracks user share in the pool

## Example Usage

1. Deploy the token and AMM contracts
2. Add liquidity (for example 1000 TokenA and 1000 TokenB)
3. Perform a swap (for example swap 100 TokenA to TokenB)
4. Remove liquidity and receive tokens back proportionally

## Pricing Formula

The swap output is calculated using a constant product formula:

amountOut = (amountIn * reserveOut) / (reserveIn + amountIn)

## Known Issues

- In an earlier version, the mint function was not restricted and allowed any address to increase the total supply
- This was fixed by limiting mint access to the contract owner
- The AMM does not use an oracle, so prices can be affected by large trades

---

## Tech Stack

- Solidity (0.8.33)
- Foundry (Forge, Cast, Anvil)
- Invariant testing (fuzzing)

---

## Project Structure

```
src/
 ├── AMM.sol
 ├── Counter.sol (MyToken)
 └── LPToken.sol

test/
 ├── AMM.t.sol
 └── Counter.t.sol
```

---

## Testing

Run all tests:

```
forge test -vv
```

Includes:
- Unit tests
- Fuzz tests
- Invariant tests

---

## Security Considerations

- Input validation (`require`)
- Slippage protection (`minAmountOut`)
- Liquidity checks before swaps
- No overflow (Solidity 0.8+)
- Invariants ensure:
  - Total supply correctness
  - Balances never exceed supply

---

## Gas Optimization

- Minimal storage writes
- Efficient arithmetic
- Avoid unnecessary state updates

---

## Run Locally

Start local node:

```
anvil
```

Deploy contracts:

```
forge script script/Counter.s.sol --rpc-url http://localhost:8545 --private-key <PRIVATE_KEY>
```

---

## References

- https://book.getfoundry.sh/
- Uniswap v2 whitepaper

---

## Status

✔ All tests passing  
✔ Invariants passing  
✔ Ready for submission