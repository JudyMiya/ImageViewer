# 测试说明

## 当前状态

应用已构建并运行，包含以下功能：
- 拖放图片打开
- 左右箭头键切换图片（使用 NSEvent 全局监听）
- 详细的调试日志输出

## 如何测试

### 1. 准备测试图片

```bash
# 测试图片已创建在 /tmp/test_images/
ls -la /tmp/test_images/
# 应该看到 image1.png, image2.png, image3.png
```

### 2. 测试步骤

1. **打开图片**
   - 将 `/tmp/test_images/image1.png` 拖放到 ImageViewer 窗口中
   - 查看终端输出，应该显示：
     ```
     === openImage called with: image1.png ===
     Found 3 images in directory:
       [0] image1.png
       [1] image2.png
       [2] image3.png
     Current index set to: 0
     ✓ Image loaded successfully
     ```

2. **测试右箭头键**
   - 确保 ImageViewer 窗口处于活动状态
   - 按 **右箭头键**
   - 终端应该显示：
     ```
     Right arrow pressed
     showNextImage called, imageURLs count: 3, currentIndex: 0
     New index: 1
     ```
   - 窗口应该显示 image2.png

3. **测试左箭头键**
   - 按 **左箭头键**
   - 终端应该显示：
     ```
     Left arrow pressed
     showPreviousImage called, imageURLs count: 3, currentIndex: 1
     New index: 0
     ```
   - 窗口应该显示 image1.png

### 3. 查看日志

```bash
# 实时查看应用输出
tail -f /tmp/imageviewer_output.log
```

## 已知问题

如果箭头键不工作，可能的原因：
1. 窗口没有获得焦点 - 点击窗口确保它是活动的
2. NSEvent 监听器没有正确设置 - 检查终端是否有 "Left/Right arrow pressed" 输出

## 技术实现

- 使用 `NSEvent.addLocalMonitorForEvents(matching: .keyDown)` 全局监听键盘事件
- 左箭头键码：123
- 右箭头键码：124
- ViewModel 使用 @MainActor 确保线程安全
