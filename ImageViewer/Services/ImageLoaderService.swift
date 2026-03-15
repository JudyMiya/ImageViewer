import AppKit
import Foundation

/// Protocol for image loading operations
protocol ImageLoaderService: Sendable {
    /// Load an image from a file URL
    func loadImage(from url: URL) async throws -> NSImage
}

/// Production implementation of ImageLoaderService
final class DefaultImageLoaderService: ImageLoaderService {
    func loadImage(from url: URL) async throws -> NSImage {
        guard let image = NSImage(contentsOf: url) else {
            throw ImageLoaderError.failedToLoad
        }
        return image
    }
}

enum ImageLoaderError: Error, LocalizedError {
    case failedToLoad

    var errorDescription: String? {
        switch self {
        case .failedToLoad:
            return "Failed to load image"
        }
    }
}
