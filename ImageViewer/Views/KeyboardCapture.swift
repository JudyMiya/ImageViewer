import AppKit
import SwiftUI

/// Custom NSView that captures keyboard events
final class KeyboardCaptureView: NSView {
    var onLeftArrow: (() -> Void)?
    var onRightArrow: (() -> Void)?

    override var acceptsFirstResponder: Bool {
        print("acceptsFirstResponder called: returning true")
        return true
    }

    override func becomeFirstResponder() -> Bool {
        print("✓ KeyboardCaptureView became first responder")
        return true
    }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        if window != nil {
            print("KeyboardCaptureView added to window")
            // Try to become first responder
            DispatchQueue.main.async {
                self.window?.makeFirstResponder(self)
                print("Attempted to make KeyboardCaptureView first responder")
            }
        }
    }

    override func keyDown(with event: NSEvent) {
        print("✓ KeyboardCaptureView keyDown: \(event.keyCode)")

        switch event.keyCode {
        case 123: // Left arrow
            print("✓ Left arrow detected in KeyboardCaptureView")
            onLeftArrow?()
        case 124: // Right arrow
            print("✓ Right arrow detected in KeyboardCaptureView")
            onRightArrow?()
        default:
            print("Other key: \(event.keyCode)")
            super.keyDown(with: event)
        }
    }

    override func mouseDown(with event: NSEvent) {
        print("Mouse clicked in KeyboardCaptureView")
        window?.makeFirstResponder(self)
        super.mouseDown(with: event)
    }
}

/// SwiftUI wrapper for KeyboardCaptureView
struct KeyboardCapture: NSViewRepresentable {
    let onLeftArrow: () -> Void
    let onRightArrow: () -> Void

    func makeNSView(context: Context) -> KeyboardCaptureView {
        let view = KeyboardCaptureView()
        view.onLeftArrow = onLeftArrow
        view.onRightArrow = onRightArrow

        print("KeyboardCapture makeNSView called")

        return view
    }

    func updateNSView(_ nsView: KeyboardCaptureView, context: Context) {
        nsView.onLeftArrow = onLeftArrow
        nsView.onRightArrow = onRightArrow
    }
}
