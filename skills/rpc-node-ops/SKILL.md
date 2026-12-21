---
name: rpc-node-ops
description: Diagnose, harden, and optimize Web3 RPC nodes, indexers, and blockchain DevOps infrastructure (Docker, Kubernetes, Prometheus, CI/CD).
---

# Web3 RPC Node & DevOps Operations

Use this skill when troubleshooting EVM/Solana/L2 nodes, setting up RPC failover, or hardening blockchain production infrastructure.

## Diagnostic Workflow

1. **Sync & Peer Health**
   - Check block height lag against canonical chain head.
   - Inspect peer count, P2P port reachability (TCP/UDP), and disk IOPS / NVMe latency.
   - Verify pruning mode and state trie growth rate.

2. **RPC Reliability & Rate Limiting**
   - Separate read-heavy (`eth_call`, `eth_getLogs`) from write (`eth_sendRawTransaction`) traffic.
   - Configure multi-provider failover with health checks and automatic circuit breaking.
   - Cap `eth_getLogs` block ranges and response payload sizes to prevent OOM kills.

3. **Security & Key Hygiene**
   - Never expose `admin`, `debug`, or `personal` RPC namespaces to public interfaces.
   - Enforce TLS, IP allowlists, or JWT auth on Engine API (`8551`) and metrics ports.
   - Keep validator/relayer private keys in KMS/HSM or hardware signers, never in `.env` files committed to Git.

4. **Observability Baseline**
   - Track: `block_lag_seconds`, `rpc_error_rate`, `p99_latency_ms`, `disk_free_percent`, `peer_count`.
   - Alert on stalled head (> 3x block time) and disk utilization > 80%.
