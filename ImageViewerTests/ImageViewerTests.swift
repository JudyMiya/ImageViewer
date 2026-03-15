import AppKit
import Foundation
import XCTest
@testable import ImageViewer

// MARK: - Mock FileSystemService
final class MockFileSystemService: FileSystemService {
    var mockImageURLs: [URL] = []
    var shouldThrowError = false

    func getImagesInDirectory(of fileURL: URL) async throws -> [URL] {
        if shouldThrowError {
            throw NSError(domain: "test", code: 1)
        }
        return mockImageURLs
    }

    func isImageFile(_ url: URL) -> Bool {
        let ext = url.pathExtension.lowercased()
        return ["jpg", "png", "gif"].contains(ext)
    }
}

// MARK: - Mock ImageLoaderService
final class MockImageLoaderService: ImageLoaderService {
    var shouldThrowError = false
    var mockImage: NSImage?

    func loadImage(from url: URL) async throws -> NSImage {
        if shouldThrowError {
            throw ImageLoaderError.failedToLoad
        }
        return mockImage ?? NSImage()
    }
}

// MARK: - Tests
final class FileSystemServiceTests: XCTestCase {
    func testIsImageFile() {
        let service = DefaultFileSystemService()

        XCTAssertTrue(service.isImageFile(URL(fileURLWithPath: "/test/image.jpg")))
        XCTAssertTrue(service.isImageFile(URL(fileURLWithPath: "/test/image.png")))
        XCTAssertTrue(service.isImageFile(URL(fileURLWithPath: "/test/image.gif")))
        XCTAssertFalse(service.isImageFile(URL(fileURLWithPath: "/test/file.txt")))
    }
}

final class ImageViewModelTests: XCTestCase {
    func testOpenImageSuccess() async {
        let mockFS = MockFileSystemService()
        let mockLoader = MockImageLoaderService()

        let testURL = URL(fileURLWithPath: "/test/image.jpg")
        mockFS.mockImageURLs = [testURL]
        mockLoader.mockImage = NSImage()

        let viewModel = ImageViewModel(
            fileSystemService: mockFS,
            imageLoaderService: mockLoader
        )

        await viewModel.openImage(at: testURL)

        XCTAssertNotNil(viewModel.currentImage)
        XCTAssertEqual(viewModel.currentImageURL, testURL)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testOpenImageInvalidType() async {
        let mockFS = MockFileSystemService()
        let mockLoader = MockImageLoaderService()

        let testURL = URL(fileURLWithPath: "/test/file.txt")

        let viewModel = ImageViewModel(
            fileSystemService: mockFS,
            imageLoaderService: mockLoader
        )

        await viewModel.openImage(at: testURL)

        XCTAssertNil(viewModel.currentImage)
        XCTAssertNotNil(viewModel.errorMessage)
    }

    func testShowNextImage() async {
        let mockFS = MockFileSystemService()
        let mockLoader = MockImageLoaderService()

        let url1 = URL(fileURLWithPath: "/test/image1.jpg")
        let url2 = URL(fileURLWithPath: "/test/image2.jpg")
        mockFS.mockImageURLs = [url1, url2]
        mockLoader.mockImage = NSImage()

        let viewModel = ImageViewModel(
            fileSystemService: mockFS,
            imageLoaderService: mockLoader
        )

        await viewModel.openImage(at: url1)
        XCTAssertEqual(viewModel.currentImageURL, url1)

        await viewModel.showNextImage()
        XCTAssertEqual(viewModel.currentImageURL, url2)

        await viewModel.showNextImage()
        XCTAssertEqual(viewModel.currentImageURL, url1)
    }

    func testShowPreviousImage() async {
        let mockFS = MockFileSystemService()
        let mockLoader = MockImageLoaderService()

        let url1 = URL(fileURLWithPath: "/test/image1.jpg")
        let url2 = URL(fileURLWithPath: "/test/image2.jpg")
        mockFS.mockImageURLs = [url1, url2]
        mockLoader.mockImage = NSImage()

        let viewModel = ImageViewModel(
            fileSystemService: mockFS,
            imageLoaderService: mockLoader
        )

        await viewModel.openImage(at: url1)
        XCTAssertEqual(viewModel.currentImageURL, url1)

        await viewModel.showPreviousImage()
        XCTAssertEqual(viewModel.currentImageURL, url2)

        await viewModel.showPreviousImage()
        XCTAssertEqual(viewModel.currentImageURL, url1)
    }
}
