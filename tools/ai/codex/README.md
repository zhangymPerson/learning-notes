# codex

- [返回](../README.md)

## 简介

Codex CLI 是 OpenAI 的命令行编程助手，支持交互式会话、非交互执行、代码审查、MCP、插件、沙箱执行等。

## 安装 / 更新

```bash
# 安装
brew install codex
# 或 npm
npm install -g @openai/codex

# 更新
codex update

# 诊断安装、配置、认证与运行状态
codex doctor
```

## 常用命令

```bash
# 交互模式
codex

# 带初始提示启动
codex "帮我分析这个项目结构"

# 非交互执行
codex exec "修复这个 bug"

# 非交互代码审查
codex review

# 登录 / 登出
codex login
codex logout

# 继续/恢复/派生历史会话
codex resume
codex resume --last
codex fork --last

# 管理 MCP / 插件
codex mcp
codex plugin

# 在 Codex 沙箱中执行命令
codex sandbox
```

## 配置

- 配置目录：`~/.codex/`
- 主配置文件：`~/.codex/config.toml`
- 全局指令：`~/.codex/AGENTS.md`
- MCP 配置：`~/.codex/mcp.json` / `codex mcp` 子命令
- hooks：`~/.codex/hooks.json`
- 会话记录：`~/.codex/sessions/`（SQLite 存储）

使用自定义模型 provider 的配置示例：

```toml
model = "deepseek-v4.1-flash-1214"
model_provider = "myprovider"

# 自定义模型目录（可选，用于桌面应用模型选择器）
model_catalog_json = "/Users/yourname/.codex/custom-model-catalog.json"
model_reasoning_effort = "none"

[analytics]
enabled = false

[feedback]
enabled = false
```

## 参考

- 官方文档：https://github.com/openai/codex
