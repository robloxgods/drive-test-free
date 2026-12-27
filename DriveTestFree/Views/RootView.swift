import SwiftUI

enum Tab: String, CaseIterable, Identifiable, Hashable {
    case home, study, questions, exam, review, log, bookmarks
    var id: String { rawValue }
    var title: String {
        switch self {
        case .home: "Home"; case .study: "Study"; case .questions: "Questions"; case .exam: "Exam"
        case .review: "Review"; case .log: "Log"; case .bookmarks: "Bookmarks"
        }
    }
    var symbol: String {
        switch self {
        case .home: "house"; case .study: "book"; case .questions: "list.bullet.rectangle"; case .exam: "checklist"
        case .review: "rectangle.stack"; case .log: "clock"; case .bookmarks: "bookmark"
        }
    }

    /// The places in the sidebar or tab bar, in order. The Mac shows Questions
    /// and Bookmarks in the sidebar where iPhone and iPad show them inside Study.
    static var menu: [Tab] {
        #if os(macOS)
        [.home, .study, .questions, .exam, .review, .log, .bookmarks]
        #else
        [.home, .study, .exam, .review, .log]
        #endif
    }

    static let start = Tab.home
}

struct RootView: View {
    @State var tab: Tab = .start
    @State private var showSettings = false
    /// The picture showing full screen, if any.
    @State private var expanded: Question.Picture?
    @AppStorage(Agreement.key) private var hasAgreed = false
    /// True after agreeing to the terms, until the tutorial offer is answered.
    @State private var offersTutorial = false
    /// Asks the Home page to open the tutorial.
    @State private var startsTutorial = false
    @Environment(AppModel.self) private var model
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var width
    #endif

    private var isWelcoming: Bool { !hasAgreed || offersTutorial }

    private var isCompact: Bool {
        #if os(iOS)
        width == .compact
        #else
        false
        #endif
    }

    var body: some View {
        Group {
            if isCompact {
                tabs // ExamView hides the tab bar during an exam in locked mode.
            } else if model.isTakingExam && lockedMode {
                // The sidebar is hidden during an exam in locked mode, so Settings moves to the top bar.
                NavigationStack { ExamView().toolbar { settingsToolbarItem } }
            } else {
                sidebar
            }
        }
            #if os(macOS)
            // The picture covers the whole window. What's behind it is switched off, because its
            // keyboard shortcuts would still work.
            .disabled(expanded != nil)
            .overlay { if let picture = expanded { ImageViewer(picture: picture) { expanded = nil } } }
            #else
            .fullScreenCover(item: $expanded) { picture in ImageViewer(picture: picture) { expanded = nil } }
            #endif
            .welcome(isPresented: isWelcoming, offersTutorial: $offersTutorial) {
                // The Home page is out of reach during an exam in locked mode, so there is nothing to offer then.
                offersTutorial = !(model.isTakingExam && lockedMode)
                hasAgreed = true
            } openTutorial: {
                tab = .home
                startsTutorial = true
            }
            .onChange(of: model.isTakingExam, initial: true) { _, taking in if taking { tab = .exam } }
            .appTheme()
            .preferredColorScheme(appearance.scheme)
            .appTextSize()
            .environment(\.openPlace, SharedAction(open))
            .environment(\.expandImage, SharedAction { expanded = $0 })
            .sheet(isPresented: $showSettings) { SettingsView().environment(model).environment(\.openPlace, SharedAction(open)) }
            .onReceive(NotificationCenter.default.publisher(for: .openSettings)) { _ in if expanded == nil && !isWelcoming { showSettings = true } }
            #if os(macOS)
            .task { _ = await icon.apply() }
            #endif
    }

    private var tabs: some View {
        TabView(selection: Binding { tab } set: { Haptics.select(); tab = $0 }) {
            ForEach(Tab.menu) { item in
                NavigationStack {
                    screen(item).toolbar { settingsToolbarItem }
                }
                .tabItem { Label(item.title, systemImage: item.symbol) }.tag(item)
            }
        }
    }

    @ViewBuilder private func screen(_ item: Tab) -> some View {
        switch item {
        case .home: HomeView(startsTutorial: $startsTutorial, open: open)
        case .study: StudyView()
        case .exam: ExamView()
        case .review: ReviewView()
        case .log: LogView()
        case .questions: QuestionsView()
        case .bookmarks: BookmarksView().navigationTitle("Bookmarks")
        }
    }

    /// Follows a button on the Home page or in the tutorial.
    private func open(_ place: HomeView.Place) {
        if place != .settings { showSettings = false }
        switch place {
        case .study: model.studyMode = .practice; tab = .study
        #if os(macOS)
        case .questions: tab = .questions
        case .bookmarks: tab = .bookmarks
        #else
        case .questions: model.studyMode = .review; tab = .study
        case .bookmarks: model.studyMode = .bookmarks; tab = .study
        #endif
        case .exam: tab = .exam
        case .review: tab = .review
        case .log: tab = .log
        case .settings: showSettings = true
        }
    }

    private var settingsToolbarItem: some ToolbarContent {
        #if os(iOS)
        ToolbarItem(placement: .topBarLeading) { settingsButton }
        #else
        ToolbarItem(placement: .navigation) {
            // Hidden while a picture is open. Something has to stay here: the window shrinks if its toolbar is empty.
            if expanded == nil { settingsButton } else { Color.clear.frame(width: 1, height: 1).accessibilityHidden(true) }
        }
        #endif
    }

    private var settingsButton: some View {
        Button { Haptics.tap(); showSettings = true } label: { Label("Settings", systemImage: "gearshape") }.help("Settings")
    }

    private var sidebar: some View {
        NavigationSplitView {
            List(selection: Binding<Tab?> { tab } set: { if let new = $0 { Haptics.select(); tab = new } }) {
                ForEach(Tab.menu) { item in
                    #if os(macOS)
                    SidebarRow(item: item, isSelected: item == tab).tag(item)
                    #else
                    Label(item.title, systemImage: item.symbol).padding(.vertical, 4).tag(item)
                    #endif
                }
            }
            #if os(iOS)
            .navigationSplitViewColumnWidth(280)
            #else
            .navigationSplitViewColumnWidth(min: 210, ideal: 230)
            #endif
            #if os(iOS)
            .navigationTitle("G1 Drive Exam") // shorter: the longer name is cut off on smaller iPads
            #else
            .navigationTitle("G1 Driving Exam")
            #endif
            .safeAreaInset(edge: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    Button { Haptics.tap(); showSettings = true } label: { side("Settings") { Image(systemName: "gearshape") } }
                }
                .buttonStyle(.plain).padding(12)
            }
        } detail: {
            NavigationStack { screen(tab) }.id(tab)
        }
    }

    private func side<Icon: View>(_ title: String, @ViewBuilder icon: () -> Icon) -> some View {
        HStack(spacing: 10) { icon().frame(width: 22); Text(title); Spacer() }
            .padding(.horizontal, 8).frame(minHeight: 36).contentShape(Rectangle())
    }
}

#if os(macOS)
/// A row in the Mac sidebar. macOS draws its icons and selection in the app's fixed accent colour,
/// so this draws them in the colour theme instead.
private struct SidebarRow: View {
    let item: Tab
    let isSelected: Bool
    @Environment(\.theme) private var theme
    @Environment(\.controlActiveState) private var window

    var body: some View {
        let isActive = window != .inactive
        let isFilled = isSelected && isActive
        Label {
            Text(item.title).foregroundStyle(isFilled ? theme.onAccent : .primary)
        } icon: {
            Image(systemName: item.symbol).foregroundStyle(isFilled ? theme.onAccent : isActive ? theme.accent : .secondary)
        }
        .padding(.vertical, 4)
        .listRowBackground(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(isFilled ? theme.accent : isSelected ? Color.primary.opacity(0.12) : .clear)
                .padding(.horizontal, 10)
        )
    }
}
#endif
