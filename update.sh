#!/bin/bash
# 暑期冲量-经营激励一览表 一键更新部署脚本
# 用法：./update.sh

set -e

cd "$(dirname "$0")"

# 1. 同步最新版 HTML（从开发目录复制过来）
SRC="/Users/ohhhhvivi_/CodeBuddy/20260526175035/june-incentive.html"
if [ -f "$SRC" ]; then
    cp "$SRC" index.html
    echo "✓ 已同步最新HTML"
fi

# 2. 提交并推送
git add -A
git commit -m "update: $(date '+%Y-%m-%d %H:%M')" || echo "无变更"
git push origin main

echo ""
echo "✅ 部署完成"
echo "🔗 访问链接: https://lzw971109-max.github.io/summer-promotion/"
echo "（GitHub Pages 构建需 1-2 分钟生效）"
