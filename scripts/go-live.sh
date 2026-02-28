#!/usr/bin/env bash
set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "❌ 当前目录不是 git 仓库" >&2
  exit 1
fi

branch="$(git branch --show-current)"
if [[ -z "$branch" ]]; then
  echo "❌ 无法识别当前分支" >&2
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  echo "❌ 未配置 origin 远程仓库。"
  echo "请先执行: git remote add origin <你的仓库地址>"
  exit 2
fi

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "❌ 检测到未提交改动，请先提交后再上线。" >&2
  exit 3
fi

echo "🚀 推送分支 '$branch' 到 origin..."
git push -u origin "$branch"

echo "✅ 已推送。请在 GitHub 仓库确认 Settings -> Pages -> Source 为 GitHub Actions。"
echo "✅ Actions 工作流执行后即会完成上线。"
