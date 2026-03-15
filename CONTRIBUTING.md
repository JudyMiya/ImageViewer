# Contributing to ImageViewer

Thank you for your interest in contributing to ImageViewer! This document provides guidelines and instructions for contributing.

## Code of Conduct

By participating in this project, you agree to maintain a respectful and inclusive environment for everyone.

## How to Contribute

### Reporting Bugs

Before creating a bug report, please check existing issues to avoid duplicates.

**When reporting a bug, include:**
- macOS version
- ImageViewer version
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots if applicable

### Suggesting Features

We welcome feature suggestions! Please:
- Check if the feature has already been suggested
- Clearly describe the feature and its benefits
- Provide use cases and examples

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the code style guidelines
   - Write clear, concise commit messages
   - Add tests if applicable
   - Update documentation

4. **Test your changes**
   ```bash
   swift build
   swift test
   ```

5. **Commit your changes**
   ```bash
   git commit -m "feat: add amazing feature"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Open a Pull Request**
   - Provide a clear description
   - Reference related issues
   - Include screenshots for UI changes

## Development Setup

### Prerequisites

- macOS 14.0+
- Xcode 15.0+
- Swift 6.0+

### Building

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/ImageViewer.git
cd ImageViewer

# Build
swift build

# Run
swift run
```

## Code Style

### Swift Style Guide

- Follow [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Use SwiftLint for formatting
- Maximum line length: 120 characters
- Use meaningful variable names
- Add comments for complex logic

### File Organization

- Keep files small (< 400 lines)
- One type per file
- Group related functionality
- Use MARK comments for organization

### Example

```swift
// MARK: - Properties
private let service: SomeService

// MARK: - Initialization
init(service: SomeService) {
    self.service = service
}

// MARK: - Public Methods
func doSomething() {
    // Implementation
}

// MARK: - Private Methods
private func helperMethod() {
    // Implementation
}
```

## Commit Message Convention

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

### Examples

```
feat(ocr): add support for Japanese text recognition

fix(navigation): resolve arrow key conflict in OCR mode

docs(readme): update installation instructions
```

## Testing

- Write unit tests for new features
- Ensure all tests pass before submitting PR
- Aim for 80%+ code coverage

```bash
swift test
```

## Documentation

- Update README.md for user-facing changes
- Add inline comments for complex code
- Update API documentation

## Review Process

1. Maintainers will review your PR
2. Address any feedback or requested changes
3. Once approved, your PR will be merged

## Questions?

Feel free to:
- Open an issue for questions
- Start a discussion in GitHub Discussions
- Reach out to maintainers

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

Thank you for contributing to ImageViewer! 🎉
