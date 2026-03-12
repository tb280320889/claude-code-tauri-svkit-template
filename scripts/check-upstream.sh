#!/usr/bin/env bash
# check-upstream.sh — 检查所有 submodule 的上游是否有新 commit
# 输出摘要：哪些 submodule 有更新可用、当前锁定版本、远端最新版本

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "=== 检查 submodule 上游更新 ==="
echo "时间: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo ""

HAS_UPDATES=0

git submodule foreach --quiet '
    name=$(basename "$sm_path")
    
    # 获取当前锁定的 commit
    current=$(git rev-parse HEAD 2>/dev/null | head -c 12)
    
    # fetch 远端（静默）
    git fetch origin --quiet 2>/dev/null || {
        echo "⚠ $name: fetch 失败（网络问题或仓库不可达）"
        exit 0
    }
    
    # 获取默认分支
    default_branch=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed "s@^refs/remotes/origin/@@" || echo "main")
    
    # 获取远端最新 commit
    remote=$(git rev-parse "origin/$default_branch" 2>/dev/null | head -c 12 || echo "unknown")
    
    if [ "$current" = "$remote" ]; then
        echo "✓ $name: 已是最新 ($current)"
    else
        behind=$(git rev-list HEAD.."origin/$default_branch" --count 2>/dev/null || echo "?")
        echo "↑ $name: 落后 $behind 个 commit (当前: $current, 远端: $remote)"
    fi
'

echo ""
echo "=== 更新方法 ==="
echo "# 更新单个 submodule:"
echo "  cd external/<name> && git pull origin main && cd ../.."
echo "  git add external/<name>"
echo "  git commit -m \"chore: update <name> to latest\""
echo ""
echo "# 更新全部:"
echo "  git submodule foreach git pull origin main"
echo "  git add -A && git commit -m \"chore: update all submodules\""
