import SwiftUI

enum Appearance: String, CaseIterable, Identifiable {
    case system = "System", light = "Light", dark = "Dark"
    var id: String { rawValue }
    var scheme: ColorScheme? { switch self { case .system: nil; case .light: .light; case .dark: .dark } }
}

/// The text size setting, 1 to 5. 3 is the size set on the device; each step is one size smaller or larger.
/// Only iPhone and iPad use it, because macOS doesn't resize text this way.
enum TextSize {
    static let key = "textSize"
    static let standard = 3
    static let steps = 1...5

    static func adjusted(_ base: DynamicTypeSize, step: Int) -> DynamicTypeSize {
        let all = DynamicTypeSize.allCases
        let start = all.firstIndex(of: base) ?? all.firstIndex(of: .large)!
        return all[min(max(start + step - standard, 0), all.count - 1)]
    }
}

private struct TypeSizeBaseKey: EnvironmentKey { static let defaultValue: DynamicTypeSize? = nil }
extension EnvironmentValues {
    /// The device's own text size, before the app's setting is applied.
    var typeSizeBase: DynamicTypeSize? {
        get { self[TypeSizeBaseKey.self] }
        set { self[TypeSizeBaseKey.self] = newValue }
    }
}

private struct AppTextSize: ViewModifier {
    @AppStorage(TextSize.key) private var step = TextSize.standard
    @Environment(\.dynamicTypeSize) private var current
    @Environment(\.typeSizeBase) private var base

    func body(content: Content) -> some View {
        #if os(iOS)
        // Using the saved base means applying this twice (for example in a sheet) gives the same size.
        let device = base ?? current
        content.dynamicTypeSize(TextSize.adjusted(device, step: step)).environment(\.typeSizeBase, device)
        #else
        content
        #endif
    }
}

extension View {
    /// Greys out and switches off a part of Settings while an exam is running, so it can't distract.
    func lockedDuringExam(_ locked: Bool) -> some View {
        disabled(locked).greyedOut(locked)
    }

    func greyedOut(_ on: Bool) -> some View { opacity(on ? 0.4 : 1).saturation(on ? 0 : 1) }

    /// Applies the text size chosen in Settings.
    func appTextSize() -> some View { modifier(AppTextSize()) }
}

/// Links for the Social contacts section. Leave a link nil until it is ready: its button then does nothing.
enum SocialLinks {
    static let x: URL? = nil
    static let discord: URL? = nil
}

enum AppIconChoice: String, CaseIterable, Identifiable {
    case standard = "AppIcon"
    case black = "AppIcon1", forest = "AppIcon2", blackWhite = "AppIcon3", greenSign = "AppIcon4"
    case gold = "AppIcon5", green = "AppIcon6", blueWhite = "AppIcon7", purple = "AppIcon8"
    var id: String { rawValue }
    var title: String {
        switch self {
        case .standard: "Blue"; case .black: "Black"; case .forest: "Forest"; case .blackWhite: "Black and white"
        case .greenSign: "Green sign"; case .gold: "Gold"; case .green: "Green"; case .blueWhite: "Blue and white"; case .purple: "Purple"
        }
    }

    @MainActor func apply() async -> Bool {
        #if os(macOS)
        // macOS has no alternate icons, so this changes the Dock icon while the app is open.
        // The default icon is set here too: macOS caches app icons and can otherwise show an old or blank one.
        NSApplication.shared.applicationIconImage = NSImage(named: rawValue + "Preview")
        return true
        #else
        let name = self == .standard ? nil : rawValue
        // iPhone and iPad show an alert on every change, so don't set the icon it already has.
        if UIApplication.shared.alternateIconName == name { return true }
        do { try await UIApplication.shared.setAlternateIconName(name); return true } catch { return false }
        #endif
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(AppModel.self) private var model
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    @AppStorage(TextSize.key) private var textSize = TextSize.standard
    @Environment(\.openURL) private var openURL
    @State private var iconFailed = false
    @State private var showClearData = false
    /// The icon list starts closed every time Settings opens.
    @State private var showIcons = false

    private var iconRowLabel: some View {
        HStack(spacing: 12) {
            Image(icon.rawValue + "Preview").resizable().scaledToFit().frame(width: 36, height: 36)
            VStack(alignment: .leading, spacing: 2) {
                Text("Change app icon")
                Text(icon.title).font(.footnote).foregroundStyle(.secondary)
            }
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    Picker("Light or dark mode", selection: $appearance) { ForEach(Appearance.allCases) { Text($0.rawValue).tag($0) } }
                        .pickerStyle(.segmented).labelsHidden()
                    #if os(iOS)
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Text size")
                            Spacer()
                            if textSize != TextSize.standard {
                                Button("Reset") { textSize = TextSize.standard }.font(.subheadline)
                            }
                        }
                        Picker("Text size", selection: $textSize) {
                            ForEach(TextSize.steps, id: \.self) { step in
                                Text("\(step)").tag(step)
                            }
                        }
                        .pickerStyle(.segmented).labelsHidden()
                    }
                    .padding(.vertical, 4)
                    #endif
                }
                Section {
                    if model.isTakingExam {
                        // During an exam: the same row, greyed out, with nothing to open. A disabled dropdown
                        // in an iOS list still opens, so it isn't used here.
                        HStack(spacing: 12) {
                            #if os(macOS)
                            Image(systemName: "chevron.right").font(.footnote.weight(.semibold)).foregroundStyle(.tertiary)
                            #endif
                            iconRowLabel
                            Spacer(minLength: 0)
                            #if os(iOS)
                            Image(systemName: "chevron.right").font(.footnote.weight(.semibold)).foregroundStyle(.tertiary)
                            #endif
                        }
                        .greyedOut(true)
                        .accessibilityElement(children: .combine).accessibilityHint("Available after your exam")
                    } else {
                    DisclosureGroup(isExpanded: $showIcons) {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 14) {
                            ForEach(AppIconChoice.allCases) { choice in
                                Button { Task { if await choice.apply() { icon = choice } else { iconFailed = true } } } label: {
                                    VStack(spacing: 6) {
                                        Image(choice.rawValue + "Preview").resizable().scaledToFit().frame(width: 72, height: 72)
                                            .overlay(alignment: .topTrailing) {
                                                if icon == choice {
                                                    Image(systemName: "checkmark.circle.fill").font(.title3)
                                                        .foregroundStyle(.white, Color.accentColor).offset(x: 2, y: 2)
                                                }
                                            }
                                        Text(choice.title).font(.caption).multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
                                            .foregroundStyle(icon == choice ? Color.accentColor : .primary)
                                            .fontWeight(icon == choice ? .semibold : .regular)
                                    }.frame(maxWidth: .infinity).contentShape(Rectangle())
                                }
                                .buttonStyle(.plain).accessibilityLabel(choice.title).accessibilityAddTraits(icon == choice ? .isSelected : [])
                            }
                        }.padding(.vertical, 8)
                    } label: { iconRowLabel }
                    // No modifiers on the dropdown itself: iOS stops opening a dropdown in a list once it is wrapped.
                    }
                } header: { Text("App icon") } footer: {
                    if model.isTakingExam {
                        Text("Available after your exam.")
                    } else {
                        #if os(macOS)
                        Text("On a Mac, this changes the Dock icon while the app is open.")
                        #endif
                    }
                }
                Section {
                    // These do nothing until the links in SocialLinks are filled in.
                    Group {
                        Button { SocialLinks.x.map { openURL($0) } } label: {
                            Label { Text("Follow us on X") } icon: { Text("𝕏").fontWeight(.bold) }
                        }
                        Button { SocialLinks.discord.map { openURL($0) } } label: {
                            Label("Join our Discord", systemImage: "bubble.left.and.bubble.right")
                        }
                    }
                    .lockedDuringExam(model.isTakingExam)
                } header: { Text("Social contacts") } footer: {
                    if model.isTakingExam { Text("Available after your exam.") }
                }
                Section("Help and legal") {
                    #if os(macOS)
                    // The Mac has no Home page, so the tutorial lives here.
                    NavigationLink { TutorialView() } label: { Label("Tutorial", systemImage: "graduationcap") }
                    #endif
                    ReportButton { Label("Report an issue", systemImage: "flag").foregroundStyle(Color.wrong) }
                    NavigationLink { LegalView(title: "Terms of Service", file: "terms") } label: { Label("Terms of Service", systemImage: "doc.text") }
                    NavigationLink { LegalView(title: "Privacy Policy", file: "privacy") } label: { Label("Privacy Policy", systemImage: "hand.raised") }
                }
                Section("Data management") {
                    Button { showClearData = true } label: {
                        Label("Clear my Data", systemImage: "minus.circle").foregroundStyle(Color.wrong)
                    }
                }
                Section {} footer: {
                    Text("Unofficial study aid. Not connected with DriveTest or the Government of Ontario.")
                }
            }
            .formStyle(.grouped)
            .clearDataAlerts(isPresented: $showClearData)
            .navigationTitle("Settings").inlineTitle()
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } } }
            .alert("The icon couldn’t be changed", isPresented: $iconFailed) { Button("OK", role: .cancel) {} }
        }
        .preferredColorScheme(appearance.scheme)
        .appTextSize()
        #if os(macOS)
        .frame(width: 480, height: 540)
        #endif
    }
}

/// Shows one of the Markdown files in the Legal folder.
struct LegalView: View {
    let title: String
    let file: String

    private var lines: [String] {
        guard let url = Bundle.main.url(forResource: file, withExtension: "md"), let text = try? String(contentsOf: url, encoding: .utf8) else { return ["This page couldn’t be loaded."] }
        return text.split(separator: "\n").map(String.init).filter { !$0.hasPrefix("# ") }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                    if line.hasPrefix("## ") {
                        Text(line.dropFirst(3)).font(.title3.bold()).padding(.top, 10).accessibilityAddTraits(.isHeader)
                    } else if line.hasPrefix("- ") {
                        HStack(alignment: .firstTextBaseline, spacing: 10) { Text("•").accessibilityHidden(true); Text(line.dropFirst(2)) }
                    } else { Text(line) }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading).textSelection(.enabled)
            .readingWidth().padding(.vertical, 20)
        }
        .background(Color.page).navigationTitle(title).inlineTitle()
    }
}
