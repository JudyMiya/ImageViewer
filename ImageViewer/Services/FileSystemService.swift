import Foundation

/// Protocol for file system operations
protocol FileSystemService: Sendable {
    /// Get all image files in the same directory as the given file
    func getImagesInDirectory(of fileURL: URL) async throws -> [URL]

    /// Check if a file is a valid image
    func isImageFile(_ url: URL) -> Bool
}

/// Production implementation of FileSystemService
final class DefaultFileSystemService: FileSystemService {
    private let allowedExtensions: Set<String> = ["jpg", "jpeg", "png", "gif", "bmp", "tiff", "heic", "webp"]

    func getImagesInDirectory(of fileURL: URL) async throws -> [URL] {
        let directory = fileURL.deletingLastPathComponent()

        let fileManager = FileManager.default
        let contents = try fileManager.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey],
            options: [.skipsHiddenFiles]
        )

        return contents
            .filter { isImageFile($0) }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    func isImageFile(_ url: URL) -> Bool {
        let ext = url.pathExtension.lowercased()
        return allowedExtensions.contains(ext)
    }
}
