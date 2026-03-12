---
name: orchestrator-rust-backend
description: Rust 子域编排器。负责将 Rust 语言机制、领域建模、性能并发与 Axum/Actix 六边形后端任务导流到合适 skills。
disable-model-invocation: true
---

# Orchestrator (L2) — Rust Backend 子域

## 任务类型到执行 skill

- Rust 问题总入口: `rs-rust-router`
- 所有权/借用/可变性: `rs-m01-ownership` -> `rs-m02-resource` -> `rs-m03-mutability`
- 类型与零成本: `rs-m04-zero-cost` -> `rs-m05-type-driven`
- 错误处理与并发: `rs-m06-error-handling` + `rs-m07-concurrency` + `rs-m13-domain-error`
- 架构与领域: `rs-m09-domain` + `rs-m10-performance` + `rs-m11-ecosystem` + `rs-m12-lifecycle`
- Axum 路径: `hexagonal-axum`
- Actix 路径: `hexagonal-actix`
- SvelteKit+SurrealDB 六边形参考: `surealdb-sveltekit-hexagonal`

## crondex 默认策略

- M1-M3 的内核与模型任务，优先 Rust 技能链。
- 如果任务含“状态机/调度/存储一致性”，加推 `rs-m14-mental-model` 与 `rs-m15-anti-pattern`。

## 输出格式

```
推荐 skills:
1. <skill-name> — <一句话理由>
2. <skill-name> — <一句话理由>（可选）

加载方式:
- /<skill-name>
- 或读取 skills-pool/<skill-name>/SKILL.md
```
