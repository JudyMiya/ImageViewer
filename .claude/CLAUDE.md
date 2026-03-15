# ImageViewer - macOS 图片浏览应用

## 项目概述

一个简洁的 macOS 图片浏览应用，支持通过键盘箭头快速切换同文件夹下的图片。

## 技术栈

- **语言**: Swift 6.0+
- **UI 框架**: SwiftUI
- **测试框架**: Swift Testing
- **并发**: Swift Concurrency (async/await, actors)
- **架构**: MVVM + Protocol-based DI

## 关键规则

### 代码组织
- 使用协议抽象外部依赖（文件系统、图片加载）
- ViewModels 使用 @Observable（不是 ObservableObject）
- 小文件原则：每个文件 < 400 行
- 按功能组织，不按类型

### 测试要求
- **最低覆盖率**: 80%
- **TDD 工作流**: 先写测试，再实现
- 使用 Swift Testing (@Test, #expect)
- 所有服务必须有 mock 实现用于测试

### 安全
- 文件系统访问需要用户授权
- 验证文件类型（仅允许图片格式）
- 错误处理：不暴露敏感路径信息

### 性能
- 使用 LazyVStack 显示图片列表
- 预加载相邻图片（前后各 1 张）
- 大图片使用缩略图

## 可用命令

- `/tdd` - 测试驱动开发工作流
- `/code-review` - 代码质量审查
- `/e2e` - 生成和运行 UI 测试
- `/build-fix` - 修复构建错误
- `/learn` - 从会话中提取模式

## Git 工作流

- 提交格式: `<type>: <description>`
- Types: feat, fix, refactor, test, docs, chore
- 每个功能一个分支
- PR 前运行所有测试
