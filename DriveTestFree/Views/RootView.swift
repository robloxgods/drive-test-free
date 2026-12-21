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
        Group { if isCompact { tabs } else { sidebar } }
            .tint(.accentColor)
            .preferredColorScheme(appearance.scheme)
            .sheet(isPresented: $showSettings) { SettingsView() }
            .onReceive(NotificationCenter.default.publisher(for: .openSettings)) { _ in showSettings = true }
            #if os(macOS)
            .task { if icon != .standard { _ = await icon.apply() } }
            #endif
    }

    private var tabs: some View {
        TabView(selection: $tab) {
            ForEach(Tab.allCases) { item in
                NavigationStack {
                    item.screen.toolbar {
                        ToolbarItemGroup(placement: .cancellationAction) {
                            Button { showSettings = true } label: { Label("Settings", systemImage: "gearshape") }
                            Button {} label: { Text("𝕏") }.disabled(true).accessibilityLabel("Follow on X, coming soon")
                            Button {} label: { Label("Donate, coming soon", systemImage: "cup.and.saucer") }.disabled(true)
                        }
                    }
                }
                .tabItem { Label(item.short, systemImage: item.symbol) }.tag(item)
            }
        }
    }

    private var sidebar: some View {
        NavigationSplitView {
            List(selection: Binding<Tab?> { tab } set: { if let new = $0 { tab = new } }) {
                ForEach(Tab.allCases) { Label($0.title, systemImage: $0.symbol).padding(.vertical, 4).tag($0) }
            }
            .navigationSplitViewColumnWidth(min: 210, ideal: 230)
            .navigationTitle("G1 Driving Test")
            .safeAreaInset(edge: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    Button { showSettings = true } label: { side("Settings") { Image(systemName: "gearshape") } }
                    Button {} label: { side("Follow on X") { Text("𝕏") } }.disabled(true).help("Coming soon")
                    Button {} label: { side("Buy us a coffee") { Image(systemName: "cup.and.saucer") } }.disabled(true).help("Coming soon")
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
