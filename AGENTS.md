# AGENTS.md

## 仓库定位

个人中文技术笔记仓库（Java / 数据库 / 大数据 / Linux / 工具等），通过 GitHub Pages 以 Jekyll 站点发布（只有 `_config.yml`，使用 `jekyll-theme-minimal`），同时散落着大量可独立运行的 Python、Go、Shell、TypeScript 等示例代码。

仓库**没有**统一的应用、构建系统、测试套件或 CI。约 400 个 Markdown 文件、约 40 个零散脚本。根目录不存在 `package.json` / `pyproject.toml` / `go.mod`，每个代码片段都是自包含的。

## 命令

由 `justfile` 驱动（依赖 `just`、`uv`/`uvx`、Node/`npx`）：

- `just` —— 默认目标：**先执行 `format`**，再 `just --list`。直接运行 `just` 会改动文件。
- `just format` —— 对整个仓库执行 `just --fmt`、`uvx ruff check --fix .`、`npx prettier --write --list-different .`。
- `just pull` —— 先 `git fetch --all --tags --prune --jobs=10`，再 `git pull --rebase`。
- `just add-remote` —— 幂等添加 `gitee`、`gitcode` 远程（行首 `-` 表示忽略“已存在”错误）。
- `just push` —— 依赖 `pull`，把当前分支推送到 `origin`、`gitee`、`gitcode` 三个远程。

注意：

- 仓库里**没有** ruff / prettier 配置文件，全部使用默认规则并作用于全仓库。运行 `just format` 会重写大量无关文件（例如删除 `# -*- coding=utf-8 -*-` 头、重排 Markdown/JSON/YAML）。会产生范围很大的脏 diff，除非明确需要，不要顺手提交这些无关格式化改动。
- CI 中没有任何 lint / 格式化检查，格式化是手动提交前的习惯。
- `tools/docker/docker-compose/base_env/` 下的 `docker-compose.yml` 需要进入各自子目录执行 `docker compose up -d`。
- 带 `go.mod` 的 Go 示例（`programming_language/code-demo/db/pgsql/go_pgsql`、`.../script/go`、`.../string/go_str_replace`、`programming_language/go/goproject`）可在其目录下 `go run .`；其余 `.go` 文件都是单文件示例。
- `test/go` 与 `programming_language/go/goproject` 包含同一份通用 Go `Makefile` 模板（`PROJECT_NAME=test_script`，会读取 `VERSION` 文件，两处都有该文件）。仓库内没有任何真实的 Go 测试。
- 仓库内没有测试（无 `*_test.go`；`test/python/py_test.py`、`test/shell/sh_test.sh` 只是 hello world 示例）。

## Git 工作流

- 分支：`main`（默认）、`person`（历史个人分支）。`gitscript.bat` 记录了旧的 Windows 流程：`dev` → 合并到 `person` → `dev` 合并到 `master`。
- 远程：`origin`（GitHub `zhangymPerson/learning-notes`）、`gitee`、`gitcode`。
- 提交历史多为 squash 合并的 PR，标题 `Dev (#N)`，正文列出 conventional-commit 风格条目（`feat(scope): ...`、`fix: ...`、`docs: ...`、`refactor(scope): ...`）。仅有带 `go.mod` 的模块会出现 Dependabot PR。
- `.crush/`（agent 本地数据库/日志）通过 `.crush/.gitignore`（内容 `*`）忽略；`.ruff_cache/` 是未跟踪的临时目录。
- 未明确要求时不要推送 —— 注意 `just push` 会同时推送到三个远程。

## 内容组织与规范

顶层主题目录：`big_data`、`data_structures_algorithm`、`database`、`github_progect`、`internet`、`interview`、`llm`、`os`、`picture`、`programming_language`、`test`、`tools`、`doc`、`architectural_design`。

- 根 `README.md` 的 `# 项目目录` 一节链接各主题目录。
- 各主题 `README.md` 作为索引，通常以 `- [返回总目录](../README.md#项目目录)` 开头，并含 `## 目录` 列表，使用相对路径链接子笔记/子目录。
- 笔记基本为中文 Markdown，无 front matter。`picture/` 存放图片，通过相对路径引用（如 `./picture/...`）。
- 新增笔记时：创建 `.md`（或在新子目录中创建 `README.md`），在父级 `README.md` 的 `## 目录` 中加链接；若新增顶层主题，还要更新根 README。
- 链接大小写陷阱：部分索引 README 链接到不存在的首字母大写目录（如 `programming_language/README.md` 链接 `./Python/`、`./Java/`、`./JavaScript/`、`./C-C++/`、`./Shell/`，实际目录为小写 `python`、`java`、`javascript`、`c_c++`、`shell`；`tools/README.md` 链接 `./Docker/`、`./Maven/`、`./MQ/`、`./Nginx/`）。这些链接在大小写敏感的托管环境上会 404。新建链接请使用实际的小写目录名。
- `doc/` 存放可复用文档模板（开发文档、接口文档、Markdown/AsciiDoc 速查），不是项目文档。

## 代码示例规范

- `programming_language/code-demo/<topic>/` 是标准示例区：命名 `<lang>_<topic>.<ext>` 或 `<topic>/<lang>_<file>.<ext>`，例如 `args/py_args.py`、`list/go_list.go`、`array/ts_array.ts`、`array/sh_array.sh`、`db/mysql/go_gorm.go`。
- Python：`#!/usr/bin/env python3`，文件头 docstring（`@file`、`@desc` 含运行方式、`@date`、`@auth`、`@version`），`main()` + `if __name__ == "__main__": main()`。
- Shell：`#!/bin/bash`，同样的 `@file/@desc/@date/@auth/@version` 头注释块，`set -e`、`set -u`、`set -o pipefail`，定义 `main()` 并以 `main "$@"` 调用。部分脚本用 `exec >>${0}.log` 重定向输出（默认注释掉）。
- Go：`package main`，中文注释，`func main()`。少数项目带有通用 `Makefile` 模板（build/test/vet/package/docker/clean，`GOFLAGS=-race`，静态 `-ldflags`），在 `test/go` 与 `programming_language/go/goproject` 之间复制。
- 各语言项目模板位于 `programming_language/<lang>/project`（如 `python/project/demo` 含 `setup.py` + `requirements.txt`，`rust/project` 含 `Cargo.toml`）。
- `llm/api.py` 是独立脚本，使用 `openai` SDK 调用百度千帆（`https://qianfan.baidubce.com/v2`），`api_key` 为占位符，并使用本地 SQLite 存历史；需要 `pip install openai` 并自行填入 key。
- `internet/openapi/` 与 `tools/jupyter/openapi/` 是小型独立 Web/API 示例，自带 `docker-compose.yml`；`tools/docker/docker-compose/base_env/<service>/` 提供按服务的 compose 栈（mysql、pgsql、redis、kafka、es、minio、nginx、gitea、registry、ftp、sftp、superset、rsshub），旁边配有辅助脚本。
- `tools/vscode/snippets/`、`tools/vim/`、`tools/tmux/`、`os/env/` 是可直接复制或 `source` 的 dotfiles/脚本；`os/env/env.sh` 需要 `source` 而非直接执行。
