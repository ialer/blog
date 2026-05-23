#!/bin/bash
# 新建双语项目展示页
# 用法: ./scripts/new-project.sh "项目名" "GitHub地址" "技术栈(逗号分隔)"
#
# 示例:
#   ./scripts/new-project.sh "my-tool" "https://github.com/snbar/my-tool" "Go,Docker,API"

set -e
cd "$(dirname "$0")/.."

TITLE="${1:?用法: ./scripts/new-project.sh \"项目名\" \"GitHub地址\" \"技术栈\"}"
GITHUB="${2:-https://github.com/snbar/$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g')}"
TECH="${3:-}"
SLUG=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g; s/[^a-z0-9\-]//g')

# 构建 tech 数组
TECH_YAML=""
if [ -n "$TECH" ]; then
  IFS=',' read -ra TECH_ARR <<< "$TECH"
  TECH_YAML="tech: ["
  for i in "${TECH_ARR[@]}"; do
    TECH_YAML+="\"$(echo $i | xargs)\", "
  done
  TECH_YAML="${TECH_YAML%, }]"
fi

DATE="$(date +%Y-%m-%dT%H:%M:%S+08:00)"

# 中文项目
ZH_FILE="content/zh-cn/projects/${SLUG}.md"
if [ -f "$ZH_FILE" ]; then
  echo "⚠️  $ZH_FILE 已存在，跳过"
else
  mkdir -p content/zh-cn/projects
  cat > "$ZH_FILE" << EOF
---
title: "${TITLE}"
date: ${DATE}
description: "一句话介绍项目"
github: "${GITHUB}"
demo: ""
${TECH_YAML}
draft: true
---

## 简介

项目简介。

## 功能特性

- 特性一
- 特性二

## 快速开始

\`\`\`bash
git clone ${GITHUB}
cd ${SLUG}
\`\`\`

## License

MIT
EOF
  echo "✅ 中文: $ZH_FILE"
fi

# 英文项目
EN_FILE="content/en/projects/${SLUG}.md"
if [ -f "$EN_FILE" ]; then
  echo "⚠️  $EN_FILE 已存在，跳过"
else
  mkdir -p content/en/projects
  cat > "$EN_FILE" << EOF
---
title: "${TITLE}"
date: ${DATE}
description: "One-line project description"
github: "${GITHUB}"
demo: ""
${TECH_YAML}
draft: true
---

## About

Project description.

## Features

- Feature one
- Feature two

## Quick Start

\`\`\`bash
git clone ${GITHUB}
cd ${SLUG}
\`\`\`

## License

MIT
EOF
  echo "✅ 英文: $EN_FILE"
fi

echo ""
echo "📦 下一步:"
echo "   1. 编辑 $ZH_FILE 和 $EN_FILE"
echo "   2. 填入真实 description 和技术栈"
echo "   3. 改 draft: false 后提交发布"
