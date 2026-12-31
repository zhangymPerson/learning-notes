# https://just.systems

default: format
    @just --list

# 拉取代码
pull:
    git fetch --all --tags --prune --jobs=10
    git pull --rebase

# 添加远程仓库
add-remote:
    -git remote add gitee git@gitee.com:ZhangYanMingGood/learning-notes.git
    -git remote add gitcode git@gitcode.com:zhangyanming/learning-notes.git

push: pull
    git push origin "$(git branch --show-current)"
    git push gitee "$(git branch --show-current)"
    git push gitcode "$(git branch --show-current)"

# 格式化代码
format:
    just --fmt
    uvx ruff check --fix .
    npx prettier --write --list-different .
