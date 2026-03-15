import SwiftUI
import AppKit

/// NSView for handling mouse drag selection
final class SelectionView: NSView {
    var onSelectionChanged: ((CGRect?) -> Void)?
    private var startPoint: CGPoint?
    private var currentRect: CGRect?

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        wantsLayer = true
        layer?.backgroundColor = NSColor.clear.cgColor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func mouseDown(with event: NSEvent) {
        let location = convert(event.locationInWindow, from: nil)
        startPoint = location
        currentRect = nil
        print("Mouse down at: \(location)")
        needsDisplay = true
    }

    override func mouseDragged(with event: NSEvent) {
        guard let start = startPoint else { return }
        let location = convert(event.locationInWindow, from: nil)

        let x = min(start.x, location.x)
        let y = min(start.y, location.y)
        let width = abs(location.x - start.x)
        let height = abs(location.y - start.y)

        currentRect = CGRect(x: x, y: y, width: width, height: height)
        print("Dragging: \(currentRect!)")

        // Convert to normalized coordinates
        let normalizedRect = CGRect(
            x: x / bounds.width,
            y: y / bounds.height,
            width: width / bounds.width,
            height: height / bounds.height
        )
        onSelectionChanged?(normalizedRect)

        needsDisplay = true
    }

    override func mouseUp(with event: NSEvent) {
        print("Mouse up")
        startPoint = nil
    }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)

        guard let rect = currentRect else { return }

        // Draw selection rectangle
        NSColor.blue.withAlphaComponent(0.2).setFill()
        NSBezierPath(rect: rect).fill()

        NSColor.blue.setStroke()
        let border = NSBezierPath(rect: rect)
        border.lineWidth = 3
        border.stroke()
    }
}

/// SwiftUI wrapper for SelectionView
struct SelectionOverlay: NSViewRepresentable {
    @Binding var selectionRect: CGRect?

    func makeNSView(context: Context) -> SelectionView {
        let view = SelectionView()
        view.onSelectionChanged = { rect in
            selectionRect = rect
        }
        return view
    }

    func updateNSView(_ nsView: SelectionView, context: Context) {
        // Update if needed
    }
}
