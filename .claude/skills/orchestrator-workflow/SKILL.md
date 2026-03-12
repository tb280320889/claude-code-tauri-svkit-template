---
name: orchestrator-workflow
description: 工程流程子域编排器。负责计划、执行、测试、验证、调试、安全、PR/Git 以及文档规范任务导流。
disable-model-invocation: true
---

# Orchestrator (L2) — Workflow 子域

## 任务类型到执行 skill

- 需求/计划: `brainstorming` -> `writing-plans`
- 执行计划: `executing-plans` -> `subagent-driven-development`
- TDD: `test-driven-development` + `tdd-workflow`
- 验证收口: `verification-before-completion` + `verification-loop`
- 调试: `systematic-debugging`
- 代码审查: `requesting-code-review` -> `receiving-code-review`
- Git/PR 流程: `pv-github-workflow` + `pv-pr-review-merge` + `pv-stacked-prs`
- 安全: `security-review` + `security-scan`
- 文档: `pv-documentation-patterns`

## 输出格式

```
推荐 skills:
1. <skill-name> — <一句话理由>
2. <skill-name> — <一句话理由>（可选）

加载方式:
- /<skill-name>
- 或读取 skills-pool/<skill-name>/SKILL.md
```
