---
name: solidity-security-audit
description: Perform a structured smart contract security audit on Solidity codebases, checking for reentrancy, access control, oracle manipulation, integer/precision issues, and upgradeability pitfalls, with automated Foundry/Slither commands and remediation patterns.
---

# Solidity Security Audit (v2.0)

Use this skill when auditing Solidity smart contracts, reviewing pull requests that touch on-chain logic, or preparing a protocol for mainnet deployment.

## 1. Automated Triage Commands

Run these before manual line-by-line review to surface low-hanging fruit immediately:

```bash
# Static analysis (Slither)
slither . --exclude-dependencies --filter-paths "test/|script/"

# Foundry test suite + fuzzing + invariant checks
forge test -vvv --fuzz-runs 1000

# Storage layout inspection for upgradeable contracts
forge inspect src/Vault.sol:Vault storage-layout --pretty
```

## 2. Architecture & Threat Modeling

- Map all in-scope contracts, inheritance trees, external dependencies, and proxy patterns (UUPS, Transparent, Beacon, Diamond).
- List every privileged role (`owner`, `admin`, `guardian`, `pauser`) and verify timelock / multisig assumptions.
- Trace all value flows: where ETH / ERC-20 / ERC-721 / ERC-4626 shares enter, mutate state, and exit.

## 3. High-Impact Vulnerability Checklist & Code Patterns

### A. Reentrancy (CEI Violation)

```solidity
// BAD: External call before state update
function withdraw(uint256 amount) external {
    require(balances[msg.sender] >= amount, "Insufficient");
    (bool ok, ) = msg.sender.call{value: amount}("");
    require(ok, "Transfer failed");
    balances[msg.sender] -= amount; // Reentrancy window
}

// GOOD: Checks-Effects-Interactions + ReentrancyGuard
function withdraw(uint256 amount) external nonReentrant {
    uint256 bal = balances[msg.sender];
    if (bal < amount) revert InsufficientBalance();
    balances[msg.sender] = bal - amount;
    (bool ok, ) = msg.sender.call{value: amount}("");
    if (!ok) revert TransferFailed();
}
```

### B. Oracle Staleness & L2 Sequencer Checks

```solidity
// BAD: Blindly trusting latestRoundData()
(, int256 price, , , ) = priceFeed.latestRoundData();

// GOOD: Validate freshness, bounds, and round completeness
(, int256 price, , uint256 updatedAt, ) = priceFeed.latestRoundData();
if (price <= 0) revert InvalidPrice();
if (block.timestamp - updatedAt > MAX_STALENESS) revert StalePrice();
```

### C. Access Control & Upgradeability

- Verify every state-changing admin function has explicit role checks (`onlyOwner` / `onlyRole`).
- Confirm implementation contracts call `_disableInitializers()` in the `constructor()`.
- Verify UUPS `_authorizeUpgrade` is strictly restricted.

### D. Accounting, Precision & Token Edge Cases

- Round **against** the user (in favor of the protocol) on mint/redeem/borrow/repay.
- Check for division-before-multiplication precision loss.
- Handle fee-on-transfer tokens (`balanceAfter - balanceBefore`), rebasing tokens, and ERC-4626 first-depositor inflation attacks (virtual shares/offset).

### E. Signature & Replay Protection

- Verify EIP-712 domain separator includes `chainId` and `verifyingContract`.
- Enforce per-user `nonces` and `deadline` expiry; reject `ecrecover(...) == address(0)`.

## 4. Audit Report Format

For each finding, output:

```markdown
### [H-01] Reentrancy in `Vault.withdraw`
- **Severity**: High
- **Location**: `src/Vault.sol#L42-L50`
- **Root Cause**: ETH transfer occurs before `balances[msg.sender]` is decremented.
- **Exploit Scenario**: Attacker deploys a contract with a `receive()` hook that re-enters `withdraw()` until the vault is drained.
- **Recommendation**: Apply Checks-Effects-Interactions and add `nonReentrant`.
```
