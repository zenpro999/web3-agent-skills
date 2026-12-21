---
name: solidity-security-audit
description: Perform a structured smart contract security audit on Solidity codebases, checking for reentrancy, access control, oracle manipulation, integer/precision issues, and upgradeability pitfalls.
---

# Solidity Security Audit

Use this skill when auditing Solidity smart contracts, reviewing pull requests that touch on-chain logic, or preparing a protocol for mainnet deployment.

## Audit Workflow

1. **Scope & Architecture Mapping**
   - Identify all in-scope contracts, inheritance trees, external dependencies, and upgradeability patterns (UUPS, Transparent, Beacon, Diamond).
   - Map privileged roles (`owner`, `admin`, `guardian`, `pauser`) and trust assumptions.
   - Trace value flows: where ETH/ERC-20/ERC-721 enters, mutates state, and exits.

2. **High-Impact Vulnerability Checklist**
   - **Reentrancy**: Check all external calls (`.call`, `safeTransfer`, ERC-777/ERC-1155 hooks, flash loans) for Checks-Effects-Interactions (CEI) violations and cross-function / read-only reentrancy.
   - **Access Control**: Verify every state-changing function has explicit role checks; check initializer protection (`_disableInitializers()`).
   - **Oracle & Price Manipulation**: Flag spot-price reliance (AMM reserves), missing staleness checks (`updatedAt`), sequencer uptime checks (L2s), and decimal mismatches.
   - **Accounting & Precision**: Check rounding direction (always round in favor of the protocol), division-before-multiplication, fee-on-transfer / rebasing tokens, and first-depositor inflation attacks (ERC-4626).
   - **Signature & Replay**: Verify EIP-712 domain separator, nonces, deadlines, `ecrecover` zero-address checks, and cross-chain replay protection.
   - **DoS & Gas Limits**: Flag unbounded loops over dynamic arrays, pull-vs-push ETH transfers, and block gas limit risks.

3. **Report Format**
   For each finding, output:
   - **Severity**: Critical / High / Medium / Low / Informational
   - **Location**: `Contract.sol#L10-L25`
   - **Root Cause**: Concise technical explanation
   - **Exploit Scenario**: Concrete step-by-step attack path
   - **Recommendation**: Minimal, drop-in code fix
