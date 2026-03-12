# Claude Code + Tauri 2 + SvelteKit 模板基建

本仓库提供可复用的 agent 规则与技能引入结构, 以 Claude Code 为主线并兼容 OpenCode。
不包含业务代码或 M0 工程骨架。

## 内容
- `AGENTS.md` 项目级规则与边界
- `opencode.json` OpenCode 兼容配置
- `external/` 精简后的技能来源 submodule（仅保留装配脚本实际用到的来源）
- `skills-pool/` 你筛选后的浅层 skills 入口 (推荐软链接)
- `.claude/skills/skills-orchestrator` 分层母 skill（L1）
- `.claude/skills/orchestrator-*` 领域子编排器（L2）

## 当前原则
- 不追求收录最多来源，只保留“能直接进入 skills-pool 装配”的来源。
- 纯索引仓库、纯组件参考仓库不再默认引入，避免模板仓库过胖。
- UI 组件库与 Code Connect 按需在业务项目安装。

## 使用方式 (建议)
1. 在新项目中复制本模板
2. 选择需要的 skills 并放入 `skills-pool/`
3. 通过 L1/L2 母 skill 统一导流与选择

## 许可
上游仓库各自保留许可证, 本仓库仅提供结构化引入方式。
