import SwiftUI
import UniformTypeIdentifiers

struct ImageViewerView: View {
    @Bindable var viewModel: ImageViewModel
    @State private var isDragging = false
    @State private var isSelecting = false
    @State private var selectionRect: CGRect?
    @State private var recognizedText: String?
    @State private var showOCRResult = false

    var body: some View {
        ZStack {
            // Content layer
            VStack(spacing: 0) {
                // File name header
                if let url = viewModel.currentImageURL {
                    HStack {
                        Text(url.lastPathComponent)
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                        Spacer()
                    }
                    .background(.ultraThinMaterial)
                }

                if let image = viewModel.currentImage {
                    ZStack {
                        Image(nsImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)

                        // Selection overlay when in selection mode
                        if isSelecting {
                            ZStack {
                                SelectionOverlay(selectionRect: $selectionRect)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                                // Instruction text
                                if selectionRect == nil {
                                    VStack {
                                        Text("Drag to select text area")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .padding()
                                            .background(Color.black.opacity(0.7))
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }

                        // Navigation arrows (only when not selecting)
                        if !isSelecting {
                            HStack {
                                // Left arrow
                                Button(action: {
                                    Task {
                                        await viewModel.showPreviousImage()
                                    }
                                }) {
                                    ZStack {
                                        Circle()
                                            .fill(.ultraThinMaterial)
                                            .frame(width: 50, height: 50)
                                        Image(systemName: "chevron.left")
                                            .font(.system(size: 24, weight: .semibold))
                                            .foregroundStyle(.primary)
                                    }
                                }
                                .buttonStyle(.plain)
                                .help("Previous image (←)")
                                .padding(.leading, 20)

                                Spacer()

                                // Right arrow
                                Button(action: {
                                    Task {
                                        await viewModel.showNextImage()
                                    }
                                }) {
                                    ZStack {
                                        Circle()
                                            .fill(.ultraThinMaterial)
                                            .frame(width: 50, height: 50)
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 24, weight: .semibold))
                                            .foregroundStyle(.primary)
                                    }
                                }
                                .buttonStyle(.plain)
                                .help("Next image (→)")
                                .padding(.trailing, 20)
                            }
                        }
                    }
                    .onTapGesture(count: 2) {
                        // Double click to enter selection mode
                        isSelecting.toggle()
                        if !isSelecting {
                            selectionRect = nil
                        }
                    }
                } else if viewModel.isLoading {
                    ProgressView("Loading...")
                } else {
                    dropZoneView
                }

                if let errorMessage = viewModel.errorMessage {
                    errorView(message: errorMessage)
                }
            }

            // Invisible keyboard capture layer (only when not selecting)
            if !isSelecting {
                KeyboardCapture(
                    onLeftArrow: {
                        Task {
                            await viewModel.showPreviousImage()
                        }
                    },
                    onRightArrow: {
                        Task {
                            await viewModel.showNextImage()
                        }
                    }
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .allowsHitTesting(false)
            }
        }
        .frame(minWidth: 600, minHeight: 400)
        .onDrop(of: [.fileURL], isTargeted: $isDragging) { providers in
            handleDrop(providers: providers)
        }
        .overlay(alignment: .topTrailing) {
            // OCR button when image is loaded
            if viewModel.currentImage != nil {
                HStack(spacing: 12) {
                    if isSelecting {
                        Button("Cancel") {
                            isSelecting = false
                            selectionRect = nil
                        }
                        .buttonStyle(.bordered)

                        if selectionRect != nil {
                            Button("Recognize Text") {
                                performOCR()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    } else {
                        Button(action: {
                            isSelecting = true
                        }) {
                            Label("OCR", systemImage: "text.viewfinder")
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding()
            }
        }
        .sheet(isPresented: $showOCRResult) {
            OCRResultView(text: recognizedText ?? "", isPresented: $showOCRResult)
        }
    }

    private var dropZoneView: some View {
        VStack(spacing: 20) {
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 64))
                .foregroundStyle(.secondary)

            Text("Drop an image here")
                .font(.title2)
                .foregroundStyle(.secondary)

            Text("or use ⌘O to open")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(isDragging ? Color.accentColor.opacity(0.1) : Color.clear)
    }

    private func errorView(message: String) -> some View {
        VStack {
            Spacer()
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(.red)
                Text(message)
                    .foregroundStyle(.red)
            }
            .padding()
            .background(.ultraThinMaterial)
            .cornerRadius(8)
            .padding()
        }
    }

    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }

        provider.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { item, error in
            guard let data = item as? Data,
                  let url = URL(dataRepresentation: data, relativeTo: nil) else {
                return
            }

            Task {
                await viewModel.openImage(at: url)
            }
        }

        return true
    }

    private func performOCR() {
        guard let rect = selectionRect else { return }

        Task {
            recognizedText = await viewModel.performOCR(in: rect)
            isSelecting = false
            selectionRect = nil

            if recognizedText != nil {
                showOCRResult = true
            }
        }
    }
}

// MARK: - OCR Result View
struct OCRResultView: View {
    let text: String
    @Binding var isPresented: Bool
    @State private var isCopied = false

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Recognized Text")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
                Button(action: {
                    isPresented = false
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding()

            ScrollView {
                Text(text)
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(8)
            }

            HStack {
                Button(action: {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(text, forType: .string)
                    isCopied = true

                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        isCopied = false
                    }
                }) {
                    Label(isCopied ? "Copied!" : "Copy to Clipboard",
                          systemImage: isCopied ? "checkmark" : "doc.on.doc")
                }
                .buttonStyle(.borderedProminent)
                .disabled(text.isEmpty)
            }
            .padding()
        }
        .frame(width: 500, height: 400)
        .padding()
    }
}
