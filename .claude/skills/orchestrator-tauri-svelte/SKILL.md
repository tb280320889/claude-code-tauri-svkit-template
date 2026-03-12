---
name: orchestrator-tauri-svelte
description: Tauri 2 + SvelteKit 子域编排器。负责把桌面壳、IPC、权限、安全、sidecar、打包发布类任务导流到具体执行 skill。
disable-model-invocation: true
---

# Orchestrator (L2) — Tauri/Svelte 子域

## 任务类型到执行 skill

- IPC/前后端通信: `tauri-ipc` -> `tauri-calling-rust` -> `tauri-calling-frontend`
- 权限/安全/capability: `tauri-permissions` -> `tauri-capabilities` -> `tauri-csp`
- 事件与前端桥接: `tauri-frontend-events` + `tauri-frontend-js` / `tauri-frontend-rust`
- Tauri+SvelteKit 跨栈: `tauri-svelte-dev` -> `tauri-desktop` -> `tauri-architecture`
- SvelteKit 端: `svelte5-sveltekit` + `sveltekit-svelte5-tailwind`
- sidecar: `tauri-sidecar` / `tauri-nodejs-sidecar` + `tauri-app-resources`
- 打包发布: `tauri-code-signing` -> `tauri-*-distribution` -> `tauri-pipeline-github`

## 输出格式

```
推荐 skills:
1. <skill-name> — <一句话理由>
2. <skill-name> — <一句话理由>（可选）

加载方式:
- /<skill-name>
- 或读取 skills-pool/<skill-name>/SKILL.md
```
