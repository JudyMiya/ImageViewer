import SwiftUI
import AppKit

@main
struct ImageViewerApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .defaultSize(width: 800, height: 600)
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationWillFinishLaunching(_ notification: Notification) {
        // Set activation policy before app finishes launching
        NSApp.setActivationPolicy(.regular)
        print("=== Application Will Finish Launching ===")
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        print("=== Application Did Finish Launching ===")

        // Activate the app and bring to front
        NSApp.activate(ignoringOtherApps: true)

        // Make sure windows can become key
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            if let window = NSApp.windows.first {
                window.makeKeyAndOrderFront(nil)
                window.level = .normal
                window.collectionBehavior = [.canJoinAllSpaces, .fullScreenPrimary]
                print("✓ Window activated: \(window)")
                print("✓ Window can become key: \(window.canBecomeKey)")
                print("✓ Window is key: \(window.isKeyWindow)")
            }
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

struct ContentView: View {
    @State private var viewModel = ImageViewModel()

    var body: some View {
        ImageViewerView(viewModel: viewModel)
            .onAppear {
                print("=== ContentView appeared ===")
                // Ensure window can receive key events
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    NSApp.activate(ignoringOtherApps: true)
                    if let window = NSApp.windows.first {
                        window.makeKey()
                        print("✓ Window made key in ContentView")
                    }
                }
            }
    }
}
