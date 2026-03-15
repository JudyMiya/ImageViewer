#!/bin/bash

# Create app icon from PNG

set -e

OUTPUT_ICNS="$1"

if [ -z "$OUTPUT_ICNS" ]; then
    echo "Usage: $0 <output.icns>"
    exit 1
fi

# Create temporary directory
TMP_DIR=$(mktemp -d)
ICONSET="$TMP_DIR/AppIcon.iconset"
mkdir -p "$ICONSET"

# Source icon (you can replace this with your own icon)
SOURCE_ICON="docs/icon.png"

if [ ! -f "$SOURCE_ICON" ]; then
    echo "Creating default icon..."
    # Create a simple icon using Swift
    swift - <<'SWIFT'
import AppKit

let size = NSSize(width: 512, height: 512)
let image = NSImage(size: size)

image.lockFocus()

// Background
let bgColor = NSColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 1.0)
bgColor.setFill()
let bgPath = NSBezierPath(roundedRect: NSRect(origin: .zero, size: size), xRadius: 100, yRadius: 100)
bgPath.fill()

// SF Symbol
if let symbolImage = NSImage(systemSymbolName: "photo.on.rectangle.angled", accessibilityDescription: nil) {
    let symbolConfig = NSImage.SymbolConfiguration(pointSize: 300, weight: .regular)
    let configuredSymbol = symbolImage.withSymbolConfiguration(symbolConfig)

    let symbolSize = configuredSymbol?.size ?? NSSize(width: 300, height: 300)
    let x = (size.width - symbolSize.width) / 2
    let y = (size.height - symbolSize.height) / 2

    NSColor.white.setFill()
    configuredSymbol?.draw(in: NSRect(x: x, y: y, width: symbolSize.width, height: symbolSize.height))
}

image.unlockFocus()

if let tiffData = image.tiffRepresentation,
   let bitmapImage = NSBitmapImageRep(data: tiffData),
   let pngData = bitmapImage.representation(using: .png, properties: [:]) {
    try? pngData.write(to: URL(fileURLWithPath: "docs/icon.png"))
}
SWIFT
    SOURCE_ICON="docs/icon.png"
fi

# Generate different sizes
for size in 16 32 128 256 512; do
    sips -z $size $size "$SOURCE_ICON" --out "$ICONSET/icon_${size}x${size}.png" >/dev/null 2>&1
    if [ $size -ne 16 ]; then
        size2=$((size * 2))
        sips -z $size2 $size2 "$SOURCE_ICON" --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null 2>&1
    fi
done

# Convert to icns
iconutil -c icns "$ICONSET" -o "$OUTPUT_ICNS"

# Clean up
rm -rf "$TMP_DIR"

echo "✓ Icon created at: $OUTPUT_ICNS"
