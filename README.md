# SNBAR Blog

个人博客 — 开源项目、技术笔记、工程实践

🌐 [non.snbar.top](https://non.snbar.top)

## 快速开始

### 写文章（最常用）

```bash
# 新建中英双语文章（自动生成两个文件）
./scripts/new-post.sh "文章标题"

# 或用 make
make new-post
```

生成文件：
- `content/zh-cn/posts/文章标题.md`（中文）
- `content/en/posts/文章标题.md`（英文）

编辑后把 `draft: true` 改成 `draft: false`，提交即发布。

### 新建项目

```bash
./scripts/new-project.sh "项目名" "https://github.com/snbar/项目名" "Go,Docker"
```

### 本地预览

```bash
make preview
# 打开 http://localhost:1313
```

### 发布

```bash
git add .
git commit -m "new post: 文章标题"
git push
# Cloudflare Pages 自动构建部署
```

## 全部命令

```
make help           # 显示帮助
make new-post       # 新建文章（交互式）
make new-project    # 新建项目（交互式）
make preview        # 本地预览（含草稿）
make build          # 构建站点
make deploy         # 构建并提示部署
make drafts         # 列出所有草稿
make posts          # 列出已发布文章
make clean          # 清理构建产物
```

## 目录结构

```
blog/
├── hugo.toml                  # 站点配置（改这里改标题、描述、菜单等）
├── Makefile                   # 快捷命令
├── scripts/
│   ├── new-post.sh            # 新建文章脚本
│   └── new-project.sh         # 新建项目脚本
├── content/
│   ├── zh-cn/                 # 中文内容
│   │   ├── posts/             # 文章
│   │   ├── projects/          # 项目
│   │   └── donate/            # 捐助页
│   └── en/                    # 英文内容（同结构）
├── themes/techlog/            # 主题（一般不用改）
├── static/images/             # 图片、收款码等静态资源
└── archetypes/                # 文章/项目模板
```

## 日常写作流程

```
1. make new-post               → 输入标题，自动生成中英文文件
2. 编辑 content/zh-cn/posts/xxx.md  → 写中文内容
3. 编辑 content/en/posts/xxx.md     → 写英文内容
4. 改 draft: false             → 标记为已发布
5. make preview                → 本地预览确认
6. git add . && git push       → 自动部署上线
```

## 配置说明

编辑 `hugo.toml`：

| 配置项 | 说明 |
|---|---|
| `baseURL` | 站点地址 |
| `params.description_zh/en` | 首页描述 |
| `params.github` | GitHub 地址 |
| `params.ko_fi` | Ko-fi 用户名（留空隐藏） |
| `params.wechat_pay` | 微信收款码路径（取消注释启用） |
| `params.alipay` | 支付宝收款码路径（取消注释启用） |

## 部署（Cloudflare Pages）

构建设置：

| 配置项 | 值 |
|---|---|
| Framework preset | Hugo |
| Build command | `hugo --minify` |
| Build output directory | `public` |
| Environment variable | `HUGO_VERSION` = `0.143.1` |

## License

MIT
