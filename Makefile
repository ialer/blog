.PHONY: preview new-post new-project build clean help

# 默认 Hugo 版本（Cloudflare Pages 用）
HUGO_VERSION ?= 0.143.1

help: ## 显示帮助
	@echo ""
	@echo "  SNBAR Blog — 常用命令"
	@echo "  ─────────────────────────────────"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'
	@echo ""

preview: ## 本地预览（含草稿）
	hugo server -D --bind 0.0.0.0 --port 1313

build: ## 构建站点
	hugo --minify

new-post: ## 新建文章（交互式）
	@read -p "文章标题: " title; \
	./scripts/new-post.sh "$$title"

new-project: ## 新建项目（交互式）
	@read -p "项目名: " name; \
	read -p "GitHub URL (回车用默认): " url; \
	read -p "技术栈 (逗号分隔): " tech; \
	./scripts/new-project.sh "$$name" "$$url" "$$tech"

deploy: build ## 构建并提示部署
	@echo "✅ 构建完成，输出在 public/"
	@echo "   git add . && git commit && git push 即可自动部署"

clean: ## 清理构建产物
	rm -rf public/ resources/

drafts: ## 列出所有草稿
	@grep -rl "draft: true" content/ 2>/dev/null | sort || echo "没有草稿 🎉"

posts: ## 列出所有已发布文章
	@echo "📝 已发布文章:"
	@find content/zh-cn/posts -name "*.md" ! -name "_*" 2>/dev/null | while read f; do \
		if ! grep -q "draft: true" "$$f" 2>/dev/null; then \
			echo "  $$f"; \
		fi; \
	done

size: ## 查看站点大小
	@du -sh public/ 2>/dev/null || echo "尚未构建（运行 make build）"
