# AGENTS.md

本仓库是 Claude Code 优先、OpenCode 兼容的 Tauri 2 + SvelteKit 2 模板基建仓库。
仅提供 agent 规则与技能引入结构，不包含业务代码或 M0 工程骨架。

## 项目定位
- 目标: 为任意 Tauri 2 + SvelteKit 2 项目提供可复用的 AGENTS.md + skills 基建。
- 优先级: Claude Code 生态优先, OpenCode 兼容。

## 不可违反的架构规则
- 前端必须使用 `@sveltejs/adapter-static`。
- 运行期按 SPA 思路实现, 避免 SSR/SSG 假设。
- `tauri.conf.json` 的 `build.frontendDist` 指向 `build/`。
- 需要在根 `+layout.ts` 中设置 `export const ssr = false` 以避免浏览器 API 不可用。
- 前端访问原生能力只能通过 typed IPC wrapper。
- Rust 命令返回结构化结果, 不使用 ad-hoc 字符串协议。

## 目录约定 (模板占位, 使用时替换)
- `src/` 前端
- `src/lib/tauri/` 前端 IPC 封装
- `src-tauri/src/` Tauri 后端
- `src-tauri/capabilities/` 权限能力
- `e2e/` 端到端测试

## 命令前置 (占位)
- 安装依赖: `<package-manager> install`
- 前端检查: `<package-manager> run check`
- 前端 lint: `<package-manager> run lint`
- 前端测试: `<package-manager> run test`
- Rust lint: `cargo clippy --all-targets --all-features -- -D warnings`
- Rust 测试: `cargo test`

## Skills 策略
- 本仓库采用 submodule 引入外部 skills, 不重写上游内容。
- `external/` 保存完整上游仓库。
- `skills-pool/` 仅放你筛选后的浅层 skills 聚合入口 (建议软链接)。
- 母 skill `skills-orchestrator` 只负责选择和导流, 不替代具体技能。

## Always / Ask first / Never
Always:
- 修改 IPC 合同时同步更新 Rust / TS wrapper 与测试。
- 先阅读现有 wrapper 与 patterns 再新增。

Ask first:
- 修改 capabilities / permissions。
- 修改打包/签名/发布配置。
- 增加 sidecar 或后台服务。

Never:
- 绕过 Tauri 权限与 capability 边界。
- 明文写入 secrets/tokens/signing key。
- 引入 server-only/SSR 假设到桌面运行时。

## 外部参考与懒加载
- 详细技能索引见 `skills/README.md`。
- 外部规则只在需要时读取, 避免上下文膨胀。
