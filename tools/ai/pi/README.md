# pi

- [返回](../README.md)

## 简介

pi 是终端 AI 编程助手，内置 read / bash / edit / write 工具，支持扩展、MCP、自定义模型 provider、会话管理与多种输出模式（text / json / rpc）。

## 常用命令

```bash
# 交互模式
pi

# 指定模型（provider/id，可选 :<thinking>）
pi --model myprovider/my-model
pi --model myprovider/my-model:high

# 非交互模式，处理完提示即退出
pi -p "解释这个项目"

# 继续当前目录最近的会话
pi -c
# 恢复指定会话
pi -r

# 临时会话（不保存）
pi --no-session

# 限制可用工具
pi --tools read,bash
pi --no-tools
```

## 扩展与配置管理

```bash
# 安装 / 移除扩展
pi install <source>
pi remove <source>

# 查看已安装扩展
pi list

# TUI 中启用/禁用资源
pi config

# 更新 pi / 扩展 / 模型目录
pi update

# 认证
pi auth <command>

# MCP 管理
pi mcp <command>
```

## 配置

- 配置目录：`~/.pi/agent/`
- 模型 provider：`~/.pi/agent/models.json`
- 设置：`~/.pi/agent/settings.json`
- MCP：`~/.pi/agent/mcp.json`
- 扩展：`~/.pi/agent/extensions/`
- 会话：`~/.pi/agent/sessions/`

自定义 provider 示例（`models.json`）：

```json
{
  "providers": {
    "myprovider": {
      "baseUrl": "https://example.com/v1",
      "api": "openai-completions",
      "apiKey": "$MY_API_KEY",
      "models": [{ "id": "my-model", "name": "My Model" }]
    }
  }
}
```

## 参考

- 官方文档：https://github.com/badlogic/pi-mono
