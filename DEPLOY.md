# 🚀 博客部署指南

## 本地预览

在博客目录下运行以下命令：

```bash
hexo clean
hexo generate
hexo server
```

然后访问：http://localhost:4000

## 部署到 GitHub Pages

### 步骤 1：创建 GitHub 仓库

1. 登录 GitHub
2. 创建一个新仓库，命名为 `wangjunxin.github.io`（必须是你的用户名）
3. 设置为 Public

### 步骤 2：配置 GitHub Pages

1. 进入仓库设置：Settings → Pages
2. Source 选择：GitHub Actions
3. GitHub Actions 会自动根据 `.github/workflows/deploy.yml` 进行部署

### 步骤 3：推送代码到 GitHub

```bash
# 初始化 Git 仓库（如果还没有）
git init

# 添加远程仓库
git remote add origin https://github.com/wangjunxin/wangjunxin.github.io.git

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Hexo blog with Butterfly theme"

# 推送到 GitHub
git branch -M main
git push -u origin main
```

### 步骤 4：查看部署状态

1. 进入仓库的 Actions 标签页
2. 查看部署进度
3. 部署成功后，访问：https://wangjunxin.github.io

## 日常写作流程

### 创建新文章

```bash
hexo new "文章标题"
```

这会在 `source/_posts/` 目录下创建一个新的 Markdown 文件。

### 编辑文章

使用你喜欢的编辑器编辑 Markdown 文件。

### 本地预览

```bash
hexo clean
hexo generate
hexo server
```

### 部署更新

```bash
git add .
git commit -m "Update: 你的更新说明"
git push
```

GitHub Actions 会自动部署更新到 GitHub Pages。

## 常用命令

| 命令 | 说明 |
|------|------|
| `hexo new "标题"` | 创建新文章 |
| `hexo new page "about"` | 创建新页面 |
| `hexo generate` | 生成静态文件（可简写为 hexo g） |
| `hexo server` | 启动本地服务器（可简写为 hexo s） |
| `hexo clean` | 清除缓存和生成的文件 |
| `hexo deploy` | 部署到远程服务器（如果配置了 deploy） |

## 文章 Front Matter 格式

```yaml
---
title: 文章标题
date: 2026-03-25 16:00:00
tags:
  - 标签1
  - 标签2
categories:
  - 分类
cover: /img/cover.jpg
toc: true
---
```

## 自定义配置

- 博客主配置：`_config.yml`
- 主题配置：`_config.butterfly.yml`

## 注意事项

1. **图片资源**：将图片放在 `source/img/` 目录下
2. **封面图**：在文章 Front Matter 中设置 `cover` 字段
3. **标签和分类**：自动生成页面，无需手动创建
4. **暗黑模式**：自动根据系统设置切换（也可在主题配置中手动设置）

## 需要帮助？

- Hexo 官方文档：https://hexo.io/zh-cn/docs/
- Butterfly 主题文档：https://butterfly.js.org/
- GitHub Pages 文档：https://docs.github.com/pages
