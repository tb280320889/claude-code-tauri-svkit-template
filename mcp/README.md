# MCP 配置说明

本目录存放模板使用的 MCP (Model Context Protocol) 配置。

## 已引入 MCP 来源

| 目录 | 来源 | 说明 |
|---|---|---|
| `figma/` | Figma 官方 MCP Server + Code Connect | 设计上下文主线 |
| `github/` | GitHub 官方 MCP Server | 代码/Issue/PR/Actions 全套 |

---

## 配置方式

在 Claude Code 的 `settings.json` 或 `opencode.json` 中添加：

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@figma/mcp-server"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "<your-figma-token>"
      }
    },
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

详细说明见各子目录 `README.md`。
