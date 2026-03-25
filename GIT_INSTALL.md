# Git 安装与配置指南

## 第一步：安装 Git

由于你的系统还没有安装 Git，需要先安装 Git。

### 下载 Git

访问 Git 官方网站下载安装包：
https://git-scm.com/download/win

选择 **Windows** 版本下载。

### 安装 Git

1. 双击下载的安装包（Git-*.exe）
2. 点击 "Next" 进行安装
3. 安装选项建议：
   - 选择 "Git from the command line and also from 3rd-party software"
   - 选择 "Use Git from the Windows Command Prompt"
   - 其他选项默认即可
4. 完成安装

### 验证安装

打开 **新的 PowerShell 窗口**，运行：

```powershell
git --version
```

看到版本号（如 `git version 2.x.x`）就说明安装成功。

---

## 第二步：配置 Git 用户信息

安装完成后，配置 Git 用户信息（必须与 GitHub 账号一致）：

```powershell
git config --global user.name "wangjunxin"
git config --global user.email "你的GitHub邮箱"
```

**重要**：将 `你的GitHub邮箱` 替换为你 GitHub 账号的邮箱地址。

---

## 第三步：推送到 GitHub

配置好 Git 后，运行以下命令：

```powershell
# 进入博客目录
cd c:/Users/杨晓华/WorkBuddy/20260325160910/blog

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交代码
git commit -m "Initial commit: Hexo blog with Butterfly theme"

# 添加远程仓库
git remote add origin https://github.com/wangjunxin/wangjunxin.github.io.git

# 推送到 GitHub（可能会要求登录）
git branch -M main
git push -u origin main
```

### 推送时可能遇到的问题

1. **用户名和密码**：GitHub 已不再支持密码登录，需要使用 **Personal Access Token**（个人访问令牌）
   
   生成令牌步骤：
   - 访问：https://github.com/settings/tokens
   - 点击 "Generate new token" → "Generate new token (classic)"
   - 勾选 `repo` 权限
   - 生成后复制令牌
   - 推送时用户名填 `wangjunxin`，密码填这个令牌

2. **或者使用 SSH**（更方便）：
   ```powershell
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```
   然后将公钥添加到 GitHub Settings → SSH and GPG keys

---

## 第四步：查看部署状态

推送成功后：
1. 访问你的仓库：https://github.com/wangjunxin/wangjunxin.github.io
2. 点击 **Actions** 标签查看部署进度
3. 部署成功后，访问：https://wangjunxin.github.io

---

## 安装完成后的操作

安装好 Git 后，**告诉我在此页面已完成 Git 安装**，我会继续帮你推送代码！

---

## 注意事项

- 安装 Git 后需要**重新打开新的 PowerShell 窗口**才能使用 git 命令
- 如果推送失败，检查 GitHub 仓库地址是否正确
- GitHub Actions 部署通常需要 1-3 分钟完成
