---
name: fullstack-web3-review
description: Review end-to-end dApp architecture across frontend wallet UX, transaction lifecycle, backend indexing, and ABI/type safety.
---

# Full-Stack Web3 Architecture Review

Use this skill when building or reviewing a dApp spanning frontend (React/Next.js/wagmi/viem), backend APIs/indexers, and smart contracts.

## Review Checklist

1. **Wallet & Chain State**
   - Handle account switches, chain switches, and disconnected states gracefully.
   - Never assume the user is on the target chain; prompt network switching before signing.

2. **Transaction Lifecycle & UX**
   - Simulate transactions (`eth_call` / `simulateContract`) before prompting wallet signature to surface revert reasons early.
   - Handle pending, confirmed, replaced (speed-up/cancel), and failed states cleanly.
   - Avoid infinite ERC-20 approvals by default; prefer exact-amount or Permit2 when supported.

3. **Backend & Indexer Consistency**
   - Handle chain reorganizations (reorgs) with confirmation depth or rollback logic.
   - Make webhook/event handlers idempotent (keyed by `txHash + logIndex`).
   - Never trust client-supplied balances or signatures without server-side cryptographic verification (SIWE / EIP-4361).

4. **Type Safety**
   - Generate typed contract hooks/ABIs directly from Foundry/Hardhat artifacts so frontend and contracts never drift.
