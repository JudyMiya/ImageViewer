import AppKit
import Foundation
import Observation

/// ViewModel for the image viewer
@Observable
@MainActor
final class ImageViewModel {
    // MARK: - Published State
    private(set) var currentImage: NSImage?
    private(set) var currentImageURL: URL?
    private(set) var errorMessage: String?
    private(set) var isLoading = false

    // MARK: - Private State
    private var imageURLs: [URL] = []
    private var currentIndex: Int = 0

    // MARK: - Dependencies
    private let fileSystemService: FileSystemService
    private let imageLoaderService: ImageLoaderService
    private let ocrService: OCRService

    // MARK: - Initialization
    init(
        fileSystemService: FileSystemService = DefaultFileSystemService(),
        imageLoaderService: ImageLoaderService = DefaultImageLoaderService(),
        ocrService: OCRService = VisionOCRService()
    ) {
        self.fileSystemService = fileSystemService
        self.imageLoaderService = imageLoaderService
        self.ocrService = ocrService
    }

    // MARK: - Public Methods
    func openImage(at url: URL) async {
        print("=== openImage called with: \(url.lastPathComponent) ===")
        isLoading = true
        errorMessage = nil

        do {
            // Validate file type
            guard fileSystemService.isImageFile(url) else {
                throw ImageViewerError.invalidFileType
            }

            // Load all images in directory
            imageURLs = try await fileSystemService.getImagesInDirectory(of: url)
            print("Found \(imageURLs.count) images in directory:")
            for (index, imageURL) in imageURLs.enumerated() {
                print("  [\(index)] \(imageURL.lastPathComponent)")
            }

            // Find current image index
            if let index = imageURLs.firstIndex(of: url) {
                currentIndex = index
                print("Current index set to: \(currentIndex)")
            }

            // Load the image
            let image = try await imageLoaderService.loadImage(from: url)
            currentImage = image
            currentImageURL = url
            print("✓ Image loaded successfully")
        } catch {
            errorMessage = error.localizedDescription
            print("✗ Error: \(error.localizedDescription)")
        }

        isLoading = false
    }

    func showNextImage() async {
        print("showNextImage called, imageURLs count: \(imageURLs.count), currentIndex: \(currentIndex)")
        guard !imageURLs.isEmpty else { return }

        currentIndex = (currentIndex + 1) % imageURLs.count
        print("New index: \(currentIndex)")
        await loadCurrentImage()
    }

    func showPreviousImage() async {
        print("showPreviousImage called, imageURLs count: \(imageURLs.count), currentIndex: \(currentIndex)")
        guard !imageURLs.isEmpty else { return }

        currentIndex = (currentIndex - 1 + imageURLs.count) % imageURLs.count
        print("New index: \(currentIndex)")
        await loadCurrentImage()
    }

    // MARK: - Private Methods
    private func loadCurrentImage() async {
        guard currentIndex < imageURLs.count else { return }

        isLoading = true
        errorMessage = nil

        do {
            let url = imageURLs[currentIndex]
            let image = try await imageLoaderService.loadImage(from: url)
            currentImage = image
            currentImageURL = url
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func performOCR(in rect: CGRect) async -> String? {
        guard let image = currentImage else { return nil }

        do {
            let text = try await ocrService.recognizeText(in: image, rect: rect)
            return text.isEmpty ? nil : text
        } catch {
            errorMessage = "OCR failed: \(error.localizedDescription)"
            return nil
        }
    }
}

enum ImageViewerError: Error, LocalizedError {
    case invalidFileType

    var errorDescription: String? {
        switch self {
        case .invalidFileType:
            return "Invalid file type. Only image files are supported."
        }
    }
}
