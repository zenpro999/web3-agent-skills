<div align="center">

# ⚡ web3-agent-skills

**Production-grade AI Agent Skills for Web3, Smart Contracts, Full-Stack dApps & DevOps.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/Version-v2.0-emerald.svg)](#skill-catalog)
[![Skills](https://img.shields.io/badge/Skills-4-blueviolet.svg)](#skill-catalog)
[![Works With](https://img.shields.io/badge/Agents-Claude%20Code%20%7C%20Cursor%20%7C%20Codex%20%7C%20Antigravity-black.svg)](#quick-install)

English | [简体中文](./README.zh-CN.md)

</div>

---

## Why This Repo?

Generic AI coding prompts miss the high-stakes realities of Web3 and production infrastructure: **reentrancy, oracle manipulation, chain reorgs, RPC OOMs, and leaked keys**.

`web3-agent-skills` packages battle-tested engineering checklists and workflows into composable `SKILL.md` modules that plug directly into your AI coding agent.

```mermaid
flowchart LR
    A[Your AI Coding Agent] --> B[web3-agent-skills]
    B --> C[solidity-security-audit]
    B --> D[gas-optimization]
    B --> E[rpc-node-ops]
    B --> F[fullstack-web3-review]
```

---

## Quick Install

Install all skills in one command:

```bash
curl -fsSL https://raw.githubusercontent.com/zenpro999/web3-agent-skills/main/install.sh | bash
```

Or install into a specific agent's skill directory:

```bash
# Antigravity / Claude Code / Codex / Custom directory
curl -fsSL https://raw.githubusercontent.com/zenpro999/web3-agent-skills/main/install.sh | bash -s -- ~/.claude/skills
```

---

## Skill Catalog

| Skill | Focus | Best Used For |
| --- | --- | --- |
| [`solidity-security-audit`](./skills/solidity-security-audit/SKILL.md) | Smart Contract Security | Pre-audit reviews, PR checks, reentrancy/oracle/access-control sweeps |
| [`gas-optimization`](./skills/gas-optimization/SKILL.md) | EVM Gas Efficiency | Storage packing, calldata optimization, custom errors, Foundry benchmarks |
| [`rpc-node-ops`](./skills/rpc-node-ops/SKILL.md) | Web3 DevOps & Nodes | RPC failover, sync lag diagnosis, key hygiene, Prometheus alerts |
| [`fullstack-web3-review`](./skills/fullstack-web3-review/SKILL.md) | End-to-End dApp | Wallet UX, tx simulation, reorg-safe indexers, ABI type safety |

---

## Contributing

PRs for new Web3, Solana/Move/EVM, ZK, or DevOps skills are very welcome!
Keep each skill concise, actionable, and grounded in real production experience.

---

## License

[MIT](./LICENSE) © [Zen](https://github.com/zenpro999)
