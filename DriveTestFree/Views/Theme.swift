import SwiftUI

extension Color {
    /// Page and card colours. Cards are tinted so white-edged signs stand out on them.
    static let page = adaptive(light: (1, 1, 1), dark: (0.07, 0.08, 0.08))
    static let panel = adaptive(light: (0.945, 0.957, 0.949), dark: (0.13, 0.15, 0.145))
    static let hairline = adaptive(light: (0.82, 0.85, 0.83), dark: (0.27, 0.31, 0.29))
    static let right = adaptive(light: (0.0, 0.48, 0.29), dark: (0.36, 0.83, 0.58))
    static let wrong = adaptive(light: (0.75, 0.10, 0.13), dark: (1.0, 0.52, 0.50))
    /// The numbered boxes drawn on the tutorial's screenshots, and the matching numbers beside them.
    static let marker = Color(red: 0.04, green: 0.42, blue: 1)
    static let saved = adaptive(light: (0.98, 0.72, 0.05), dark: (1.0, 0.77, 0.20))

    static func adaptive(light: (Double, Double, Double), dark: (Double, Double, Double)) -> Color {
        #if os(macOS)
        Color(nsColor: NSColor(name: nil) { look in
            let c = look.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? dark : light
            return NSColor(srgbRed: c.0, green: c.1, blue: c.2, alpha: 1)
        })
        #else
        Color(uiColor: UIColor { traits in
            let c = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1)
        })
        #endif
    }
}

struct MainButtonStyle: ButtonStyle {
    var prominent = true
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.theme) private var theme

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity, minHeight: 50)
            .foregroundStyle(prominent ? theme.onAccent : theme.accent)
            .background(prominent ? theme.accent : Color.panel, in: RoundedRectangle(cornerRadius: 14))
            .opacity(isEnabled ? (configuration.isPressed ? 0.75 : 1) : 0.4)
            .contentShape(RoundedRectangle(cornerRadius: 14))
    }
}

extension View {
    /// Keeps text at a comfortable width on iPad and Mac.
    func readingWidth(_ width: CGFloat = 680) -> some View {
        frame(maxWidth: width).padding(.horizontal, 20).frame(maxWidth: .infinity)
    }

    func bottomBar<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        let bar = content()
        return safeAreaInset(edge: .bottom, spacing: 0) {
            VStack(spacing: 0) {
                Divider()
                bar.readingWidth().padding(.vertical, 12)
            }.background(Color.page)
        }
    }

    func inlineTitle() -> some View {
        #if os(iOS)
        navigationBarTitleDisplayMode(.inline)
        #else
        self
        #endif
    }
}
