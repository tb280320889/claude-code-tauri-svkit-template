# link-skills.ps1
# 将筛选后的 120 个 skills 聚合到 skills-pool/
# Windows 下优先 SymbolicLink，失败自动降级为 Junction（无需管理员）

$root = Split-Path $PSScriptRoot -Parent
$pool = Join-Path $root "skills-pool"

if (-not (Test-Path $pool)) {
    New-Item -ItemType Directory -Path $pool | Out-Null
}

function Link-Skill {
    param($name, $source)
    $target = Join-Path $pool $name
    $fullSource = Join-Path $root $source
    if (-not (Test-Path $fullSource)) {
        Write-Warning "skip $name : source not found $fullSource"
        return
    }
    if (Test-Path $target) {
        Write-Host "exists, skip: $name"
        return
    }
    try {
        New-Item -ItemType SymbolicLink -Path $target -Target $fullSource -ErrorAction Stop | Out-Null
        Write-Host "link(symbolic): $name -> $source"
    } catch {
        New-Item -ItemType Junction -Path $target -Target $fullSource -ErrorAction Stop | Out-Null
        Write-Host "link(junction): $name -> $source"
    }
}

# Group 1: Tauri 2 core (39)
$tauriSkills = @(
    "tauri-architecture","tauri-project-setup","tauri-configuration","tauri-process-model",
    "tauri-ipc","tauri-calling-rust","tauri-calling-frontend","tauri-frontend-js",
    "tauri-frontend-rust","tauri-frontend-events","tauri-permissions","tauri-capabilities",
    "tauri-plugin-permissions","tauri-runtime-authority","tauri-scope","tauri-csp",
    "tauri-http-headers","tauri-ecosystem-security","tauri-lifecycle-security",
    "tauri-sidecar","tauri-nodejs-sidecar","tauri-plugins","tauri-app-resources",
    "tauri-debugging","tauri-testing","tauri-binary-size","tauri-window-customization",
    "tauri-system-tray","tauri-splashscreen","tauri-migration","tauri-updating-dependencies",
    "tauri-code-signing","tauri-macos-distribution","tauri-windows-distribution",
    "tauri-linux-packaging","tauri-ios-distribution","tauri-android-distribution",
    "tauri-pipeline-github","tauri-crabnebula"
)
foreach ($s in $tauriSkills) {
    Link-Skill $s "external/claude-code-tauri-skills/tauri/$s"
}

# Group 2: SvelteKit / Svelte 5 (5)
Link-Skill "svelte5-sveltekit"            "external/claude-code-skills/svelte5-sveltekit"
Link-Skill "sveltekit-svelte5-tailwind"   "external/sveltekit-svelte5-tailwind-skill"
Link-Skill "tauri-desktop"                "external/claude-code-skills/tauri-desktop"
Link-Skill "surealdb-sveltekit-hexagonal" "external/claude-code-skills/surealdb-sveltekit-hexagonal"

# tauri-svelte-dev from zip, extract under skills-pool/.generated
$capaxDir = Join-Path $root "external/capax/skills/tauri-svelte-dev"
$capaxZip = Join-Path $capaxDir "tauri-svelte-dev.zip"
$capaxExtracted = Join-Path $pool ".generated/tauri-svelte-dev"
if ((Test-Path $capaxZip) -and (-not (Test-Path $capaxExtracted))) {
    Write-Host "extract tauri-svelte-dev.zip ..."
    New-Item -ItemType Directory -Force -Path (Split-Path $capaxExtracted -Parent) | Out-Null
    Expand-Archive -Path $capaxZip -DestinationPath $capaxExtracted -Force
}
if (Test-Path $capaxExtracted) {
    Link-Skill "tauri-svelte-dev" "skills-pool/.generated/tauri-svelte-dev"
} else {
    Write-Warning "tauri-svelte-dev.zip missing, fallback to source dir"
    Link-Skill "tauri-svelte-dev" "external/capax/skills/tauri-svelte-dev"
}

# Group 3: superpowers (14)
$superpowersSkills = @(
    "brainstorming","writing-plans","executing-plans","subagent-driven-development",
    "test-driven-development","systematic-debugging","verification-before-completion",
    "requesting-code-review","receiving-code-review","dispatching-parallel-agents",
    "using-git-worktrees","finishing-a-development-branch","writing-skills","using-superpowers"
)
foreach ($s in $superpowersSkills) {
    Link-Skill $s "external/superpowers/skills/$s"
}

# Group 4: ECC quality (18)
$eccSkills = @(
    "tdd-workflow","verification-loop","security-review","security-scan","search-first",
    "coding-standards","frontend-patterns","e2e-testing","deployment-patterns","docker-patterns",
    "database-migrations","api-design","postgres-patterns","iterative-retrieval",
    "strategic-compact","continuous-learning-v2","eval-harness","cost-aware-llm-pipeline"
)
foreach ($s in $eccSkills) {
    Link-Skill $s "external/everything-claude-code/skills/$s"
}

# Group 5: agent orchestration (2)
Link-Skill "orchestrating-team-agents"  "external/claude-code-skills/orchestrating-team-agents"
Link-Skill "executing-with-team-agents" "external/claude-code-skills/executing-with-team-agents"

# Group 6: pvliesdonk workflow (9)
$pvSkills = @(
    "github-workflow","pr-review-merge","stacked-prs","release-flow",
    "deliberation","dual-model-strategy","issue-writing",
    "documentation-patterns","observability-patterns"
)
foreach ($s in $pvSkills) {
    if ($s -eq "deliberation") {
        Link-Skill "pv-$s" "external/pvliesdonk-agents-md/skills/$s"
    } else {
        Link-Skill "pv-$s" "external/pvliesdonk-agents-md/claude-skills/$s"
    }
}

# Group 7: UI / design (7)
Link-Skill "taste-skill"    "external/taste-skill/taste-skill"
Link-Skill "redesign-skill" "external/taste-skill/redesign-skill"
Link-Skill "output-skill"   "external/taste-skill/output-skill"
$uupmSkills = @("ui-ux-pro-max","design-system","design","ui-styling")
foreach ($s in $uupmSkills) {
    Link-Skill "uupm-$s" "external/ui-ux-pro-max-skill/.claude/skills/$s"
}

# Group 8a: rust-skills framework (24)
Link-Skill "rs-rust-router"       "external/rust-skills/skills/rust-router"
Link-Skill "rs-coding-guidelines" "external/rust-skills/skills/coding-guidelines"

$rsLayer1 = @(
    "m01-ownership","m02-resource","m03-mutability","m04-zero-cost",
    "m05-type-driven","m06-error-handling","m07-concurrency"
)
foreach ($s in $rsLayer1) {
    Link-Skill "rs-$s" "external/rust-skills/skills/$s"
}

$rsLayer2 = @(
    "m09-domain","m10-performance","m11-ecosystem","m12-lifecycle",
    "m13-domain-error","m14-mental-model","m15-anti-pattern"
)
foreach ($s in $rsLayer2) {
    Link-Skill "rs-$s" "external/rust-skills/skills/$s"
}

Link-Skill "rs-domain-web" "external/rust-skills/skills/domain-web"
Link-Skill "rs-domain-cli" "external/rust-skills/skills/domain-cli"

$rsTools = @(
    "rust-daily","rust-learner","rust-refactor-helper",
    "rust-code-navigator","rust-call-graph","rust-symbol-analyzer"
)
foreach ($s in $rsTools) {
    Link-Skill "rs-$s" "external/rust-skills/skills/$s"
}

# Group 8b: Rust hexagonal backend (2)
Link-Skill "hexagonal-axum"  "external/claude-code-skills/implementing-hexagonal-axum"
Link-Skill "hexagonal-actix" "external/claude-code-skills/implementing-hexagonal-actix"

Write-Host ""
$entryCount = (Get-ChildItem $pool | Where-Object { $_.Name -ne ".generated" }).Count
Write-Host ("Done. skills-pool skill entries: {0}" -f $entryCount)
