#!/bin/bash

# Quick start script for publishing to GitHub

set -e

echo "🚀 ImageViewer GitHub 发布助手"
echo "================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "❌ 错误：不是 git 仓库"
    echo "请先运行：git init"
    exit 1
fi

# Get GitHub username
echo "📝 请输入你的 GitHub 用户名："
read -r GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ 用户名不能为空"
    exit 1
fi

echo ""
echo "✅ GitHub 用户名：$GITHUB_USERNAME"
echo ""

# Update README files
echo "📝 更新 README 文件..."
sed -i '' "s/yourusername/$GITHUB_USERNAME/g" README.md
sed -i '' "s/yourusername/$GITHUB_USERNAME/g" README_CN.md
echo "✅ README 已更新"

# Check for screenshots
echo ""
echo "📸 检查截图..."
if [ ! -f "docs/screenshot-main.png" ] || [ ! -f "docs/screenshot-ocr.png" ] || [ ! -f "docs/screenshot-nav.png" ]; then
    echo "⚠️  警告：缺少截图文件"
    echo "   请添加以下截图到 docs/ 目录："
    echo "   - screenshot-main.png"
    echo "   - screenshot-ocr.png"
    echo "   - screenshot-nav.png"
    echo ""
    echo "是否继续？(y/n)"
    read -r CONTINUE
    if [ "$CONTINUE" != "y" ]; then
        echo "已取消"
        exit 0
    fi
else
    echo "✅ 截图文件已就绪"
fi

# Git add and commit
echo ""
echo "📦 准备提交..."
git add .

echo ""
echo "请输入提交信息（留空使用默认）："
read -r COMMIT_MSG

if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="feat: initial commit - ImageViewer v1.0

Features:
- Image viewing with drag and drop
- Keyboard navigation (arrow keys)
- Click navigation (arrow buttons)
- OCR text recognition (Chinese & English)
- Auto directory loading
- Modern SwiftUI interface"
fi

git commit -m "$COMMIT_MSG"
echo "✅ 已创建提交"

# Add remote
echo ""
echo "🔗 添加远程仓库..."
REPO_URL="https://github.com/$GITHUB_USERNAME/ImageViewer.git"

if git remote | grep -q origin; then
    echo "⚠️  远程仓库 'origin' 已存在"
    echo "是否更新为 $REPO_URL？(y/n)"
    read -r UPDATE_REMOTE
    if [ "$UPDATE_REMOTE" = "y" ]; then
        git remote set-url origin "$REPO_URL"
        echo "✅ 远程仓库已更新"
    fi
else
    git remote add origin "$REPO_URL"
    echo "✅ 远程仓库已添加"
fi

# Push to GitHub
echo ""
echo "🚀 准备推送到 GitHub..."
echo "仓库地址：$REPO_URL"
echo ""
echo "⚠️  请确保你已经在 GitHub 上创建了仓库：ImageViewer"
echo "   访问：https://github.com/new"
echo ""
echo "是否现在推送？(y/n)"
read -r PUSH_NOW

if [ "$PUSH_NOW" = "y" ]; then
    git branch -M main
    git push -u origin main
    echo ""
    echo "✅ 已推送到 GitHub！"
    echo ""
    echo "🎉 下一步："
    echo "1. 访问：https://github.com/$GITHUB_USERNAME/ImageViewer"
    echo "2. 添加截图（如果还没有）"
    echo "3. 创建第一个 Release"
    echo "4. 查看 RELEASE_GUIDE.md 了解详细步骤"
else
    echo ""
    echo "📝 手动推送命令："
    echo "   git branch -M main"
    echo "   git push -u origin main"
fi

echo ""
echo "✨ 完成！"
