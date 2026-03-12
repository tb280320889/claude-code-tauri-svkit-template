# Skills 索引与引入说明

本仓库通过 git submodule 引入多个上游技能仓库，不重写技能内容本体。

> **当前状态**：第三轮筛选已完成。最终保留 **120 个 skills**，排除 20 个（第二轮 6 个 + 第三轮 14 个）。
> **减肥策略**：仓库仅保留“装配脚本实际使用”的 skills 来源，移除纯索引/纯参考类 submodule。
> 组件库参考（bits-ui / shadcn-svelte / skeleton / konsta-ui / figma-code-connect）不含 skill，不计入总数。

## Submodule 来源

| 目录 | 上游仓库 | 说明 |
|---|---|---|
| `external/claude-code-tauri-skills` | dchuk/claude-code-tauri-skills | Tauri v2 专项 39 个 |
| `external/claude-code-skills` | kaykay0201/claude-code-skills | SvelteKit/Tauri 整合 |
| `external/capax` | hipotures/capax | Tauri+SvelteKit+sidecar |
| `external/sveltekit-svelte5-tailwind-skill` | claude-skills/sveltekit-svelte5-tailwind-skill | SvelteKit 体系化文档 |
| `external/superpowers` | obra/superpowers | 完整开发流程 skills |
| `external/everything-claude-code` | affaan-m/everything-claude-code | ECC 综合 skills 体系 |
| `external/pvliesdonk-agents-md` | pvliesdonk/agents.md | 工作流补充 skills |
| `external/rust-skills` | ZhangHanDong/rust-skills | Rust 三层认知框架（31 skills） |
| `external/taste-skill` | Leonxlnx/taste-skill | UI 审美 skills（3 个） |
| `external/ui-ux-pro-max-skill` | nextlevelbuilder/ui-ux-pro-max-skill | 设计 intelligence（7 个 skills） |

## 领域分组（使用视角）

> 不按来源仓库看，而按任务领域来选 skill：

1. **桌面运行时域**：Tauri 配置/权限/IPC/sidecar/发布 + SvelteKit 桥接
2. **Rust 能力域**：Rust 语言机制、架构决策、Axum/Actix 六边形后端
3. **工程流程域**：计划、执行、TDD、调试、验证、安全、发布、PR
4. **协作治理域**：GitHub 流程、stacked PR、文档规范、可观测性
5. **UI 设计域**：设计系统、样式实现、审美重构

## 安全提示

- 所有 skills 来自公开开源仓库，已有月级以上维护历史。
- 带脚本的 skill 使用前仍需人工确认。
- `awesome-agent-skills` / `agentskills` 仅作参考，不作为本地 skill 加载。

---

## 第一组：Tauri 2 专项（39 个）

来源：`external/claude-code-tauri-skills/tauri/`（全部保留）

| Skill | 路径 | 说明 |
|---|---|---|
| tauri-architecture | `tauri/tauri-architecture/` | 架构概述 |
| tauri-project-setup | `tauri/tauri-project-setup/` | 项目初始化 |
| tauri-configuration | `tauri/tauri-configuration/` | tauri.conf.json 配置 |
| tauri-process-model | `tauri/tauri-process-model/` | 主进程/WebView 模型 |
| tauri-ipc | `tauri/tauri-ipc/` | IPC 核心 |
| tauri-calling-rust | `tauri/tauri-calling-rust/` | 前端调用 Rust |
| tauri-calling-frontend | `tauri/tauri-calling-frontend/` | Rust 触发前端 |
| tauri-frontend-js | `tauri/tauri-frontend-js/` | JS API 接口 |
| tauri-frontend-rust | `tauri/tauri-frontend-rust/` | Rust command 实现 |
| tauri-frontend-events | `tauri/tauri-frontend-events/` | 前端事件监听 |
| tauri-permissions | `tauri/tauri-permissions/` | 权限系统 |
| tauri-capabilities | `tauri/tauri-capabilities/` | Capability 配置 |
| tauri-plugin-permissions | `tauri/tauri-plugin-permissions/` | 插件权限 |
| tauri-runtime-authority | `tauri/tauri-runtime-authority/` | 运行时权限 |
| tauri-scope | `tauri/tauri-scope/` | Command scope |
| tauri-csp | `tauri/tauri-csp/` | Content Security Policy |
| tauri-http-headers | `tauri/tauri-http-headers/` | HTTP 安全头 |
| tauri-ecosystem-security | `tauri/tauri-ecosystem-security/` | 生态安全 |
| tauri-lifecycle-security | `tauri/tauri-lifecycle-security/` | 生命周期安全 |
| tauri-sidecar | `tauri/tauri-sidecar/` | Sidecar 嵌入 |
| tauri-nodejs-sidecar | `tauri/tauri-nodejs-sidecar/` | Node.js sidecar |
| tauri-plugins | `tauri/tauri-plugins/` | 插件系统 |
| tauri-app-resources | `tauri/tauri-app-resources/` | 资源嵌入 |
| tauri-debugging | `tauri/tauri-debugging/` | 调试方法 |
| tauri-testing | `tauri/tauri-testing/` | 测试策略 |
| tauri-binary-size | `tauri/tauri-binary-size/` | 体积优化 |
| tauri-window-customization | `tauri/tauri-window-customization/` | 窗口定制 |
| tauri-system-tray | `tauri/tauri-system-tray/` | 系统托盘 |
| tauri-splashscreen | `tauri/tauri-splashscreen/` | 启动屏 |
| tauri-migration | `tauri/tauri-migration/` | v1→v2 迁移 |
| tauri-updating-dependencies | `tauri/tauri-updating-dependencies/` | 依赖更新 |
| tauri-code-signing | `tauri/tauri-code-signing/` | 代码签名 |
| tauri-macos-distribution | `tauri/tauri-macos-distribution/` | macOS 发布 |
| tauri-windows-distribution | `tauri/tauri-windows-distribution/` | Windows 发布 |
| tauri-linux-packaging | `tauri/tauri-linux-packaging/` | Linux 打包 |
| tauri-ios-distribution | `tauri/tauri-ios-distribution/` | iOS 发布 |
| tauri-android-distribution | `tauri/tauri-android-distribution/` | Android 发布 |
| tauri-pipeline-github | `tauri/tauri-pipeline-github/` | GitHub Actions 发布流 |
| tauri-crabnebula | `tauri/tauri-crabnebula/` | CrabNebula 发布 |

---

## 第二组：SvelteKit / Svelte 5 专项（5 个）

| Skill | 来源仓库 | 路径 | 说明 |
|---|---|---|---|
| svelte5-sveltekit | `claude-code-skills` | `svelte5-sveltekit/` | Svelte5 + SvelteKit 全面指南 |
| sveltekit-svelte5-tailwind | `sveltekit-svelte5-tailwind-skill` | `./` | SvelteKit+Svelte5+Tailwind 24份指南 |
| tauri-svelte-dev | `capax` | `skills/tauri-svelte-dev/` | Tauri+SvelteKit+Python sidecar 跨栈集成 |
| tauri-desktop | `claude-code-skills` | `tauri-desktop/` | Tauri 桌面开发整合 |
| surealdb-sveltekit-hexagonal | `claude-code-skills` | `surealdb-sveltekit-hexagonal/` | SvelteKit 六边形架构参考 |

> **注意**：`tauri-svelte-dev` 的 SKILL.md 在上游仓库的 zip 包内（`tauri-svelte-dev.zip`），link-skills 脚本会自动解压。

---

## 第三组：工程流程域（14 个）

来源：`external/superpowers/skills/`（全部保留）

| Skill | 说明 |
|---|---|
| brainstorming | 需求探索与设计精炼 |
| writing-plans | 生成可执行实现计划 |
| executing-plans | 批次执行（带 checkpoint）|
| subagent-driven-development | 子 agent 驱动 + 两阶段审查 |
| test-driven-development | RED-GREEN-REFACTOR 强制 TDD |
| systematic-debugging | 四阶段根因调试 |
| verification-before-completion | 完成前验证 |
| requesting-code-review | 代码审查前置清单 |
| receiving-code-review | 审查反馈处理 |
| dispatching-parallel-agents | 并发子 agent |
| using-git-worktrees | git worktree 并行开发 |
| finishing-a-development-branch | 分支合并/PR 决策 |
| writing-skills | 如何编写高质量 skill |
| using-superpowers | superpowers 体系介绍 |

---

## 第四组：工程质量与安全域（18 个）

来源：`external/everything-claude-code/skills/`

| Skill | 说明 |
|---|---|
| tdd-workflow | TDD 工作流（80%+ 覆盖率 + 用户旅程驱动） |
| verification-loop | 构建/测试/lint/安全验证循环（6 阶段） |
| security-review | 安全审查清单（审代码） |
| security-scan | AgentShield 安全扫描（审 agent 配置） |
| search-first | 先研究再编码 |
| coding-standards | 通用编码标准 |
| frontend-patterns | 前端模式参考 |
| e2e-testing | Playwright E2E |
| deployment-patterns | CI/CD 发布模式 |
| docker-patterns | Docker/Compose |
| database-migrations | 数据库迁移 |
| api-design | REST API 设计 |
| postgres-patterns | PostgreSQL 优化 |
| iterative-retrieval | 子 agent 渐进上下文 |
| strategic-compact | 上下文压缩策略 |
| continuous-learning-v2 | 直觉式学习系统（v2.1，含项目隔离） |
| eval-harness | Eval 驱动开发 |
| cost-aware-llm-pipeline | LLM 成本优化 |

> **排除**：`continuous-learning`（v1 被 v2 完全取代）、`golang-patterns`（Go 模式与 Rust+TS 栈不匹配）

---

## 第五组：多 Agent 编排域（2 个）

| Skill | 来源仓库 | 路径 | 说明 |
|---|---|---|---|
| orchestrating-team-agents | `claude-code-skills` | `orchestrating-team-agents/` | 团队 agent 编排 |
| executing-with-team-agents | `claude-code-skills` | `executing-with-team-agents/` | 团队 agent 执行 |

---

## 第六组：协作治理域（9 个）

来源：`external/pvliesdonk-agents-md/`（pv- 前缀避免命名冲突；大部分来自 `claude-skills/`，`deliberation` 来自 `skills/`）

| Skill | skills-pool 名 | 说明 |
|---|---|---|
| github-workflow | `pv-github-workflow` | GitHub PR/issue 工作流 |
| pr-review-merge | `pv-pr-review-merge` | PR review + merge |
| stacked-prs | `pv-stacked-prs` | Stacked PRs |
| release-flow | `pv-release-flow` | 发布流程 |
| deliberation | `pv-deliberation` | 决策推理辅助 |
| dual-model-strategy | `pv-dual-model-strategy` | 双模型策略 |
| issue-writing | `pv-issue-writing` | Issue 写作 |
| documentation-patterns | `pv-documentation-patterns` | 文档规范（ADR/API/changelog） |
| observability-patterns | `pv-observability-patterns` | 可观测性 |

> **排除**：`testing-patterns`（Python/pytest 专属，与本栈 Vitest/Playwright 不匹配）

---

## 第七组：UI 设计域（7 个）

### taste-skill（3 个，来自 `external/taste-skill/`）

| Skill | skills-pool 名 | 说明 |
|---|---|---|
| design-taste-frontend | `taste-skill` | 审美主技能：布局/排版/颜色/间距/动效（可调 3 个旋钮）|
| redesign-existing-projects | `redesign-skill` | 现有项目 UI 审查与修复 |
| full-output-enforcement | `output-skill` | 防止 agent 写半截代码/占位注释 |

### ui-ux-pro-max（4 个，来自 `external/ui-ux-pro-max-skill/.claude/skills/`）

| Skill | skills-pool 名 | 说明 |
|---|---|---|
| ui-ux-pro-max | `uupm-ui-ux-pro-max` | 核心：50+ 种 UI 风格 + 161 条推理规则 + 设计系统生成 |
| ckm:design-system | `uupm-design-system` | Design token 三层架构 + 组件规范 |
| ckm:ui-styling | `uupm-ui-styling` | shadcn/ui + Tailwind + Canvas 视觉设计 |
| design | `uupm-design` | 设计实现指南 |

> **排除**：`brand`（品牌一致性，关联度低）、`slides`（幻灯片，非核心开发）、`banner-design`（横幅设计，非核心开发）

### UI 参考策略（减肥后）

- 本模板不再内置 UI 组件库 submodule（避免仓库体积膨胀）。
- 需要时在业务项目里按需安装：`bits-ui`、`shadcn-svelte`、`skeleton`、`konsta-ui`。
- Figma Code Connect 同样改为按需安装（见 `mcp/figma/README.md`）。

---

## 第八组：Rust 能力域（26 个）

### 8a. rust-skills 三层认知框架（24 个）

来源：`external/rust-skills/skills/`

#### 全局入口（2 个）

| Skill | 路径 | 说明 |
|---|---|---|
| rust-router | `skills/rust-router/` | 全局路由，分析意图后分发到 Layer 1/2/3 |
| coding-guidelines | `skills/coding-guidelines/` | Rust 编码规范（50 条核心规则，内部引用） |

#### Layer 1: Language Mechanics — HOW（7 个）

| Skill | 路径 | 说明 |
|---|---|---|
| m01-ownership | `skills/m01-ownership/` | 所有权、借用、生命周期 |
| m02-resource | `skills/m02-resource/` | 资源管理 |
| m03-mutability | `skills/m03-mutability/` | 可变性 |
| m04-zero-cost | `skills/m04-zero-cost/` | 零成本抽象 |
| m05-type-driven | `skills/m05-type-driven/` | 类型驱动开发 |
| m06-error-handling | `skills/m06-error-handling/` | 错误处理 |
| m07-concurrency | `skills/m07-concurrency/` | 并发 |

#### Layer 2: Design Choices — WHAT（7 个）

| Skill | 路径 | 说明 |
|---|---|---|
| m09-domain | `skills/m09-domain/` | 领域建模 |
| m10-performance | `skills/m10-performance/` | 性能 |
| m11-ecosystem | `skills/m11-ecosystem/` | 生态系统 |
| m12-lifecycle | `skills/m12-lifecycle/` | 生命周期设计 |
| m13-domain-error | `skills/m13-domain-error/` | 领域错误处理 |
| m14-mental-model | `skills/m14-mental-model/` | 心智模型 |
| m15-anti-pattern | `skills/m15-anti-pattern/` | 反模式 |

#### Layer 3: Domain Constraints — WHY（2 个，仅保留栈相关）

| Skill | 路径 | 说明 |
|---|---|---|
| domain-web | `skills/domain-web/` | Rust Web 开发领域约束 |
| domain-cli | `skills/domain-cli/` | CLI 应用领域约束 |

#### 工具类（6 个）

| Skill | 路径 | 说明 |
|---|---|---|
| rust-daily | `skills/rust-daily/` | 日常 Rust 开发助手 |
| rust-learner | `skills/rust-learner/` | Rust 学习 |
| rust-refactor-helper | `skills/rust-refactor-helper/` | 重构辅助 |
| rust-code-navigator | `skills/rust-code-navigator/` | 代码导航 |
| rust-call-graph | `skills/rust-call-graph/` | 调用图分析 |
| rust-symbol-analyzer | `skills/rust-symbol-analyzer/` | 符号分析 |

> **排除（14 个）**：`domain-fintech` / `domain-ml` / `domain-cloud-native` / `domain-iot` / `domain-embedded`（领域不匹配）；
> `core-actionbook` / `core-agent-browser`（外部 MCP 依赖，需独立配置）；
> `core-dynamic-skills` / `core-fix-skill-docs` / `rust-skill-creator`（元工具）；
> `unsafe-checker` / `rust-trait-explorer` / `rust-deps-visualizer`（保留价值相对较低）；
> `meta-cognition-parallel`（实验性，不稳定）

### 8b. Rust 六边形架构（2 个）

来源：`external/claude-code-skills/`

| Skill | 路径 | 说明 |
|---|---|---|
| hexagonal-axum | `implementing-hexagonal-axum/` | Axum + 六边形 + SQLx + Tower + 并发 |
| hexagonal-actix | `implementing-hexagonal-actix/` | Actix-web + 六边形 + SQLx |

> G2 中已有的 `surealdb-sveltekit-hexagonal` 含 SurrealDB+六边形（覆盖 Axum/Actix handler），
> 此处两个 skill 提供纯 PostgreSQL+SQLx 路径，与 G2 互补。

---

## 排除清单汇总

### 第三轮排除（14 个 rust-skills，附理由）

| Skill | 来源 | 排除理由 |
|---|---|---|
| `domain-fintech` | rust-skills | 金融科技领域，与桌面应用栈不匹配 |
| `domain-ml` | rust-skills | 机器学习领域，非核心 |
| `domain-cloud-native` | rust-skills | 云原生领域，桌面应用不需要 |
| `domain-iot` | rust-skills | IoT 领域，不匹配 |
| `domain-embedded` | rust-skills | 嵌入式领域，不匹配 |
| `core-actionbook` | rust-skills | 浏览器自动化预计算，依赖外部 MCP |
| `core-agent-browser` | rust-skills | Agent 浏览器工具，依赖外部 MCP |
| `core-dynamic-skills` | rust-skills | 动态 skill 加载器，元工具 |
| `core-fix-skill-docs` | rust-skills | Skill 文档修复工具，元工具 |
| `rust-skill-creator` | rust-skills | Skill 创建工具，元工具 |
| `unsafe-checker` | rust-skills | Unsafe 检查，保留价值相对低 |
| `rust-trait-explorer` | rust-skills | Trait 探索，保留价值相对低 |
| `rust-deps-visualizer` | rust-skills | 依赖可视化，保留价值相对低 |
| `meta-cognition-parallel` | rust-skills | 实验性三层并行分析，不稳定 |

### 第二轮排除（6 个，附理由）

| Skill | 来源 | 排除理由 |
|---|---|---|
| `testing-patterns` | pvliesdonk | Python/pytest 专属模式，与本栈 Vitest/Playwright 不匹配 |
| `continuous-learning` | ECC | v1 被 `continuous-learning-v2` 完全取代（v2 用 PreToolUse/PostToolUse hooks + 项目隔离） |
| `golang-patterns` | ECC | Go 语言模式与 Rust + TypeScript 栈无关 |
| `brand` | ui-ux-pro-max | 品牌一致性 skill，与应用开发关联度低 |
| `slides` | ui-ux-pro-max | 幻灯片/演示文档生成，非核心开发任务 |
| `banner-design` | ui-ux-pro-max | 横幅设计，非核心开发任务 |

### 第一轮排除（大类）

| 类别 | 示例 | 原因 |
|---|---|---|
| 业务领域 | logistics/carrier/energy/customs | 与栈无关 |
| 非目标语言 | perl/java/springboot/django/kotlin/android/swift/cpp | 栈不匹配 |
| 纯 UI | liquid-glass/frontend-slides/videodb/visa-doc | 定位不符 |
| 平台内部工具 | nanoclaw-repl/configure-ecc | 不通用 |
| 非工程类 | 算法艺术/Slack/PPTX | anthropics-skills 非开发类 |

---

## 冲突域仲裁记录

以下记录第二轮筛选中识别的功能重叠域及决策：

| 冲突域 | 保留 | 排除 | 决策理由 |
|---|---|---|---|
| TDD/测试 | `test-driven-development` (superpowers) + `tdd-workflow` (ECC) | `testing-patterns` (pvliesdonk) | 前两者互补（纪律+覆盖率），后者 Python 专属 |
| 验证/完成 | `verification-before-completion` + `verification-loop` | — | 前者管行为纪律，后者管系统化 6 阶段检查，不冲突 |
| 安全 | `security-review` + `security-scan` | — | 前者审代码，后者审 agent 配置，完全不同对象 |
| 持续学习 | `continuous-learning-v2` | `continuous-learning` (v1) | v2 是 v1 的完全上位替代 |
| Tauri 整合 | `tauri-desktop` + `tauri-svelte-dev` | — | 前者偏 Rust+状态管理，后者偏 SvelteKit+sidecar，互补 |
| Git/PR | 4 个全保留 | — | 覆盖不同阶段（workflow/review/stacked/branch） |
| Agent 编排 | 4 个全保留 | — | superpowers 套件（轻量级）+ claude-code-skills 套件（重量级）可共存 |
| 文档模式 | `documentation-patterns` + `writing-plans` | — | 前者管文档规范，后者管实现计划，完全不同类型 |
| UI 设计 | taste-skill 3 个 + uupm 4 个 | uupm brand/slides/banner-design | 排除的 3 个与应用开发关联度低 |
| 语言模式 | — | `golang-patterns` | Go 与 Rust+TS 栈不匹配 |

---

## skills-pool 装配

运行以下脚本可将筛选后的 skills 软链到 `skills-pool/`：

```bash
# macOS / Linux
bash scripts/link-skills.sh

# Windows (PowerShell)
.\scripts\link-skills.ps1
```

软链接后，Claude Code 可以在 `.claude/skills/` 或 `skills-pool/` 就近发现并加载技能。
L1 母 skill `skills-orchestrator` 先路由到 L2 子域 orchestrator（`orchestrator-tauri-svelte` / `orchestrator-rust-backend` / `orchestrator-workflow` / `orchestrator-ui`），再导流到执行 skill。

## 上游更新检查

```bash
# macOS / Linux
bash scripts/check-upstream.sh

# Windows (PowerShell)
.\scripts\check-upstream.ps1
```

检查所有 submodule 的上游是否有新 commit，输出更新摘要。
