import SwiftUI

enum Appearance: String, CaseIterable, Identifiable {
    case system = "System", light = "Light", dark = "Dark"
    var id: String { rawValue }
    var scheme: ColorScheme? { switch self { case .system: nil; case .light: .light; case .dark: .dark } }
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
        NSApplication.shared.applicationIconImage = self == .standard ? nil : NSImage(named: rawValue + "Preview")
        return true
        #else
        do { try await UIApplication.shared.setAlternateIconName(self == .standard ? nil : rawValue); return true } catch { return false }
        #endif
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    @State private var iconFailed = false
    /// The icon list starts closed every time Settings opens.
    @State private var showIcons = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Appearance") {
                    Picker("Light or dark mode", selection: $appearance) { ForEach(Appearance.allCases) { Text($0.rawValue).tag($0) } }
                        .pickerStyle(.segmented).labelsHidden()
                }
                Section {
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
                    } label: {
                        HStack(spacing: 12) {
                            Image(icon.rawValue + "Preview").resizable().scaledToFit().frame(width: 36, height: 36)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Change app icon")
                                Text(icon.title).font(.footnote).foregroundStyle(.secondary)
                            }
                        }
                    }
                } header: { Text("App icon") } footer: {
                    #if os(macOS)
                    Text("On a Mac, this changes the Dock icon while the app is open.")
                    #endif
                }
                Section("Help and legal") {
                    ReportButton { Label("Report an issue", systemImage: "flag") }
                    NavigationLink { LegalView(title: "Terms of Service", file: "terms") } label: { Label("Terms of Service", systemImage: "doc.text") }
                    NavigationLink { LegalView(title: "Privacy Policy", file: "privacy") } label: { Label("Privacy Policy", systemImage: "hand.raised") }
                }
                Section {} footer: {
                    Text("Unofficial study aid. Not connected with DriveTest or the Government of Ontario.")
                }
            }
            .formStyle(.grouped)
            .navigationTitle("Settings").inlineTitle()
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } } }
            .alert("The icon couldn’t be changed", isPresented: $iconFailed) { Button("OK", role: .cancel) {} }
        }
        .preferredColorScheme(appearance.scheme)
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
