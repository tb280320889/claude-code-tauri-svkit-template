# Figma MCP Server + Code Connect

## 定位

Figma 官方 MCP Server 是设计上下文的**唯一主线**：
- 把 Figma 设计上下文直接带给 AI agent
- Code Connect 把 Figma 组件映射到你 repo 里的真实代码组件
- 避免 agent 凭空猜测设计意图

## 使用前提

- Figma Organization 或 Enterprise 席位（Code Connect 要求）
- 或使用 Figma 官方 Remote MCP Server（个人/团队可用）

## 安装方式

### 方式 1：Remote MCP Server（推荐，无需本地安装）

```json
// ~/.claude/settings.json 或 .claude/settings.json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@figma/mcp-server"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "<your-figma-personal-access-token>"
      }
    }
  }
}
```

```json
// opencode.json (OpenCode 兼容)
{
  "mcp": {
    "figma": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@figma/mcp-server"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "<your-figma-personal-access-token>"
      }
    }
  }
}
```

### 方式 2：Code Connect（组件映射，需 Org 席位）

本模板已减肥，不再内置 `external/figma-code-connect/`。
需要时在你的业务项目里按需安装并初始化：

```bash
# 初始化 Code Connect（在你的实际项目里运行，不是模板里）
npx @figma/code-connect init
```

## 与 skills 的配合使用

当你使用 Figma MCP 时，推荐配合以下 skills：
- `ui-ux-pro-max`（设计系统推理）
- `design`（设计实现指南）
- `design-system`（design token 与组件规范）

Agent 工作流建议：
1. 通过 Figma MCP 拉取设计上下文
2. 用 `ui-ux-pro-max` 推理设计系统规则
3. 落到你项目里的真实组件（按需安装 Bits UI / shadcn-svelte）

## 安全提示

- Figma Access Token 只放环境变量或 OS keychain，不写入 repo
- 不要把 Token 写进 `opencode.json` 或 `settings.json` 并提交
