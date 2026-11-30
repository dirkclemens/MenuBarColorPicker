import AboutKit
import Foundation

extension AboutConfiguration {
    /// Contents of the “About MenuBarColorPicker” window (AboutKit).
    static let app = AboutConfiguration(
        tagline: "Color palette and eyedropper in the menu bar – every color copyable in eight formats.",
        links: [
            .sourceCode(URL(string: "https://github.com/dirkclemens/MenuBarColorPicker")!),
            .website(URL(string: "https://www.adcore.de/public/MenuBarColorPicker/landing.html")!),
            .feedback(URL(string: "https://github.com/dirkclemens/MenuBarColorPicker/issues")!)
        ],
        license: "PolyForm Noncommercial 1.0.0",
        publisher: "adcore.de",
        copyright: "© 2026 Dirk Clemens"
    )
}
