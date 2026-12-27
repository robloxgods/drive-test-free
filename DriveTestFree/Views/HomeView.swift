import SwiftUI

/// The first page: the app's name and a button for each place. iPhone and iPad also have a search bar and Reset.
struct HomeView: View {
    enum Place { case study, questions, exam, review, log, bookmarks, settings }

    /// Set to true to open the tutorial. It is set back once that has happened.
    @Binding var startsTutorial: Bool
    let open: (Place) -> Void
    @State private var query = ""
    @State private var showClearData = false
    @State private var showTutorial = false

    /// The buttons in order. `words` are what the search bar finds each one by.
    private enum Item: CaseIterable {
        case study, questions, exam, review, log, bookmarks, settings, tutorial, reset

        var title: String {
            switch self {
            case .study: "Study"; case .questions: "Questions"; case .exam: "Exam"; case .review: "Review"; case .log: "Log"
            case .bookmarks: "Bookmarks"; case .settings: "Settings"; case .tutorial: "Tutorial"; case .reset: "Reset"
            }
        }

        var words: String {
            let related = switch self {
            case .study: "practice practise mode learn quiz random answer"
            case .questions: "review mode all list answers explanations rules signs browse read eye show hide"
            case .exam: "test official custom timer timed mock g1 pass score results"
            case .review: "bookmarked saved quiz practice practise again"
            case .log: "logs history recent past answered correct incorrect wrong right"
            case .bookmarks: "saved list favourites favorites"
            case .settings: "appearance light dark mode text size color colour theme app icon social contacts x twitter discord github help legal report issue problem terms service privacy policy data management preferences options accessibility expandable images zoom vibrations haptics"
            case .tutorial: "help guide how to tour walkthrough learn"
            case .reset: "clear my data delete erase remove logged questions bookmarks"
            }
            return title + " " + related
        }
    }

    private var found: [Item] {
        #if os(macOS)
        Item.allCases.filter { $0 != .reset }
        #else
        Item.allCases.filter { Search.matches(query, $0.words) }
        #endif
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Ontario G1 Driving Exam")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)

                #if os(macOS)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
                    ForEach(found, id: \.self) { button($0) }
                }
                .padding(.top, 8)
                #else
                SearchField(prompt: "Search", text: $query)
                    .background(Color.panel, in: Capsule())
                    .overlay(Capsule().stroke(Color.hairline, lineWidth: 1))
                    .padding(.bottom, 8)

                ForEach(found, id: \.self) { button($0) }
                if found.isEmpty { NoResults() }
                #endif
            }
            .readingWidth().padding(.vertical, 20)
        }
        .scrollDismissesKeyboard(.immediately)
        .clearDataAlerts(isPresented: $showClearData)
        .navigationDestination(isPresented: $showTutorial) { TutorialView { showTutorial = false } }
        .onChange(of: startsTutorial, initial: true) { _, starts in if starts { startsTutorial = false; showTutorial = true } }
        .background(Color.page).navigationTitle("Home").inlineTitle()
    }

    @ViewBuilder private func button(_ item: Item) -> some View {
        switch item {
        case .study: button(item, "book", .study)
        case .questions: button(item, "list.bullet.rectangle", .questions)
        case .exam: button(item, "checklist", .exam)
        case .review: button(item, "rectangle.stack", .review)
        case .log: button(item, "clock", .log)
        case .bookmarks: button(item, "bookmark", .bookmarks)
        case .settings: button(item, "gearshape", .settings)
        case .tutorial:
            Button { Haptics.tap(); showTutorial = true } label: { HomeButtonLabel(title: item.title, symbol: "graduationcap") }
                .buttonStyle(HomeButtonStyle())
        case .reset:
            // The same options as Clear my Data in Settings.
            Button { Haptics.tap(); showClearData = true } label: { HomeButtonLabel(title: item.title, symbol: "minus.circle", color: .wrong) }
                .buttonStyle(HomeButtonStyle())
        }
    }

    private func button(_ item: Item, _ symbol: String, _ place: Place) -> some View {
        Button { Haptics.tap(); open(place) } label: { HomeButtonLabel(title: item.title, symbol: symbol) }
            .buttonStyle(HomeButtonStyle())
    }
}

private struct HomeButtonLabel: View {
    let title: String
    let symbol: String
    /// Colours the icon and the text. Without it, the icon has the theme's colour.
    var color: Color?
    @Environment(\.theme) private var theme
    @ScaledMetric(relativeTo: .title3) private var iconWidth = 28.0

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol).font(.title3).foregroundStyle(color ?? theme.accent).frame(width: iconWidth)
                .accessibilityHidden(true)
            Text(title).font(.headline).foregroundStyle(color ?? .primary)
            Spacer(minLength: 0)
        }
    }
}

/// A rectangular button with smooth corners.
private struct HomeButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Color.panel, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(Color.hairline, lineWidth: 1))
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
