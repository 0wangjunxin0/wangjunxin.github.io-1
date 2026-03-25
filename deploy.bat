@echo off
REM 博客部署脚本
REM 请确保已经安装了 Git

echo 正在初始化 Git 仓库...
git init

echo 正在配置用户信息...
git config user.name "wangjunxin"
git config user.email "wangjunxin@users.noreply.github.com"

echo 正在添加远程仓库...
git remote add origin https://github.com/wangjunxin/wangjunxin.github.io.git

echo 正在添加所有文件...
git add .

echo 正在提交代码...
git commit -m "Initial commit: Hexo blog with Butterfly theme"

echo 正在推送到 GitHub...
git branch -M main
git push -u origin main

echo.
echo ===================================
echo 部署完成！
echo 请访问以下链接查看部署状态：
echo https://github.com/wangjunxin/wangjunxin.github.io/actions
echo ===================================
echo.
echo 博客上线后，访问：https://wangjunxin.github.io
pause
