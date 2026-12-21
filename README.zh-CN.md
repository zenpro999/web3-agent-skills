<div align="center">

# ⚡ web3-agent-skills

**面向 Web3、智能合约、全栈 dApp 与 DevOps 的生产级 AI Agent Skills 合集。**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/Version-v2.0-emerald.svg)](#技能列表)
[![Skills](https://img.shields.io/badge/Skills-4-blueviolet.svg)](#技能列表)
[![Works With](https://img.shields.io/badge/Agents-Claude%20Code%20%7C%20Cursor%20%7C%20Codex%20%7C%20Antigravity-black.svg)](#一行命令安装)

[English](./README.md) | 简体中文

</div>

---

## 为什么做这个仓库？

通用的 AI 编程提示词往往忽略了 Web3 与生产运维的高危细节：**重入攻击、预言机操纵、链重组（Reorg）、RPC 节点 OOM 与密钥泄露**。

`web3-agent-skills` 将实战验证过的工程检查清单与工作流沉淀为标准、可组合的 `SKILL.md` 模块，直接接入你的 AI 编程代理（Claude Code、Cursor、Codex、Antigravity 等）。

```mermaid
flowchart LR
    A[AI 编程代理] --> B[web3-agent-skills]
    B --> C[solidity-security-audit]
    B --> D[gas-optimization]
    B --> E[rpc-node-ops]
    B --> F[fullstack-web3-review]
```

---

## 一行命令安装

```bash
curl -fsSL https://raw.githubusercontent.com/zenpro999/web3-agent-skills/main/install.sh | bash
```

也可以指定安装到任意 Agent 的技能目录：

```bash
curl -fsSL https://raw.githubusercontent.com/zenpro999/web3-agent-skills/main/install.sh | bash -s -- ~/.claude/skills
```

---

## 技能列表

| Skill | 领域 | 适用场景 |
| --- | --- | --- |
| [`solidity-security-audit`](./skills/solidity-security-audit/SKILL.md) | 智能合约安全审计 | 上线前自查、PR 审查、重入/权限/预言机/精度漏洞排查 |
| [`gas-optimization`](./skills/gas-optimization/SKILL.md) | EVM Gas 优化 | 存储槽打包、calldata 优化、Custom Errors、Foundry 基准对比 |
| [`rpc-node-ops`](./skills/rpc-node-ops/SKILL.md) | Web3 节点与运维 | RPC 故障切换、同步延迟排查、密钥安全、监控告警基线 |
| [`fullstack-web3-review`](./skills/fullstack-web3-review/SKILL.md) | 全栈 dApp 架构审查 | 钱包交互、交易预模拟、抗 Reorg 索引器、ABI 类型安全 |

---

## 欢迎贡献

欢迎提交 PR，一起补充更多 EVM / Solana / Move / ZK / 云原生运维方向的实战 Skills！

---

## 开源协议

[MIT](./LICENSE) © [Zen](https://github.com/zenpro999)
