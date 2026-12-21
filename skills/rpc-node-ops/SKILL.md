---
name: rpc-node-ops
description: Diagnose, harden, and optimize Web3 RPC nodes, indexers, and blockchain DevOps infrastructure with ready-to-run diagnostic commands, Prometheus alerts, and security baselines.
---

# Web3 RPC Node & DevOps Operations (v2.0)

Use this skill when troubleshooting EVM/Solana/L2 nodes, configuring multi-provider RPC failover, or hardening blockchain production infrastructure.

## 1. Quick Health Diagnostics

```bash
# Check EVM sync status & latest block number
curl -s -X POST http://127.0.0.1:8545 \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"eth_syncing","params":[],"id":1}' | jq

# Check peer count (hex -> decimal)
curl -s -X POST http://127.0.0.1:8545 \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"net_peerCount","params":[],"id":1}' | jq -r '.result' | xargs printf "%d\n"

# Check NVMe disk IOPS / latency & free space
df -h /var/lib/geth && iostat -xz 1 3
```

## 2. Production Hardening Checklist

- **Traffic Isolation**: Split read-heavy (`eth_call`, `eth_getLogs`) from write (`eth_sendRawTransaction`) endpoints.
- **OOM Protection**: Cap `eth_getLogs` max block range (e.g. `<= 2,000` blocks) and response size at the RPC proxy/reverse-proxy layer.
- **Namespace Lockdown**: Never expose `admin`, `debug`, `personal`, or `miner` on public interfaces.
- **Engine API & Metrics**: Require JWT auth on Engine API (`:8551`) and restrict Prometheus metrics (`:6060`) to internal VPC / VPN.
- **Key Hygiene**: Store validator/relayer keys in KMS/HSM or remote signers (e.g. Web3Signer) — never in plaintext `.env` files.

## 3. Prometheus Alerting Baseline

```yaml
groups:
  - name: web3-node-alerts
    rules:
      - alert: NodeHeadStalled
        expr: increase(chain_head_block[2m]) == 0
        for: 2m
        labels:
          severity: critical
        annotations:
          summary: "Node {{ $labels.instance }} head block stalled for >2m"

      - alert: NodeLowPeers
        expr: p2p_peers < 5
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "Node {{ $labels.instance }} peer count below 5"

      - alert: NodeDiskNearlyFull
        expr: (node_filesystem_avail_bytes / node_filesystem_size_bytes) < 0.15
        for: 5m
        labels:
          severity: critical
        annotations:
          summary: "Disk space below 15% on {{ $labels.instance }}"
```
