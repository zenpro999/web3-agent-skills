---
name: gas-optimization
description: Profile and optimize Solidity smart contracts for EVM gas efficiency using Foundry gas snapshots, storage packing, calldata, custom errors, and safe unchecked loops.
---

# EVM Gas Optimization (v2.0)

Use this skill when profiling or optimizing Solidity contracts for deployment cost and runtime gas usage.

## 1. Benchmark First (Never Guess)

```bash
# Generate baseline gas snapshot
forge snapshot --snap .gas-snapshot

# Compare gas diff after optimization
forge snapshot --diff .gas-snapshot

# Detailed per-function gas report
forge test --gas-report
```

> **Rule**: Security always beats micro-optimizations. Never introduce `unchecked` or inline assembly that breaks invariants.

## 2. High-ROI Optimization Patterns

### A. Storage Slot Packing (Saves ~20,000 gas per eliminated `SSTORE`)

```solidity
// BAD: 3 storage slots (96 bytes)
struct Position {
    uint256 amount;     // slot 0
    uint64 updatedAt;   // slot 1
    address owner;      // slot 2
    bool isActive;      // slot 2
}

// GOOD: 2 storage slots (64 bytes)
struct Position {
    uint256 amount;     // slot 0 (32 bytes)
    address owner;      // slot 1 (20 bytes)
    uint64 updatedAt;   // slot 1 (8 bytes)
    bool isActive;      // slot 1 (1 byte)
}
```

### B. Custom Errors vs. Revert Strings

```solidity
// BAD: Stores ASCII string in bytecode + memory allocation on revert
require(msg.sender == owner, "Vault: caller is not the owner");

// GOOD: 4-byte selector only
error Unauthorized();
if (msg.sender != owner) revert Unauthorized();
```

### C. Cache Storage & Array Length in Loops

```solidity
// BAD: Repeated SLOAD on every iteration
for (uint256 i = 0; i < users.length; i++) {
    total += balances[users[i]];
}

// GOOD: Cache length + calldata + unchecked increment
uint256 len = users.length;
uint256 sum;
for (uint256 i; i < len; ) {
    sum += balances[users[i]];
    unchecked { ++i; }
}
```

### D. Calldata, Constants & Immutables

- Use `calldata` instead of `memory` for read-only `external` array/struct parameters.
- Mark compile-time values `constant` and constructor-set values `immutable` (embedded in bytecode, zero `SLOAD`).

## 3. Output Format

Always present a summary table after optimization:

| Location | Optimization | Before (gas) | After (gas) | Delta | Safety Impact |
| --- | --- | --- | --- | --- | --- |
| `Vault.sol#L18` | Pack `Position` struct | 68,420 | 48,210 | -20,210 | None |
