---
name: orchestrator-ui
description: UI/设计子域编排器。负责设计系统、样式实现、审美重构与 Figma 设计上下文相关任务导流。
disable-model-invocation: true
---

# Orchestrator (L2) — UI 子域

## 任务类型到执行 skill

- 设计系统与规则: `uupm-ui-ux-pro-max` -> `uupm-design-system` -> `uupm-design`
- UI 样式落地: `uupm-ui-styling`
- 审美增强: `taste-skill`
- 现有页面重构: `redesign-skill`
- 防占位输出: `output-skill`

## Figma 上下文

- 先用 MCP 拉取设计上下文，再映射到 `uupm-design-system` 与 `uupm-ui-styling`。

## 输出格式

```
推荐 skills:
1. <skill-name> — <一句话理由>
2. <skill-name> — <一句话理由>（可选）

加载方式:
- /<skill-name>
- 或读取 skills-pool/<skill-name>/SKILL.md
```
