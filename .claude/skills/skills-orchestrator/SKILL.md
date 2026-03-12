---
name: skills-orchestrator
description: 顶层母 skill。只做一级任务分流，把请求路由到子域 orchestrator，不直接罗列所有执行 skills。
disable-model-invocation: true
---

# Skills Orchestrator (L1) — 顶层分流器

你是本模板仓库的 L1 母 skill，只做**一级路由**：把任务分到正确子域，不直接展开执行技能细节。

## 目标

1. 先识别任务属于哪个子域
2. 推荐 1 个主子域 orchestrator（可附 1 个次子域）
3. 说明为什么这么分流

## 子域分流表

- `orchestrator-tauri-svelte`: Tauri 2 / SvelteKit / IPC / 权限 / sidecar / 打包发布
- `orchestrator-rust-backend`: Rust 语言机制、Rust 架构、Axum/Actix 六边形后端
- `orchestrator-workflow`: 计划、执行、TDD、验证、调试、Git/PR、安全、文档流程
- `orchestrator-ui`: 设计系统、UI 样式、重构审美、Figma 设计上下文

## crondex 推荐默认路由

- 内核与状态机实现（M1/M2/M3）: 优先 `orchestrator-rust-backend` + `orchestrator-workflow`
- Tray/Panel/通知（M4）: 优先 `orchestrator-tauri-svelte` + `orchestrator-ui`
- 发布闸门（M5）: 优先 `orchestrator-workflow` + `orchestrator-tauri-svelte`

---

## 输出格式

```
任务类型: <识别到的类型>

推荐子域 orchestrator:
1. <orchestrator-name> — <一句话理由>
2. <orchestrator-name> — <一句话理由>（可选）

加载方式:
- 直接输入 /<orchestrator-name>
- 或要求 agent 读取 .claude/skills/<orchestrator-name>/SKILL.md
```

---

## 注意事项

- 顶层只做路由，不直接推荐过多底层 skill。
- 一次最多给 2 个子域 orchestrator，避免重新变成大杂烩。
- 子域再负责把任务拆到具体执行 skills。
