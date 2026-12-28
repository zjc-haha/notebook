#!/usr/bin/env bash
set -euo pipefail

NOTEBOOK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$NOTEBOOK_DIR"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "错误：当前目录尚未初始化为 Git 仓库。" >&2
  exit 1
fi

if [[ -z "$(git config user.name || true)" || -z "$(git config user.email || true)" ]]; then
  echo "请先配置 Git 用户信息后再备份：" >&2
  echo '  git config --global user.name "你的名字"' >&2
  echo '  git config --global user.email "你的邮箱"' >&2
  exit 1
fi

MSG="${1:-notes: backup $(date '+%Y-%m-%d %H:%M')}"

git add -A

if git diff --cached --quiet; then
  echo "没有检测到新的修改，无需提交。"
else
  git commit -m "$MSG"
fi

if git remote get-url origin >/dev/null 2>&1; then
  BRANCH="$(git branch --show-current)"
  git push -u origin "$BRANCH"
  echo "已成功同步到 GitHub（分支: $BRANCH）。"
else
  echo "已完成本地提交。尚未绑定 GitHub 远程仓库，请先执行："
  echo "  cd $NOTEBOOK_DIR"
  echo "  git remote add origin <你的GitHub仓库地址>"
  echo "  git push -u origin main"
fi
