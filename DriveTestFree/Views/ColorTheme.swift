import SwiftUI

/// A colour as plain numbers, so it can be saved and checked for contrast.
struct RGB: Equatable {
    var red, green, blue: Double

    init(_ red: Double, _ green: Double, _ blue: Double) { (self.red, self.green, self.blue) = (red, green, blue) }

    /// Reads "RRGGBB".
    init?(hex: String) {
        guard hex.count == 6, let value = Int(hex, radix: 16) else { return nil }
        self.init(Double(value >> 16 & 255) / 255, Double(value >> 8 & 255) / 255, Double(value & 255) / 255)
    }

    init(_ color: Color) {
        let c = color.resolve(in: EnvironmentValues())
        func part(_ value: Float) -> Double { min(max(Double(value), 0), 1) }
        self.init(part(c.red), part(c.green), part(c.blue))
    }

    var hex: String {
        [red, green, blue].map { String(format: "%02X", Int(($0 * 255).rounded())) }.joined()
    }
    var color: Color { Color(.sRGB, red: red, green: green, blue: blue) }
    var parts: (Double, Double, Double) { (red, green, blue) }

    private var luminance: Double {
        func linear(_ v: Double) -> Double { v <= 0.04045 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4) }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }

    /// The WCAG contrast ratio, from 1 (the same) to 21 (black on white).
    func contrast(with other: RGB) -> Double {
        let a = luminance, b = other.luminance
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// This colour, moved towards `end` only as far as needed to be seen on `background`.
    func readable(on background: RGB, towards end: RGB, contrast: Double = 3) -> RGB {
        for step in 0...20 {
            let t = Double(step) / 20
            let mixed = RGB(red + (end.red - red) * t, green + (end.green - green) * t, blue + (end.blue - blue) * t)
            if mixed.contrast(with: background) >= contrast { return mixed }
        }
        return end
    }
}

/// The colour theme setting.
enum ColorTheme: String, CaseIterable, Identifiable {
    case red = "Red", orange = "Orange", yellow = "Yellow", green = "Green"
    case blue = "Blue", purple = "Purple", white = "White", custom = "Custom"

    static let key = "colorTheme"
    static let customKey = "customColor"
    static let standard = ColorTheme.green
    static let standardCustom = "0E8C99"

    var id: String { rawValue }

    /// The colours for light and dark mode. Each is dark or bright enough to read on its background.
    func colors(custom: String) -> (light: RGB, dark: RGB) {
        switch self {
        case .red: (RGB(0.78, 0.11, 0.16), RGB(1.0, 0.45, 0.43))
        case .orange: (RGB(0.76, 0.34, 0.0), RGB(1.0, 0.62, 0.25))
        case .yellow: (RGB(0.64, 0.48, 0.0), RGB(0.98, 0.86, 0.28))
        case .green: (RGB(0.0, 0.4, 0.27), RGB(0.3, 0.8, 0.56))
        case .blue: (RGB(0.0, 0.36, 0.80), RGB(0.42, 0.70, 1.0))
        case .purple: (RGB(0.45, 0.20, 0.75), RGB(0.76, 0.60, 1.0))
        // White can't be seen on a white page, so it turns black in light mode.
        case .white: (RGB(0, 0, 0), RGB(1, 1, 1))
        case .custom:
            {
                let chosen = RGB(hex: custom) ?? RGB(hex: Self.standardCustom)!
                return (chosen.readable(on: RGB(1, 1, 1), towards: RGB(0, 0, 0)),
                        chosen.readable(on: RGB(0.07, 0.08, 0.08), towards: RGB(1, 1, 1)))
            }()
        }
    }
}

/// The colours the current theme gives to buttons, icons and selections. Right and wrong don't use
/// it: they are always `Color.right` and `Color.wrong`.
struct ThemeColors {
    let accent: Color
    /// For text on top of `accent`.
    let onAccent: Color
    /// For a switch that is on. Its knob is white, so very light colours are darkened a little.
    let toggle: Color
    /// Yellow marks saved questions in an exam. A theme close to yellow needs another sign for it.
    let resemblesSaved: Bool

    init(_ theme: ColorTheme, custom: String) {
        let colors = theme.colors(custom: custom)
        func text(on color: RGB) -> RGB {
            let white = RGB(1, 1, 1), black = RGB(0.03, 0.10, 0.07)
            return color.contrast(with: white) >= color.contrast(with: black) ? white : black
        }
        accent = .adaptive(light: colors.light.parts, dark: colors.dark.parts)
        onAccent = .adaptive(light: text(on: colors.light).parts, dark: text(on: colors.dark).parts)
        func track(_ color: RGB) -> RGB { color.readable(on: RGB(1, 1, 1), towards: RGB(0, 0, 0), contrast: 1.8) }
        toggle = .adaptive(light: track(colors.light).parts, dark: track(colors.dark).parts)
        resemblesSaved = [.yellow, .orange, .custom].contains(theme)
    }
}

private struct ThemeColorsKey: EnvironmentKey {
    static let defaultValue = ThemeColors(.standard, custom: ColorTheme.standardCustom)
}

extension EnvironmentValues {
    var theme: ThemeColors {
        get { self[ThemeColorsKey.self] }
        set { self[ThemeColorsKey.self] = newValue }
    }
}

private struct AppTheme: ViewModifier {
    @AppStorage(ColorTheme.key) private var theme = ColorTheme.standard
    @AppStorage(ColorTheme.customKey) private var custom = ColorTheme.standardCustom

    func body(content: Content) -> some View {
        let colors = ThemeColors(theme, custom: custom)
        content.tint(colors.accent).environment(\.theme, colors)
    }
}

extension View {
    /// Applies the colour theme chosen in Settings.
    func appTheme() -> some View { modifier(AppTheme()) }
}
