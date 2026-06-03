#!/usr/bin/env bash
# sync.sh — 一条命令把本地 skill 改动推到 GitHub
# 用法: ./sync.sh "改动说明"
set -euo pipefail

cd "$(dirname "$0")"

msg="${1:-update market-cycle skill}"

git add -A
if git diff --cached --quiet; then
  echo "没有改动，无需提交。"
  exit 0
fi

git commit -m "$msg"
git push
echo "✅ 已推送：$msg"
