#!/bin/bash
# 新建双语博客文章
# 用法: ./scripts/new-post.sh "文章标题" [可选文件名]
#
# 示例:
#   ./scripts/new-post.sh "Hugo 使用指南"
#   ./scripts/new-post.sh "Hugo Guide" hugo-guide

set -e
cd "$(dirname "$0")/.."

TITLE="${1:?用法: ./scripts/new-post.sh \"文章标题\" [文件名]}"
SLUG="${2:-$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g; s/[^a-z0-9\-]//g')"

if [ -z "$SLUG" ]; then
  SLUG="post-$(date +%Y%m%d)"
fi

DATE="$(date +%Y-%m-%dT%H:%M:%S+08:00)"

# 中文文章
ZH_FILE="content/zh-cn/posts/${SLUG}.md"
if [ -f "$ZH_FILE" ]; then
  echo "⚠️  $ZH_FILE 已存在，跳过"
else
  mkdir -p content/zh-cn/posts
  cat > "$ZH_FILE" << EOF
---
title: "${TITLE}"
date: ${DATE}
description: ""
tags: []
categories: []
draft: true
---

在这里写中文内容。

<!--more-->

详细内容...
EOF
  echo "✅ 中文: $ZH_FILE"
fi

# 英文文章
EN_FILE="content/en/posts/${SLUG}.md"
if [ -f "$EN_FILE" ]; then
  echo "⚠️  $EN_FILE 已存在，跳过"
else
  mkdir -p content/en/posts
  cat > "$EN_FILE" << EOF
---
title: "${TITLE}"
date: ${DATE}
description: ""
tags: []
categories: []
draft: true
---

Write your English content here.

<!--more-->

Details...
EOF
  echo "✅ 英文: $EN_FILE"
fi

echo ""
echo "📝 下一步:"
echo "   1. 编辑 $ZH_FILE（中文）"
echo "   2. 编辑 $EN_FILE（英文）"
echo "   3. 改 draft: false 后提交发布"
echo "   4. make preview 本地预览"
