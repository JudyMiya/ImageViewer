import AppKit
import Foundation

@testable import ImageViewer

@MainActor
func testViewModel() async {
    print("=== Testing ImageViewModel ===")

    let viewModel = ImageViewModel()

    // Test opening an image
    let testURL = URL(fileURLWithPath: "/tmp/test_images/image1.png")
    print("\n1. Opening image: \(testURL.lastPathComponent)")
    await viewModel.openImage(at: testURL)

    if let currentURL = viewModel.currentImageURL {
        print("✓ Current image: \(currentURL.lastPathComponent)")
    } else {
        print("✗ Failed to load image")
        return
    }

    // Test next image
    print("\n2. Testing showNextImage()")
    await viewModel.showNextImage()
    if let currentURL = viewModel.currentImageURL {
        print("✓ After next: \(currentURL.lastPathComponent)")
    }

    // Test next again
    print("\n3. Testing showNextImage() again")
    await viewModel.showNextImage()
    if let currentURL = viewModel.currentImageURL {
        print("✓ After next: \(currentURL.lastPathComponent)")
    }

    // Test previous
    print("\n4. Testing showPreviousImage()")
    await viewModel.showPreviousImage()
    if let currentURL = viewModel.currentImageURL {
        print("✓ After previous: \(currentURL.lastPathComponent)")
    }

    print("\n=== Test Complete ===")
}

Task { @MainActor in
    await testViewModel()
    exit(0)
}

RunLoop.main.run()
