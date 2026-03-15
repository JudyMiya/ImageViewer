# ImageViewer

<div align="center">

![ImageViewer Icon](docs/icon.png)

一个简洁、现代的 macOS 图片浏览器，支持 OCR 文字识别

[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-macOS%2014.0+-blue.svg)](https://www.apple.com/macos/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

[English](README.md) | [中文](README_CN.md)

</div>

## ✨ Features

- 🖼️ **Simple Image Viewing** - Drag and drop to open images
- ⌨️ **Keyboard Navigation** - Use arrow keys to switch between images
- 🖱️ **Click Navigation** - Click arrow buttons on left/right sides
- 📝 **OCR Text Recognition** - Select any region to recognize text (Chinese & English)
- 📁 **Auto Directory Loading** - Automatically loads all images in the same folder
- 🎨 **Modern UI** - Clean interface with filename display
- 🚀 **Lightweight** - Only ~500 KB, fast and efficient

## 📸 Screenshots

### Main Interface
![Main Interface](docs/screenshot-main.png)

### OCR Feature
![OCR Feature](docs/screenshot-ocr.png)

### Navigation Arrows
![Navigation](docs/screenshot-nav.png)

## 🚀 Quick Start

### Download

Download the latest release from [Releases](https://github.com/JudyMiya/ImageViewer/releases):
- `ImageViewer-v1.0.dmg` - macOS installer (recommended)
- `ImageViewer-v1.0.zip` - Portable version

### Installation

#### Using DMG (Recommended)
1. Download `ImageViewer-v1.0.dmg`
2. Double-click to open
3. Drag `ImageViewer.app` to Applications folder
4. Open from Applications

#### Using ZIP
1. Download `ImageViewer-v1.0.zip`
2. Extract the archive
3. Move `ImageViewer.app` to Applications folder
4. Open from Applications

### First Launch

⚠️ **Important**: On first launch, macOS may show "Cannot verify developer" warning.

**Solution**:
1. Right-click on `ImageViewer.app`
2. Select "Open"
3. Click "Open" in the dialog

Or:
1. Go to System Settings > Privacy & Security
2. Find the blocked app
3. Click "Open Anyway"

## 📖 Usage

### Basic Operations

- **Open Image**: Drag and drop an image file into the window
- **Next Image**: Press `→` or click right arrow button
- **Previous Image**: Press `←` or click left arrow button
- **View Filename**: Displayed at the top of the window

### OCR Text Recognition

1. Open an image
2. Click the "OCR" button in the top-right corner
3. Drag to select the text region on the image
4. Click "Recognize Text"
5. View results in the popup window
6. Click "Copy to Clipboard" to copy the text

**Supported Languages**: Chinese (Simplified & Traditional), English

### Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `←` | Previous image |
| `→` | Next image |

## 🛠️ Build from Source

### Requirements

- macOS 14.0 or later
- Xcode 15.0 or later
- Swift 6.0 or later

### Build Steps

```bash
# Clone the repository
git clone https://github.com/JudyMiya/ImageViewer.git
cd ImageViewer

# Build debug version
swift build

# Build release version
swift build -c release

# Run
swift run
```

### Create Distribution Package

```bash
# Build release version
swift build -c release

# Create .app bundle
./scripts/create-app.sh

# Create DMG installer
./scripts/create-dmg.sh
```

## 🏗️ Architecture

### Tech Stack

- **Language**: Swift 6.0
- **UI Framework**: SwiftUI
- **OCR**: Apple Vision Framework
- **Architecture**: MVVM + Protocol-based Dependency Injection
- **Concurrency**: Swift Concurrency (async/await, @MainActor)

### Project Structure

```
ImageViewer/
├── App/
│   └── ImageViewerApp.swift          # App entry point
├── Views/
│   ├── ImageViewerView.swift         # Main view
│   ├── SelectionOverlay.swift        # OCR selection overlay
│   └── KeyboardCapture.swift         # Keyboard event handling
├── ViewModels/
│   └── ImageViewModel.swift          # View model (@Observable)
└── Services/
    ├── FileSystemService.swift       # File system operations
    ├── ImageLoaderService.swift      # Image loading
    └── OCRService.swift              # OCR text recognition
```

### Key Features

- **Protocol-based DI**: All external dependencies abstracted through protocols
- **MVVM Pattern**: ViewModel uses `@Observable` macro
- **Swift 6 Strict Concurrency**: `@MainActor`, `Sendable` for thread safety
- **Small Files**: Each file < 400 lines, organized by feature

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

### Ways to Contribute

1. 🐛 **Report Bugs** - Open an issue with detailed description
2. 💡 **Suggest Features** - Share your ideas in issues
3. 📝 **Improve Documentation** - Fix typos, add examples
4. 🔧 **Submit Pull Requests** - Fix bugs or add features

### Development Workflow

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Write tests if applicable
5. Commit your changes (`git commit -m 'feat: add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### Commit Message Convention

Follow [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `refactor:` - Code refactoring
- `test:` - Adding tests
- `chore:` - Maintenance tasks

### Code Style

- Follow Swift API Design Guidelines
- Use SwiftLint for code formatting
- Keep files small (< 400 lines)
- Write clear, self-documenting code
- Add comments for complex logic

## 📋 Roadmap

- [ ] Support for more image formats (RAW, SVG)
- [ ] Batch OCR for multiple images
- [ ] Image editing features (crop, rotate, adjust)
- [ ] Slideshow mode
- [ ] Favorites/Collections
- [ ] Cloud storage integration (iCloud, Dropbox)
- [ ] Keyboard shortcuts customization
- [ ] Dark mode optimization
- [ ] Multi-language UI (Chinese, Japanese, etc.)

## 🐛 Known Issues

- OCR selection may not work on some image formats
- First launch requires manual security approval

See [Issues](https://github.com/JudyMiya/ImageViewer/issues) for more details.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Built with [Swift](https://swift.org)
- OCR powered by [Apple Vision Framework](https://developer.apple.com/documentation/vision)
- Icons from [SF Symbols](https://developer.apple.com/sf-symbols/)

## 📞 Contact

- **Issues**: [GitHub Issues](https://github.com/JudyMiya/ImageViewer/issues)
- **Discussions**: [GitHub Discussions](https://github.com/JudyMiya/ImageViewer/discussions)

## ⭐ Star History

If you find this project helpful, please consider giving it a star!

[![Star History Chart](https://api.star-history.com/svg?repos=JudyMiya/ImageViewer&type=Date)](https://star-history.com/#JudyMiya/ImageViewer&Date)

---

Made with ❤️ by the ImageViewer community
