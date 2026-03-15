import SwiftUI
import Vision
import AppKit

/// Service for OCR text recognition
protocol OCRService: Sendable {
    func recognizeText(in image: NSImage, rect: CGRect) async throws -> String
}

/// Production implementation using Vision framework
final class VisionOCRService: OCRService {
    func recognizeText(in image: NSImage, rect: CGRect) async throws -> String {
        guard let cgImage = image.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
            throw OCRError.invalidImage
        }

        // Crop image to selected rect
        let croppedImage = cropImage(cgImage, to: rect, imageSize: image.size)

        return try await withCheckedThrowingContinuation { continuation in
            let request = VNRecognizeTextRequest { request, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }

                guard let observations = request.results as? [VNRecognizedTextObservation] else {
                    continuation.resume(returning: "")
                    return
                }

                let recognizedText = observations.compactMap { observation in
                    observation.topCandidates(1).first?.string
                }.joined(separator: "\n")

                continuation.resume(returning: recognizedText)
            }

            request.recognitionLevel = .accurate
            request.recognitionLanguages = ["zh-Hans", "zh-Hant", "en-US"]
            request.usesLanguageCorrection = true

            let handler = VNImageRequestHandler(cgImage: croppedImage, options: [:])
            do {
                try handler.perform([request])
            } catch {
                continuation.resume(throwing: error)
            }
        }
    }

    private func cropImage(_ cgImage: CGImage, to rect: CGRect, imageSize: NSSize) -> CGImage {
        // Convert normalized rect to pixel coordinates
        let x = rect.origin.x * CGFloat(cgImage.width)
        let y = (1 - rect.origin.y - rect.height) * CGFloat(cgImage.height)
        let width = rect.width * CGFloat(cgImage.width)
        let height = rect.height * CGFloat(cgImage.height)

        let cropRect = CGRect(x: x, y: y, width: width, height: height)

        if let cropped = cgImage.cropping(to: cropRect) {
            return cropped
        }

        return cgImage
    }
}

enum OCRError: Error, LocalizedError {
    case invalidImage
    case noTextFound

    var errorDescription: String? {
        switch self {
        case .invalidImage:
            return "Invalid image for OCR"
        case .noTextFound:
            return "No text found in selected area"
        }
    }
}
