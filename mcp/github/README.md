# GitHub MCP Server

GitHub 官方 MCP Server，提供对 GitHub API 的完整访问。

- **仓库**: [github/github-mcp-server](https://github.com/github/github-mcp-server)
- **27.8k+ stars**, 官方维护

## 功能 (Toolsets)

| Toolset | 说明 |
|---|---|
| `repos` | 仓库管理（CRUD、fork、搜索） |
| `issues` | Issue 创建/更新/搜索/评论 |
| `pull_requests` | PR 创建/审查/合并/diff |
| `actions` | GitHub Actions 工作流触发/日志 |
| `code_security` | 代码安全扫描结果 |
| `dependabot` | 依赖安全告警 |
| `discussions` | Discussions 创建/评论 |
| `git` | 底层 Git 操作（refs/commits/trees） |
| `notifications` | 通知管理 |
| `projects` | Projects v2 |
| `secret_protection` | 密钥保护告警 |
| `security_advisories` | 安全公告 |
| `context` | 当前用户上下文 |

## 配置

### Claude Code (`settings.json`)

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@github/mcp-server"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "<your-github-pat>"
      }
    }
  }
}
```

### OpenCode (`opencode.json`)

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@github/mcp-server"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "<your-github-pat>"
      }
    }
  }
}
```

### 远程模式 (Hosted)

无需本地运行，通过 GitHub API 直接调用：

```json
{
  "mcpServers": {
    "github": {
      "type": "url",
      "url": "https://api.githubcopilot.com/mcp/"
    }
  }
}
```

> 远程模式需要有效的 GitHub Copilot 订阅。

## Token 权限

推荐的 PAT (Personal Access Token) 最小权限：

| 场景 | 所需 scope |
|---|---|
| 只读 | `repo:status`, `public_repo` |
| 读写 Issues/PRs | `repo` |
| Actions 操作 | `repo`, `workflow` |
| 组织管理 | `admin:org` |

## 安全提示

- 不要将 PAT 硬编码到配置文件中
- 使用环境变量或 OS keychain 注入
- 建议创建 Fine-grained PAT 限定仓库范围
