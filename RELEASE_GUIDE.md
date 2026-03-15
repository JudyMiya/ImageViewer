# 发布到 GitHub 指南

## 📋 准备清单

在发布到 GitHub 之前，请确保：

- [x] README.md 已更新
- [x] LICENSE 文件已创建
- [x] CONTRIBUTING.md 已创建
- [x] .gitignore 已配置
- [x] 构建脚本已创建
- [x] GitHub Actions 工作流已配置
- [ ] 截图已添加到 docs/ 目录
- [ ] 替换 README 中的 `yourusername` 为你的 GitHub 用户名

## 🚀 发布步骤

### 1. 创建 GitHub 仓库

1. 访问 https://github.com/new
2. 仓库名称：`ImageViewer`
3. 描述：`A simple and modern image viewer for macOS with OCR support`
4. 选择 Public（公开）
5. **不要**初始化 README、.gitignore 或 LICENSE（我们已经有了）
6. 点击 "Create repository"

### 2. 添加截图

在发布前，添加应用截图：

```bash
# 1. 打开 ImageViewer 应用
# 2. 截取以下截图：
#    - 主界面（显示图片）
#    - OCR 功能使用中
#    - 导航箭头可见

# 3. 保存截图到 docs/ 目录
cp ~/Desktop/screenshot-main.png docs/
cp ~/Desktop/screenshot-ocr.png docs/
cp ~/Desktop/screenshot-nav.png docs/

# 4. 提交截图
git add docs/*.png
git commit -m "docs: add screenshots"
```

### 3. 更新 README

替换 README 中的占位符：

```bash
# 替换 yourusername 为你的 GitHub 用户名
sed -i '' 's/yourusername/YOUR_GITHUB_USERNAME/g' README.md
sed -i '' 's/yourusername/YOUR_GITHUB_USERNAME/g' README_CN.md

git add README.md README_CN.md
git commit -m "docs: update GitHub username"
```

### 4. 初始提交

```bash
cd /Users/didi/ImageViewer

# 添加所有文件
git add .

# 创建初始提交
git commit -m "feat: initial commit - ImageViewer v1.0

Features:
- Image viewing with drag and drop
- Keyboard navigation (arrow keys)
- Click navigation (arrow buttons)
- OCR text recognition (Chinese & English)
- Auto directory loading
- Modern SwiftUI interface"

# 添加远程仓库（替换 YOUR_USERNAME）
git remote add origin https://github.com/YOUR_USERNAME/ImageViewer.git

# 推送到 GitHub
git branch -M main
git push -u origin main
```

### 5. 创建第一个 Release

#### 方式 1：通过 GitHub 网页

1. 访问你的仓库页面
2. 点击右侧的 "Releases"
3. 点击 "Create a new release"
4. 填写信息：
   - Tag: `v1.0.0`
   - Release title: `ImageViewer v1.0.0`
   - Description: 复制下面的内容

```markdown
## 🎉 ImageViewer v1.0.0

首个正式版本发布！

### ✨ 功能特性

- 🖼️ 简洁的图片浏览
- ⌨️ 键盘导航（左右箭头键）
- 🖱️ 点击导航（左右箭头按钮）
- 📝 OCR 文字识别（支持中英文）
- 📁 自动加载同目录图片
- 🎨 现代化 SwiftUI 界面

### 📦 下载

- **ImageViewer-v1.0.dmg** - macOS 安装包（推荐）
- **ImageViewer-v1.0.zip** - 便携版本

### 📋 系统要求

- macOS 14.0 或更高版本

### 🐛 已知问题

- 首次启动需要手动安全批准

### 📝 安装说明

1. 下载 DMG 或 ZIP 文件
2. 双击打开（DMG）或解压（ZIP）
3. 将应用拖到应用程序文件夹
4. 首次打开时右键选择"打开"

完整文档请查看 [README](https://github.com/YOUR_USERNAME/ImageViewer/blob/main/README_CN.md)
```

5. 上传文件：
   - 从桌面拖放 `ImageViewer-v1.0.dmg`
   - 从桌面拖放 `ImageViewer-v1.0.zip`

6. 点击 "Publish release"

#### 方式 2：通过命令行

```bash
# 安装 GitHub CLI（如果还没有）
brew install gh

# 登录
gh auth login

# 创建 release
gh release create v1.0.0 \
  ~/Desktop/ImageViewer-v1.0.dmg \
  ~/Desktop/ImageViewer-v1.0.zip \
  --title "ImageViewer v1.0.0" \
  --notes "首个正式版本发布！查看 README 了解详情。"
```

### 6. 配置仓库设置

1. **添加主题标签**：
   - 访问仓库主页
   - 点击右侧的齿轮图标（About）
   - 添加标签：`macos`, `swift`, `swiftui`, `image-viewer`, `ocr`, `vision-framework`

2. **启用 Discussions**（可选）：
   - Settings > General > Features
   - 勾选 "Discussions"

3. **设置 GitHub Pages**（可选）：
   - Settings > Pages
   - Source: Deploy from a branch
   - Branch: main / docs

4. **添加仓库描述**：
   ```
   A simple and modern image viewer for macOS with OCR support
   ```

### 7. 推广你的项目

1. **在社交媒体分享**：
   - Twitter/X
   - Reddit (r/swift, r/macapps)
   - Hacker News

2. **提交到目录**：
   - [Awesome macOS](https://github.com/iCHAIT/awesome-macOS)
   - [Awesome Swift](https://github.com/matteocrippa/awesome-swift)

3. **写博客文章**：
   - 介绍开发过程
   - 分享技术细节

## 📝 后续维护

### 处理 Issues

```bash
# 查看 issues
gh issue list

# 创建新 issue
gh issue create
```

### 接受 Pull Requests

1. 审查代码
2. 测试更改
3. 合并或请求修改

### 发布新版本

```bash
# 更新版本号
# 编辑 Package.swift 和 Info.plist

# 提交更改
git add .
git commit -m "chore: bump version to 1.1.0"
git push

# 创建新 tag
git tag v1.1.0
git push origin v1.1.0

# GitHub Actions 会自动构建和发布
```

## 🎯 下一步

- [ ] 添加更多截图
- [ ] 录制演示视频
- [ ] 创建项目网站
- [ ] 添加更多语言支持
- [ ] 收集用户反馈
- [ ] 实现路线图功能

## 💡 提示

- 定期更新 README
- 及时回复 issues 和 PR
- 保持代码质量
- 欢迎贡献者
- 感谢支持者

祝你的开源项目成功！🎉
