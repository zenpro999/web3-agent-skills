---
name: fullstack-web3-review
description: Review end-to-end dApp architecture across frontend wallet UX (wagmi/viem), transaction simulation, reorg-safe backend indexing, SIWE auth, and ABI type safety.
---

# Full-Stack Web3 Architecture Review (v2.0)

Use this skill when building or reviewing a dApp spanning frontend (React/Next.js/wagmi/viem), backend APIs/indexers, and smart contracts.

## 1. Frontend Wallet & Transaction Lifecycle

### Simulate Before Signing (viem / wagmi)

```ts
// GOOD: Simulate first to catch reverts and estimate gas before opening wallet popup
const { request } = await publicClient.simulateContract({
  address: VAULT_ADDRESS,
  abi: vaultAbi,
  functionName: "deposit",
  args: [amount],
  account: userAddress,
});
const txHash = await walletClient.writeContract(request);
const receipt = await publicClient.waitForTransactionReceipt({ hash: txHash });
```

- **Chain & Account Switches**: Never assume the user is on the target chain; prompt `switchChain` before sending transactions.
- **Token Approvals**: Avoid infinite `MAX_UINT256` approvals by default; prefer exact-amount approvals or Permit2.
- **UX States**: Explicitly model `idle -> simulating -> awaiting_signature -> pending -> confirmed | replaced | failed`.

## 2. Backend & Indexer Integrity

- **Idempotent Event Processing**: Use a composite unique key `(chain_id, tx_hash, log_index)` in PostgreSQL/DB so replayed webhooks or re-indexed blocks never double-credit users.
- **Reorg Handling**: Wait for N confirmation blocks for high-value actions, or store `block_hash` and roll back orphaned blocks when `parentHash` mismatches.
- **Authentication (SIWE / EIP-4361)**: Never trust a `walletAddress` sent in a JSON body. Verify an EIP-4361 signed message with a server-issued one-time `nonce` and issue an HttpOnly session cookie / JWT.

## 3. End-to-End ABI Type Safety

Generate typed contract hooks/ABIs directly from Foundry/Hardhat build outputs so frontend and contracts never drift:

```bash
# Example using @wagmi/cli
npx wagmi generate
```

## 4. Review Output Format

Group findings by layer (**Frontend UX**, **Wallet Security**, **Backend/Indexer**, **Type Safety**) with concrete file paths and drop-in fixes.
