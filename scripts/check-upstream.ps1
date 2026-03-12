# check-upstream.ps1 — 检查所有 submodule 的上游是否有新 commit
# 输出摘要：哪些 submodule 有更新可用、当前锁定版本、远端最新版本

$root = Split-Path $PSScriptRoot -Parent
Set-Location $root

Write-Host "=== 检查 submodule 上游更新 ==="
Write-Host "时间: $((Get-Date).ToUniversalTime().ToString('yyyy-MM-dd HH:mm:ss')) UTC"
Write-Host ""

# 获取所有 submodule 路径
$submodules = git config --file .gitmodules --get-regexp path | ForEach-Object {
    ($_ -split '\s+')[1]
}

foreach ($sm in $submodules) {
    $name = Split-Path $sm -Leaf
    $smPath = Join-Path $root $sm

    if (-not (Test-Path $smPath)) {
        Write-Host "⚠ ${name}: 目录不存在（submodule 未初始化？）"
        continue
    }

    Push-Location $smPath

    try {
        # 当前锁定 commit
        $current = (git rev-parse HEAD 2>$null)
        if ($current) { $current = $current.Substring(0, 12) } else { $current = "unknown" }

        # fetch 远端
        $fetchResult = git fetch origin 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-Host "⚠ ${name}: fetch 失败（网络问题或仓库不可达）"
            Pop-Location
            continue
        }

        # 获取默认分支
        $defaultBranch = git symbolic-ref refs/remotes/origin/HEAD 2>$null
        if ($defaultBranch) {
            $defaultBranch = $defaultBranch -replace '^refs/remotes/origin/', ''
        } else {
            $defaultBranch = "main"
        }

        # 远端最新 commit
        $remote = (git rev-parse "origin/$defaultBranch" 2>$null)
        if ($remote) { $remote = $remote.Substring(0, 12) } else { $remote = "unknown" }

        if ($current -eq $remote) {
            Write-Host "✓ ${name}: 已是最新 ($current)"
        } else {
            $behind = (git rev-list "HEAD..origin/$defaultBranch" --count 2>$null)
            if (-not $behind) { $behind = "?" }
            Write-Host "↑ ${name}: 落后 $behind 个 commit (当前: $current, 远端: $remote)"
        }
    }
    catch {
        Write-Host "⚠ ${name}: 检查异常 — $_"
    }
    finally {
        Pop-Location
    }
}

Write-Host ""
Write-Host "=== 更新方法 ==="
Write-Host "# 更新单个 submodule:"
Write-Host '  cd external\<name>; git pull origin main; cd ..\..'
Write-Host '  git add external\<name>'
Write-Host '  git commit -m "chore: update <name> to latest"'
Write-Host ""
Write-Host "# 更新全部:"
Write-Host "  git submodule foreach git pull origin main"
Write-Host '  git add -A; git commit -m "chore: update all submodules"'
