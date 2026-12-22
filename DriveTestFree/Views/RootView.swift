import SwiftUI

enum Tab: String, CaseIterable, Identifiable, Hashable {
    case study, exam, review, log, bookmarks
    var id: String { rawValue }
    /// Short names fit the tab bar on iPhone.
    var short: String { switch self { case .study: "Study"; case .review: "Review"; case .log: "Log"; case .bookmarks: "Bookmarks"; case .exam: "Exam" } }
    var title: String { switch self { case .study: "Study"; case .review: "Review bookmarked"; case .log: "Question log"; case .bookmarks: "Bookmarked"; case .exam: "Exam" } }
    var symbol: String { switch self { case .study: "book"; case .review: "rectangle.stack"; case .log: "clock"; case .bookmarks: "bookmark"; case .exam: "checklist" } }

    @MainActor @ViewBuilder var screen: some View {
        switch self {
        case .study: StudyView()
        case .review: ReviewView()
        case .log: LogView()
        case .bookmarks: BookmarksView()
        case .exam: ExamView()
        }
    }
}

struct RootView: View {
    @State var tab: Tab = .study
    @State private var showSettings = false
    @Environment(AppModel.self) private var model
    @AppStorage("appearance") private var appearance = Appearance.system
    @AppStorage("appIcon") private var icon = AppIconChoice.standard
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var width
    #endif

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
                tabs // ExamView hides the tab bar during an exam.
            } else if model.isTakingExam {
                // The sidebar is hidden during an exam, so Settings moves to the top bar.
                NavigationStack { ExamView().toolbar { settingsToolbarItem } }
            } else {
                sidebar
            }
        }
            .onChange(of: model.isTakingExam, initial: true) { _, taking in if taking { tab = .exam } }
            .tint(.accentColor)
            .preferredColorScheme(appearance.scheme)
            .appTextSize()
            .sheet(isPresented: $showSettings) { SettingsView().environment(model) }
            .onReceive(NotificationCenter.default.publisher(for: .openSettings)) { _ in showSettings = true }
            #if os(macOS)
            .task { _ = await icon.apply() }
            #endif
    }

    private var tabs: some View {
        TabView(selection: $tab) {
            ForEach(Tab.allCases) { item in
                NavigationStack {
                    item.screen.toolbar { settingsToolbarItem }
                }
                .tabItem { Label(item.short, systemImage: item.symbol) }.tag(item)
            }
        }
    }

    private var settingsToolbarItem: some ToolbarContent {
        #if os(iOS)
        ToolbarItem(placement: .topBarLeading) { settingsButton }
        #else
        ToolbarItem(placement: .navigation) { settingsButton }
        #endif
    }

    private var settingsButton: some View {
        Button { showSettings = true } label: { Label("Settings", systemImage: "gearshape") }.help("Settings")
    }

    private var sidebar: some View {
        NavigationSplitView {
            List(selection: Binding<Tab?> { tab } set: { if let new = $0 { tab = new } }) {
                ForEach(Tab.allCases) { Label($0.title, systemImage: $0.symbol).padding(.vertical, 4).tag($0) }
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
                    Button { showSettings = true } label: { side("Settings") { Image(systemName: "gearshape") } }
                }
                .buttonStyle(.plain).padding(12)
            }
        } detail: {
            NavigationStack { tab.screen }.id(tab)
        }
    }

    private func side<Icon: View>(_ title: String, @ViewBuilder icon: () -> Icon) -> some View {
        HStack(spacing: 10) { icon().frame(width: 22); Text(title); Spacer() }
            .padding(.horizontal, 8).frame(minHeight: 36).contentShape(Rectangle())
    }
}
