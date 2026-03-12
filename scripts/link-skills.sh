#!/usr/bin/env bash
# link-skills.sh — 将筛选后的 120 个 skills 聚合到 skills-pool/
# macOS / Linux 运行，无需管理员权限

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
POOL="$ROOT/skills-pool"
mkdir -p "$POOL"

link_skill() {
    local name="$1"
    local source="$ROOT/$2"
    local target="$POOL/$name"
    if [ ! -e "$source" ]; then
        echo "跳过 $name: 源路径不存在 $source"
        return
    fi
    if [ -e "$target" ]; then
        echo "已存在，跳过: $name"
        return
    fi
    ln -s "$source" "$target"
    echo "链接: $name -> $2"
}

# ── 第一组：Tauri 2 专项（39 个）──
TAURI_SKILLS=(
    tauri-architecture tauri-project-setup tauri-configuration tauri-process-model
    tauri-ipc tauri-calling-rust tauri-calling-frontend tauri-frontend-js
    tauri-frontend-rust tauri-frontend-events tauri-permissions tauri-capabilities
    tauri-plugin-permissions tauri-runtime-authority tauri-scope tauri-csp
    tauri-http-headers tauri-ecosystem-security tauri-lifecycle-security
    tauri-sidecar tauri-nodejs-sidecar tauri-plugins tauri-app-resources
    tauri-debugging tauri-testing tauri-binary-size tauri-window-customization
    tauri-system-tray tauri-splashscreen tauri-migration tauri-updating-dependencies
    tauri-code-signing tauri-macos-distribution tauri-windows-distribution
    tauri-linux-packaging tauri-ios-distribution tauri-android-distribution
    tauri-pipeline-github tauri-crabnebula
)
for s in "${TAURI_SKILLS[@]}"; do
    link_skill "$s" "external/claude-code-tauri-skills/tauri/$s"
done

# ── 第二组：SvelteKit / Svelte 5 专项（5 个）──
link_skill "svelte5-sveltekit"            "external/claude-code-skills/svelte5-sveltekit"
link_skill "sveltekit-svelte5-tailwind"   "external/sveltekit-svelte5-tailwind-skill"
link_skill "tauri-desktop"                "external/claude-code-skills/tauri-desktop"
link_skill "surealdb-sveltekit-hexagonal" "external/claude-code-skills/surealdb-sveltekit-hexagonal"

# tauri-svelte-dev 需要先解压 zip（解压到 skills-pool/.generated，避免污染 submodule）
CAPAX_DIR="$ROOT/external/capax/skills/tauri-svelte-dev"
CAPAX_ZIP="$CAPAX_DIR/tauri-svelte-dev.zip"
CAPAX_EXTRACTED="$POOL/.generated/tauri-svelte-dev"
if [ -f "$CAPAX_ZIP" ] && [ ! -d "$CAPAX_EXTRACTED" ]; then
    echo "解压 tauri-svelte-dev.zip ..."
    mkdir -p "$(dirname "$CAPAX_EXTRACTED")"
    unzip -q "$CAPAX_ZIP" -d "$CAPAX_EXTRACTED"
fi
if [ -d "$CAPAX_EXTRACTED" ]; then
    link_skill "tauri-svelte-dev" "skills-pool/.generated/tauri-svelte-dev"
else
    echo "警告: tauri-svelte-dev.zip 不存在，回退到原目录（可能缺少 SKILL.md）"
    link_skill "tauri-svelte-dev" "external/capax/skills/tauri-svelte-dev"
fi

# ── 第三组：superpowers 全套（14 个）──
SUPERPOWERS_SKILLS=(
    brainstorming writing-plans executing-plans subagent-driven-development
    test-driven-development systematic-debugging verification-before-completion
    requesting-code-review receiving-code-review dispatching-parallel-agents
    using-git-worktrees finishing-a-development-branch writing-skills using-superpowers
)
for s in "${SUPERPOWERS_SKILLS[@]}"; do
    link_skill "$s" "external/superpowers/skills/$s"
done

# ── 第四组：ECC 通用工程质量（18 个，排除 continuous-learning v1 + golang-patterns）──
ECC_SKILLS=(
    tdd-workflow verification-loop security-review security-scan search-first
    coding-standards frontend-patterns e2e-testing deployment-patterns docker-patterns
    database-migrations api-design postgres-patterns iterative-retrieval
    strategic-compact continuous-learning-v2 eval-harness
    cost-aware-llm-pipeline
)
for s in "${ECC_SKILLS[@]}"; do
    link_skill "$s" "external/everything-claude-code/skills/$s"
done

# ── 第五组：Agent 编排（2 个）──
link_skill "orchestrating-team-agents"  "external/claude-code-skills/orchestrating-team-agents"
link_skill "executing-with-team-agents" "external/claude-code-skills/executing-with-team-agents"

# ── 第六组：pvliesdonk 工作流补充（9 个，排除 testing-patterns）──
PV_SKILLS=(
    github-workflow pr-review-merge stacked-prs release-flow
    deliberation dual-model-strategy issue-writing
    documentation-patterns observability-patterns
)
for s in "${PV_SKILLS[@]}"; do
    if [ "$s" = "deliberation" ]; then
        link_skill "pv-$s" "external/pvliesdonk-agents-md/skills/$s"
    else
        link_skill "pv-$s" "external/pvliesdonk-agents-md/claude-skills/$s"
    fi
done

# ── 第七组：UI / 设计层（7 个，排除 brand/slides/banner-design）──
# taste-skill（3 个）
link_skill "taste-skill"    "external/taste-skill/taste-skill"
link_skill "redesign-skill" "external/taste-skill/redesign-skill"
link_skill "output-skill"   "external/taste-skill/output-skill"

# ui-ux-pro-max（4 个，排除 brand/slides/banner-design）
UUPM_SKILLS=(ui-ux-pro-max design-system design ui-styling)
for s in "${UUPM_SKILLS[@]}"; do
    link_skill "uupm-$s" "external/ui-ux-pro-max-skill/.claude/skills/$s"
done

# ── 第八组 8a：rust-skills 三层认知框架（24 个）──
# 全局入口
link_skill "rs-rust-router"       "external/rust-skills/skills/rust-router"
link_skill "rs-coding-guidelines" "external/rust-skills/skills/coding-guidelines"

# Layer 1: Language Mechanics（7 个）
RS_LAYER1=(
    m01-ownership m02-resource m03-mutability m04-zero-cost
    m05-type-driven m06-error-handling m07-concurrency
)
for s in "${RS_LAYER1[@]}"; do
    link_skill "rs-$s" "external/rust-skills/skills/$s"
done

# Layer 2: Design Choices（7 个）
RS_LAYER2=(
    m09-domain m10-performance m11-ecosystem m12-lifecycle
    m13-domain-error m14-mental-model m15-anti-pattern
)
for s in "${RS_LAYER2[@]}"; do
    link_skill "rs-$s" "external/rust-skills/skills/$s"
done

# Layer 3: Domain Constraints（2 个，仅栈相关）
link_skill "rs-domain-web" "external/rust-skills/skills/domain-web"
link_skill "rs-domain-cli" "external/rust-skills/skills/domain-cli"

# 工具类（6 个）
RS_TOOLS=(
    rust-daily rust-learner rust-refactor-helper
    rust-code-navigator rust-call-graph rust-symbol-analyzer
)
for s in "${RS_TOOLS[@]}"; do
    link_skill "rs-$s" "external/rust-skills/skills/$s"
done

# ── 第八组 8b：Rust 六边形架构（2 个）──
link_skill "hexagonal-axum"  "external/claude-code-skills/implementing-hexagonal-axum"
link_skill "hexagonal-actix" "external/claude-code-skills/implementing-hexagonal-actix"

echo ""
entry_count=$(find "$POOL" -mindepth 1 -maxdepth 1 ! -name ".generated" | wc -l | tr -d ' ')
echo "完成。skills-pool/ 共 ${entry_count} 个 skill 条目。"
