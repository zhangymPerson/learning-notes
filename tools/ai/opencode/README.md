# opencode

- [返回](../README.md)

## 简介

OpenCode 是开源的终端 AI 编程工具，支持多 provider、MCP、插件、会话管理、后台服务模式等。

## 安装 / 升级

```bash
# 安装脚本
curl -fsSL https://opencode.ai/install | bash

# 升级 / 卸载
opencode upgrade
opencode uninstall
```

## 常用命令

```bash
# 交互模式（指定目录）
opencode
opencode /path/to/project

# 直接发送消息
opencode run "解释这个项目"

# 继续最近会话 / 指定会话
opencode -c
opencode -s <session-id>

# 自动批准未显式拒绝的权限
opencode --auto

# 使用独立服务器而非后台服务
opencode --standalone
opencode --server <url>

# 最小交互界面
opencode mini

# 管理
opencode auth
opencode mcp
opencode plugin
opencode models
opencode session
opencode stats
opencode service
```

## 配置

- 配置目录：`~/.config/opencode/`
- 主配置：`~/.config/opencode/opencode.json`
- 全局指令：`~/.config/opencode/AGENTS.md`
- 插件：`~/.config/opencode/plugins/`
- 项目级配置：项目根目录 `opencode.json`

自定义 provider 与 MCP 配置示例（`opencode.json`）：

```json
{
  "$schema": "https://opencode.ai/config.json",
  "provider": {
    "myprovider": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "MyProvider",
      "options": {
        "baseURL": "https://example.com/v1",
        "apiKey": "{env:MY_API_KEY}"
      },
      "models": {
        "my-model": { "name": "My Model" }
      }
    }
  },
  "model": "myprovider/my-model",
  "mcp": {
    "servers": {
      "codegraph": {
        "type": "local",
        "command": ["codegraph", "serve", "--mcp"],
        "disabled": false
      }
    }
  }
}
```

## 参考

- 官方文档：https://opencode.ai/docs
