# crush

- [返回](../README.md)

## 简介

Crush 是 Charm 出品的终端 AI 编程助手，支持交互式 TUI 和非交互式执行，支持自定义 provider/model、LSP、MCP、hooks、skills。

## 安装

```bash
brew install charmbracelet/tap/crush
```

## 常用命令

```bash
# 交互模式
crush

# 非交互执行
crush run "解释这个项目"

# 管道输入
cat README.md | crush run "帮我润色" > README.new.md

# 指定工作目录 / 调试日志
crush --debug --cwd /path/to/project

# 跳过权限确认（yolo 模式，仍会拦截危险命令）
crush -y

# 跳过权限确认且允许危险命令（sysadmin 模式）
crush -yy
# 或
crush --sysadmin

# 回到正常权限模式
crush --normal

# 指定数据目录 / 忽略本地配置启动
crush --data-dir /path/to/custom/.crush
crush --clean

# 继续历史会话
crush --session {session-id}
```

## 配置

- 配置文件：`~/.config/crush/crushrc`（Bash 风格配置格式）
- 项目数据目录：项目根目录下的 `.crush/`（本地数据库、日志等，通常加入 `.gitignore`）
- hooks 示例：`~/.config/crush/hooks/format.sh`，可在 `edit`/`write` 工具前后执行格式化

`crushrc` 中可配置：

- `provider add`：添加 OpenAI 兼容等 provider（`--type completions`、`--base-url`、`--api-key`）
- `model add` / `model small`：注册主模型与小模型
- `lsp add`：接入 LSP（如 Go 的 `gopls`、Python 的 `ty`）
- `hook add PreToolUse/PostToolUse`：工具调用钩子

自定义 provider 示例：

```bash
provider add myprovider \
  --type completions \
  --base-url "https://example.com/v1" \
  --api-key "$MY_API_KEY"

model add myprovider/my-model --name "My Model"
```

## 参考

- [快捷键（AI 输出 / Chat 面板）](./shortcuts.md)
- 官方文档：https://github.com/charmbracelet/crush
