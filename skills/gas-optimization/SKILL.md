---
name: gas-optimization
description: Analyze and optimize Solidity smart contracts for EVM gas efficiency without sacrificing readability or security.
---

# EVM Gas Optimization

Use this skill when profiling or optimizing Solidity contracts for deployment cost and runtime gas usage.

## Rules of Engagement

- **Security first**: Never introduce unchecked math or assembly that compromises invariants.
- **Measure before and after**: Always benchmark with `forge test --gas-report` or `forge snapshot`.

## Optimization Checklist

1. **Storage Layout & Packing**
   - Pack state variables smaller than 32 bytes (`uint128`, `uint64`, `address`, `bool`) into contiguous slots.
   - Cache storage reads in memory inside loops (`SSTORE` / `SLOAD` avoidance).
   - Use `constant` and `immutable` for values known at compile or deploy time.

2. **Calldata & Memory**
   - Use `calldata` instead of `memory` for read-only external function array/struct parameters.
   - Avoid unnecessary memory copies when passing structs to internal helpers.

3. **Custom Errors & Revert Strings**
   - Replace `require(cond, "long string")` with `custom errors` (`error Unauthorized();`).

4. **Loops & Arithmetic**
   - Cache array `.length` outside loops.
   - Use `unchecked { ++i; }` for bounded loop counters where overflow is impossible.
   - Prefer `!= 0` over `> 0` for unsigned integers in hot paths.

5. **Output Format**
   Present a table comparing **Location**, **Optimization**, **Estimated Gas Saved**, and **Safety Impact**.
