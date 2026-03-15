#!/bin/bash

# Create DMG installer

set -e

echo "Creating DMG installer..."

# Configuration
APP_NAME="ImageViewer"
VERSION="1.0"
DIST_DIR="dist"
DMG_NAME="$APP_NAME-v$VERSION.dmg"
VOLUME_NAME="$APP_NAME"

# Check if app bundle exists
if [ ! -d "$DIST_DIR/$APP_NAME.app" ]; then
    echo "Error: App bundle not found. Run ./scripts/create-app.sh first."
    exit 1
fi

# Create temporary directory
TMP_DIR=$(mktemp -d)
cp -R "$DIST_DIR/$APP_NAME.app" "$TMP_DIR/"

# Create README
cat > "$TMP_DIR/README.txt" << 'EOF'
ImageViewer - Simple Image Viewer for macOS

Installation:
1. Drag ImageViewer.app to your Applications folder
2. Open from Applications
3. On first launch, right-click and select "Open" to bypass security warning

Features:
✓ Drag and drop to open images
✓ Use arrow keys to navigate
✓ Click arrow buttons to switch images
✓ OCR text recognition (Chinese & English)

System Requirements:
- macOS 14.0 or later

For more information, visit:
https://github.com/yourusername/ImageViewer
EOF

# Create DMG
echo "Creating DMG..."
hdiutil create -volname "$VOLUME_NAME" \
    -srcfolder "$TMP_DIR" \
    -ov -format UDZO \
    "$DIST_DIR/$DMG_NAME"

# Clean up
rm -rf "$TMP_DIR"

echo "✓ DMG created at: $DIST_DIR/$DMG_NAME"
