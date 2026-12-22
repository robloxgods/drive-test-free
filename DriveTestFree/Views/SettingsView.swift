import SwiftUI

enum Appearance: String, CaseIterable, Identifiable {
    case system = "System", light = "Light", dark = "Dark"
    var id: String { rawValue }
    var scheme: ColorScheme? { switch self { case .system: nil; case .light: .light; case .dark: .dark } }

    /// The same, for a sheet. A sheet that is already open keeps its last look when told `nil`,
    /// so System is given as the device's own light or dark mode.
    @MainActor var sheetScheme: ColorScheme? {
        guard self == .system else { return scheme }
        #if os(macOS)
        return NSApplication.shared.effectiveAppearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? .dark : .light
        #else
        let scene = UIApplication.shared.connectedScenes.lazy.compactMap { $0 as? UIWindowScene }.first
        return scene.map { $0.traitCollection.userInterfaceStyle == .dark ? .dark : .light }
        #endif
    }
}

/// The text size setting, 1 to 5. 3 is the size set on the device.
/// Only iPhone and iPad use it, because macOS doesn't resize text this way.
enum TextSize {
    static let key = "textSize"
    static let standard = 3
    static let steps = 1...5
    /// How many of the system's sizes each step moves. With the device's usual size, text goes from
    /// 17 points down to 14, the smallest the system has, and up to 28.
    private static let change = [1: -3, 2: -2, 3: 0, 4: 2, 5: 4]

    static func adjusted(_ base: DynamicTypeSize, step: Int) -> DynamicTypeSize {
        let all = DynamicTypeSize.allCases
        let start = all.firstIndex(of: base) ?? all.firstIndex(of: .large)!
        return all[min(max(start + (change[step] ?? 0), 0), all.count - 1)]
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

/// Links for the Social contacts section.
enum SocialLinks {
    static let x = URL(string: "https://x.com/G1DrivingExamON")!
    static let discord = URL(string: "https://discord.gg/QsCCnba3pb")!
    static let github = URL(string: "https://github.com/robloxgods/drive-test-free")!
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

/// The rows in Settings, and the words the search bar finds each one by.
private enum SettingsRow {
    case mode, textSize, color, icon, lockedMode, customOutcome, showTime, haptics, expandImages, x, discord, github, report, terms, privacy, clear, erase

    var words: String {
        switch self {
        case .mode: "Appearance light or dark mode system night"
        case .textSize: "Appearance text size font bigger larger smaller"
        case .color: "Appearance color colour theme custom accent red orange yellow green blue purple white black"
        case .icon: "Appearance change app icon icons logo " + AppIconChoice.allCases.map(\.title).joined(separator: " ")
        case .lockedMode: "Exam options locked mode lock menu test"
        case .customOutcome: "Exam options custom exam outcome pass fail result grade"
        case .showTime: "Exam options show time stopwatch timer clock"
        case .haptics: "Accessibility vibrations & and haptics vibration vibrate haptic feedback touch"
        case .expandImages: "Accessibility expandable images expand image picture photo sign zoom full screen bigger"
        case .x: "Social contacts follow us on X twitter"
        case .discord: "Social contacts join our Discord chat"
        case .github: "Social contacts view on GitHub git hub source code open"
        case .report: "Help and legal report an issue problem bug mistake email contact support"
        case .terms: "Help and legal terms of service conditions"
        case .privacy: "Help and legal privacy policy"
        case .clear: "Data management clear my data reset delete erase remove logged log questions bookmarks"
        case .erase: "Data management erase all settings reset default defaults clear delete restore"
        }
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(AppModel.self) private var model
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    @AppStorage(TextSize.key) private var textSize = TextSize.standard
    @AppStorage(ColorTheme.key) private var colorTheme = ColorTheme.standard
    @AppStorage(ColorTheme.customKey) private var customColor = ColorTheme.standardCustom
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault
    @AppStorage(ExamOptions.customOutcomeKey) private var customOutcome = ExamOptions.customOutcomeDefault
    @AppStorage(ExamOptions.showTimeKey) private var showTime = ExamOptions.showTimeDefault
    @AppStorage(Haptics.key) private var haptics = Haptics.isOnDefault
    @AppStorage(ExpandableImages.key) private var expandsImages = ExpandableImages.isOnDefault
    @Environment(\.openURL) private var openURL
    @Environment(\.colorScheme) private var colorScheme
    /// Read so the page follows a change to the device's light or dark mode when the app comes back.
    @Environment(\.scenePhase) private var scenePhase
    @State private var query = ""
    /// Most settings are locked during an exam, unless locked mode is off. Exam options always are.
    private var isLocked: Bool { model.isTakingExam && lockedMode }
    private var theme: ThemeColors { ThemeColors(colorTheme, custom: customColor) }
    @State private var iconFailed = false
    @State private var showClearData = false
    @State private var showEraseSettings = false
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

    /// Whether any of these rows match the search. The Mac has no search bar here, so all its rows do.
    private func shows(_ rows: SettingsRow...) -> Bool {
        rows.contains { ($0 != .haptics || Haptics.isAvailable) && Search.matches(query, $0.words) }
    }

    /// Changes when any choice here does, so each gets one vibration. The custom color is left out: it changes while dragging.
    private var choices: [AnyHashable] {
        [appearance, icon, textSize, colorTheme, lockedMode, customOutcome, showTime, haptics, expandsImages, showIcons]
    }

    var body: some View {
        let _ = scenePhase
        NavigationStack {
            Form {
                #if os(iOS)
                Section { SearchField(prompt: "Search settings", text: $query).listRowInsets(EdgeInsets()) }
                #endif
                if shows(.mode, .textSize, .color, .icon) { appearanceSection }
                if shows(.lockedMode, .customOutcome, .showTime) { examSection }
                if shows(.haptics, .expandImages) { accessibilitySection }
                if shows(.x, .discord, .github) { socialSection }
                if shows(.report, .terms, .privacy) { helpSection }
                if shows(.clear, .erase) { dataSection }
                if !Search.isActive(query) {
                    Section {} footer: {
                        Text("Unofficial study aid. Not connected with DriveTest or the Government of Ontario.")
                    }
                } else if !shows(.mode, .textSize, .color, .icon, .lockedMode, .customOutcome, .showTime, .haptics, .expandImages, .x, .discord, .github, .report, .terms, .privacy, .clear, .erase) {
                    Section { NoResults().listRowBackground(Color.clear) }
                }
            }
            .formStyle(.grouped)
            #if os(iOS)
            .scrollDismissesKeyboard(.immediately)
            #endif
            .clearDataAlerts(isPresented: $showClearData)
            .modifier(EraseSettingsAlerts(isPresented: $showEraseSettings))
            .navigationTitle("Settings").inlineTitle()
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { Haptics.tap(); dismiss() } } }
            .alert("The icon couldn’t be changed", isPresented: $iconFailed) { Button("OK", role: .cancel) {} }
        }
        .onChange(of: choices) { Haptics.select() }
        .appTheme()
        .preferredColorScheme(appearance.sheetScheme)
        .appTextSize()
        #if os(macOS)
        .frame(width: 480, height: 540)
        #endif
    }

    private var appearanceSection: some View {
        Section {
            if shows(.mode) {
                Picker("Light or dark mode", selection: $appearance) { ForEach(Appearance.allCases) { Text($0.rawValue).tag($0) } }
                    .pickerStyle(.segmented).labelsHidden()
            }
            #if os(iOS)
            if shows(.textSize) {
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
            }
            #endif
            if shows(.color) {
                colorGrid.lockedDuringExam(isLocked)
                if colorTheme == .custom {
                    ColorPicker("Custom color", selection: Binding { (RGB(hex: customColor) ?? RGB(0, 0, 0)).color } set: { customColor = RGB($0).hex },
                                supportsOpacity: false)
                        .lockedDuringExam(isLocked)
                }
            }
            if shows(.icon) { iconRow }
        } header: { Text("Appearance") } footer: {
            if shows(.color, .icon) && isLocked {
                Text("Available after your exam.")
            } else if shows(.icon) {
                #if os(macOS)
                Text("On a Mac, changing the app icon changes the Dock icon while the app is open.")
                #endif
            }
        }
    }

    private var colorGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Color theme")
                Spacer()
                if colorTheme != ColorTheme.standard {
                    Button("Reset") { colorTheme = ColorTheme.standard }.font(.subheadline)
                }
            }
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4), spacing: 12) {
                ForEach(ColorTheme.allCases) { choice in
                    let isOn = colorTheme == choice
                    // White turns black in light mode, so its name does too.
                    let name = choice == .white && colorScheme == .light ? "Black" : choice.rawValue
                    Button { colorTheme = choice } label: {
                        VStack(spacing: 6) {
                            swatch(choice).frame(width: 34, height: 34)
                                .overlay(Circle().strokeBorder(Color.hairline, lineWidth: 1))
                                .padding(4)
                                .overlay(Circle().strokeBorder(isOn ? Color.primary : .clear, lineWidth: 2))
                            Text(name).font(.caption).lineLimit(1).minimumScaleFactor(0.6)
                                .fontWeight(isOn ? .semibold : .regular)
                        }
                        .frame(maxWidth: .infinity).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain).accessibilityLabel(name).accessibilityAddTraits(isOn ? .isSelected : [])
                }
            }
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder private func swatch(_ choice: ColorTheme) -> some View {
        switch choice {
        case .custom: Circle().fill(AngularGradient(colors: [.red, .yellow, .green, .cyan, .blue, .purple, .red], center: .center))
        default: Circle().fill(ThemeColors(choice, custom: customColor).accent)
        }
    }

    @ViewBuilder private var iconRow: some View {
        if isLocked {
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
                                                .foregroundStyle(theme.onAccent, theme.accent).offset(x: 2, y: 2)
                                        }
                                    }
                                Text(choice.title).font(.caption).multilineTextAlignment(.center).lineLimit(2, reservesSpace: true)
                                    .foregroundStyle(icon == choice ? theme.accent : .primary)
                                    .fontWeight(icon == choice ? .semibold : .regular)
                            }.frame(maxWidth: .infinity).contentShape(Rectangle())
                        }
                        .buttonStyle(.plain).accessibilityLabel(choice.title).accessibilityAddTraits(icon == choice ? .isSelected : [])
                    }
                }.padding(.vertical, 8)
            } label: { iconRowLabel }
            // No modifiers on the dropdown itself: iOS stops opening a dropdown in a list once it is wrapped.
        }
    }

    private let lockedModeInfo = "Locked mode prevents access to resources during the test to simulate a testing environment."

    private var examSection: some View {
        Section {
            // Off limits during any exam, even when locked mode is off.
            Group {
                if shows(.lockedMode) {
                    Toggle(isOn: $lockedMode) {
                        HStack(spacing: 0) {
                            Text("Locked mode")
                            InfoButton(title: "Locked mode", message: lockedModeInfo)
                        }
                    }
                    // VoiceOver reads the row as one switch, so it needs the explanation here too.
                    .accessibilityHint(lockedModeInfo)
                }
                if shows(.customOutcome) { Toggle("Custom Exam Outcome", isOn: $customOutcome) }
                if shows(.showTime) { Toggle("Show Time", isOn: $showTime) }
            }
            .toggleStyle(QuietSwitchStyle()).tint(theme.toggle)
            .lockedDuringExam(model.isTakingExam)
        } header: { Text("Exam options") } footer: {
            if model.isTakingExam { Text("Available after your exam.") }
        }
    }

    private let expandImagesInfo = "Click onto images to expand them when enabled."

    /// Always available, even during an exam in locked mode.
    private var accessibilitySection: some View {
        Section("Accessibility") {
            Group {
                if shows(.haptics) { Toggle("Vibrations & Haptics", isOn: $haptics) }
                if shows(.expandImages) {
                    Toggle(isOn: $expandsImages) {
                        HStack(spacing: 0) {
                            Text("Expandable Images")
                            InfoButton(title: "Expandable Images", message: expandImagesInfo)
                        }
                    }
                    .accessibilityHint(expandImagesInfo)
                }
            }
            .toggleStyle(QuietSwitchStyle()).tint(theme.toggle)
        }
    }

    private var socialSection: some View {
        Section {
            Group {
                if shows(.x) {
                    Button { Haptics.tap(); openURL(SocialLinks.x) } label: {
                        Label { Text("Follow us on X") } icon: { Text("𝕏").fontWeight(.bold) }
                    }
                }
                if shows(.discord) {
                    Button { Haptics.tap(); openURL(SocialLinks.discord) } label: {
                        Label("Join our Discord", systemImage: "bubble.left.and.bubble.right")
                    }
                }
                if shows(.github) {
                    Button { Haptics.tap(); openURL(SocialLinks.github) } label: {
                        Label("View on GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                    }
                }
            }
            .lockedDuringExam(isLocked)
        } header: { Text("Social contacts") } footer: {
            if isLocked { Text("Available after your exam.") }
        }
    }

    private var dataSection: some View {
        Section {
            if shows(.clear) {
                Button { Haptics.tap(); showClearData = true } label: {
                    Label("Clear my Data", systemImage: "minus.circle").foregroundStyle(Color.wrong)
                }
            }
            if shows(.erase) {
                Button { Haptics.tap(); showEraseSettings = true } label: {
                    Label("Erase all Settings", systemImage: "trash").foregroundStyle(Color.wrong)
                }
                .lockedDuringExam(isLocked)
            }
        } header: { Text("Data management") } footer: {
            if shows(.erase) && isLocked { Text("Available after your exam.") }
        }
    }

    private var helpSection: some View {
        Section("Help and legal") {
            #if os(macOS)
            // The Mac has no Home page, so the tutorial lives here.
            NavigationLink { TutorialView(inSettings: true) } label: { Label("Tutorial", systemImage: "graduationcap") }
            #endif
            if shows(.report) { ReportButton { Label("Report an issue", systemImage: "flag").foregroundStyle(Color.wrong) } }
            if shows(.terms) { NavigationLink { LegalView(title: "Terms of Service", file: "terms").onAppear { Haptics.tap() } } label: { Label("Terms of Service", systemImage: "doc.text") } }
            if shows(.privacy) { NavigationLink { LegalView(title: "Privacy Policy", file: "privacy").onAppear { Haptics.tap() } } label: { Label("Privacy Policy", systemImage: "hand.raised") } }
        }
    }
}

/// The check before setting everything in Settings back to its default, and the messages after it.
/// Exam options can't change during an exam, so they are left alone while one is running.
private struct EraseSettingsAlerts: ViewModifier {
    @Binding var isPresented: Bool
    @Environment(AppModel.self) private var model
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    @AppStorage(TextSize.key) private var textSize = TextSize.standard
    @AppStorage(ColorTheme.key) private var colorTheme = ColorTheme.standard
    @AppStorage(ColorTheme.customKey) private var customColor = ColorTheme.standardCustom
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault
    @AppStorage(ExamOptions.customOutcomeKey) private var customOutcome = ExamOptions.customOutcomeDefault
    @AppStorage(ExamOptions.showTimeKey) private var showTime = ExamOptions.showTimeDefault
    @AppStorage(Haptics.key) private var haptics = Haptics.isOnDefault
    @AppStorage(ExpandableImages.key) private var expandsImages = ExpandableImages.isOnDefault
    @State private var erased = false
    @State private var iconFailed = false

    private var keepsExamOptions: Bool { model.isTakingExam }

    private var examOptionsAreDefault: Bool {
        lockedMode == ExamOptions.lockedDefault && customOutcome == ExamOptions.customOutcomeDefault && showTime == ExamOptions.showTimeDefault
    }

    private var isDefault: Bool {
        appearance == .system && icon == .standard && textSize == TextSize.standard
            && colorTheme == ColorTheme.standard && customColor == ColorTheme.standardCustom
            && haptics == Haptics.isOnDefault && expandsImages == ExpandableImages.isOnDefault
            && (keepsExamOptions || examOptionsAreDefault)
    }

    private func showing(_ whenDefault: Bool) -> Binding<Bool> {
        Binding { isPresented && isDefault == whenDefault } set: { if !$0 { isPresented = false } }
    }

    func body(content: Content) -> some View {
        // Kept in the background so their text colour changes nothing else.
        content.background {
            Color.clear
                .alert("Are you sure?", isPresented: showing(false)) {
                    Button("Cancel", role: .cancel) {}
                    // Wait for this alert to close before changing anything or showing the next one.
                    Button("Confirm", role: .destructive) { DispatchQueue.main.async { erase() } }
                } message: {
                    Text("This will clear all settings\(keepsExamOptions ? " except Exam options" : "") and reset them to their default settings. This action cannot be undone.")
                }
                .alert("Nothing to reset", isPresented: showing(true)) { Button("OK", role: .cancel) {} } message: {
                    if keepsExamOptions && !examOptionsAreDefault {
                        Text("All settings except Exam options are already at their default settings. Exam options can’t be reset because an exam is active.")
                    } else {
                        Text("All settings are already at their default settings.")
                    }
                }
                .alert("Settings successfully cleared", isPresented: $erased) { Button("OK", role: .cancel) {} } message: {
                    if keepsExamOptions {
                        Text("All settings except Exam options have been reset to their default settings, because an exam is active.")
                    } else {
                        Text("All settings have been reset to their default settings.")
                    }
                }
                .alert("The app icon couldn’t be reset", isPresented: $iconFailed) { Button("OK", role: .cancel) {} } message: {
                    Text("All other settings\(keepsExamOptions ? " except Exam options" : "") have been reset to their default settings.")
                }
                .tint(.primary)
        }
    }

    private func erase() {
        appearance = .system
        textSize = TextSize.standard
        colorTheme = ColorTheme.standard
        customColor = ColorTheme.standardCustom
        haptics = Haptics.isOnDefault
        expandsImages = ExpandableImages.isOnDefault
        if !keepsExamOptions {
            lockedMode = ExamOptions.lockedDefault
            customOutcome = ExamOptions.customOutcomeDefault
            showTime = ExamOptions.showTimeDefault
        }
        Task {
            // Let light or dark mode finish changing, so the next message opens in the right one.
            try? await Task.sleep(for: .milliseconds(500))
            if icon == .standard { erased = true; return }
            if await AppIconChoice.standard.apply() { icon = .standard; erased = true } else { iconFailed = true }
        }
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
