# ImageViewer

<div align="center">

![ImageViewer Icon](docs/icon.png)

一个简洁、现代的 macOS 图片浏览器，支持 OCR 文字识别

[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-macOS%2014.0+-blue.svg)](https://www.apple.com/macos/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

[English](README.md) | [中文](README_CN.md)

</div>

## ✨ 功能特性

- 🖼️ **简洁的图片浏览** - 拖放打开图片
- ⌨️ **键盘导航** - 使用左右箭头键切换图片
- 🖱️ **点击导航** - 点击左右两侧的箭头按钮切换
- 📝 **OCR 文字识别** - 选择任意区域识别文字（支持中英文）
- 📁 **自动加载目录** - 自动加载同文件夹下的所有图片
- 🎨 **现代化界面** - 简洁的界面，显示文件名
- 🚀 **轻量级** - 仅 ~500 KB，快速高效

## 📸 截图

### 主界面
![主界面](docs/screenshot-main.png)

### OCR 功能
![OCR 功能](docs/screenshot-ocr.png)

### 导航箭头
![导航](docs/screenshot-nav.png)

## 🚀 快速开始

### 下载

从 [Releases](https://github.com/JudyMiya/ImageViewer/releases) 下载最新版本：
- `ImageViewer-v1.0.dmg` - macOS 安装包（推荐）
- `ImageViewer-v1.0.zip` - 便携版本

### 安装

#### 使用 DMG（推荐）
1. 下载 `ImageViewer-v1.0.dmg`
2. 双击打开
3. 将 `ImageViewer.app` 拖到应用程序文件夹
4. 从应用程序打开

#### 使用 ZIP
1. 下载 `ImageViewer-v1.0.zip`
2. 解压缩
3. 将 `ImageViewer.app` 移到应用程序文件夹
4. 从应用程序打开

### 首次启动

⚠️ **重要**：首次启动时，macOS 可能会显示"无法验证开发者"警告。

**解决方法**：
1. 右键点击 `ImageViewer.app`
2. 选择"打开"
3. 在对话框中点击"打开"

或者：
1. 打开系统设置 > 隐私与安全性
2. 找到被阻止的应用
3. 点击"仍要打开"

## 📖 使用说明

### 基本操作

- **打开图片**：将图片文件拖放到窗口中
- **下一张**：按 `→` 键或点击右侧箭头按钮
- **上一张**：按 `←` 键或点击左侧箭头按钮
- **查看文件名**：显示在窗口顶部

### OCR 文字识别

1. 打开图片
2. 点击右上角的"OCR"按钮
3. 在图片上拖动选择文字区域
4. 点击"Recognize Text"
5. 在弹窗中查看识别结果
6. 点击"Copy to Clipboard"复制文字

**支持语言**：中文（简体和繁体）、英文

### 键盘快捷键

| 按键 | 功能 |
|-----|------|
| `←` | 上一张图片 |
| `→` | 下一张图片 |

## 🛠️ 从源码构建

### 系统要求

- macOS 14.0 或更高版本
- Xcode 15.0 或更高版本
- Swift 6.0 或更高版本

### 构建步骤

```bash
# 克隆仓库
git clone https://github.com/JudyMiya/ImageViewer.git
cd ImageViewer

# 构建调试版本
swift build

# 构建发布版本
swift build -c release

# 运行
swift run
```

### 创建分发包

```bash
# 构建发布版本
swift build -c release

# 创建 .app 包
./scripts/create-app.sh

# 创建 DMG 安装包
./scripts/create-dmg.sh
```

## 🏗️ 架构设计

### 技术栈

- **语言**：Swift 6.0
- **UI 框架**：SwiftUI
- **OCR**：Apple Vision Framework
- **架构**：MVVM + 基于协议的依赖注入
- **并发**：Swift Concurrency (async/await, @MainActor)

### 项目结构

```
ImageViewer/
├── App/
│   └── ImageViewerApp.swift          # 应用入口
├── Views/
│   ├── ImageViewerView.swift         # 主视图
│   ├── SelectionOverlay.swift        # OCR 选择覆盖层
│   └── KeyboardCapture.swift         # 键盘事件处理
├── ViewModels/
│   └── ImageViewModel.swift          # 视图模型 (@Observable)
└── Services/
    ├── FileSystemService.swift       # 文件系统操作
    ├── ImageLoaderService.swift      # 图片加载
    └── OCRService.swift              # OCR 文字识别
```

### 核心特性

- **基于协议的依赖注入**：所有外部依赖通过协议抽象
- **MVVM 模式**：ViewModel 使用 `@Observable` 宏
- **Swift 6 严格并发**：使用 `@MainActor`、`Sendable` 确保线程安全
- **小文件原则**：每个文件 < 400 行，按功能组织

## 🤝 贡献指南

欢迎贡献！以下是你可以帮助的方式：

### 贡献方式

1. 🐛 **报告 Bug** - 在 Issues 中详细描述问题
2. 💡 **建议功能** - 在 Issues 中分享你的想法
3. 📝 **改进文档** - 修复错别字、添加示例
4. 🔧 **提交 Pull Request** - 修复 Bug 或添加功能

### 开发流程

1. Fork 本仓库
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 进行修改
4. 如适用，编写测试
5. 提交更改 (`git commit -m 'feat: 添加某个功能'`)
6. 推送到分支 (`git push origin feature/amazing-feature`)
7. 开启 Pull Request

### 提交信息规范

遵循 [Conventional Commits](https://www.conventionalcommits.org/)：

- `feat:` - 新功能
- `fix:` - Bug 修复
- `docs:` - 文档更改
- `refactor:` - 代码重构
- `test:` - 添加测试
- `chore:` - 维护任务

### 代码风格

- 遵循 Swift API 设计指南
- 使用 SwiftLint 进行代码格式化
- 保持文件小巧（< 400 行）
- 编写清晰、自文档化的代码
- 为复杂逻辑添加注释

## 📋 开发路线图

- [ ] 支持更多图片格式（RAW、SVG）
- [ ] 批量 OCR 多张图片
- [ ] 图片编辑功能（裁剪、旋转、调整）
- [ ] 幻灯片模式
- [ ] 收藏夹/集合
- [ ] 云存储集成（iCloud、Dropbox）
- [ ] 自定义键盘快捷键
- [ ] 深色模式优化
- [ ] 多语言界面（中文、日文等）

## 🐛 已知问题

- 某些图片格式的 OCR 选择可能无法工作
- 首次启动需要手动安全批准

查看 [Issues](https://github.com/JudyMiya/ImageViewer/issues) 了解更多详情。

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- 使用 [Swift](https://swift.org) 构建
- OCR 由 [Apple Vision Framework](https://developer.apple.com/documentation/vision) 提供支持
- 图标来自 [SF Symbols](https://developer.apple.com/sf-symbols/)

## 📞 联系方式

- **Issues**：[GitHub Issues](https://github.com/JudyMiya/ImageViewer/issues)
- **讨论**：[GitHub Discussions](https://github.com/JudyMiya/ImageViewer/discussions)

## ⭐ Star 历史

如果你觉得这个项目有帮助，请考虑给它一个 star！

[![Star History Chart](https://api.star-history.com/svg?repos=JudyMiya/ImageViewer&type=Date)](https://star-history.com/#JudyMiya/ImageViewer&Date)

---

由 ImageViewer 社区用 ❤️ 制作
