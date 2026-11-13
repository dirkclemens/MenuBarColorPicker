import AppKit
import Combine

/// Wraps the system colour sampler (`NSColorSampler`).
///
/// The system sampler draws its own loupe, handles the cursor and reads the
/// screen on the app's behalf, so no Screen Recording permission is needed and
/// windows of other apps are always shown correctly. Escape cancels sampling.
@MainActor
final class ColorPickerManager: ObservableObject {
    @Published private(set) var isActive: Bool = false
    @Published var pickedColor: NSColor?
    @Published var lastError: String?

    private var sampler: NSColorSampler?

    func toggle() {
        // While the sampler is running it captures all input, so the button
        // cannot be clicked again; toggle therefore only ever starts it.
        guard !isActive else { return }
        start()
    }

    func start() {
        guard !isActive else { return }
        isActive = true
        lastError = nil

        let sampler = NSColorSampler()
        self.sampler = sampler
        sampler.show { [weak self] color in
            // Convert off the main actor so only Sendable values cross over.
            let srgb = color.flatMap { $0.usingColorSpace(.sRGB) ?? $0 }
            let components = srgb.map { ($0.redComponent, $0.greenComponent, $0.blueComponent, $0.alphaComponent) }
            Task { @MainActor [weak self] in
                self?.finish(with: components)
            }
        }
    }

    private func finish(with components: (CGFloat, CGFloat, CGFloat, CGFloat)?) {
        isActive = false
        sampler = nil
        // `nil` means the user cancelled (Escape) – nothing to do.
        guard let (r, g, b, a) = components else { return }
        pickedColor = NSColor(srgbRed: r, green: g, blue: b, alpha: a)
    }
}
