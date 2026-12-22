import SwiftUI

struct LogView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.theme) private var theme
    @State private var filter: LogEntry.Kind?
    @State private var opened: Question?
    @State private var showClearOptions = false

    var body: some View {
        let entries = model.log.filter { filter == nil || $0.kind == filter }
        VStack(spacing: 0) {
            Picker("Show", selection: $filter) {
                Text("All").tag(LogEntry.Kind?.none)
                Text("Correct").tag(LogEntry.Kind?.some(.right))
                Text("Incorrect").tag(LogEntry.Kind?.some(.wrong))
                Text("Bookmarked").tag(LogEntry.Kind?.some(.bookmarked))
            }
            .pickerStyle(.segmented).labelsHidden().readingWidth().padding(.vertical, 10)

            if entries.isEmpty {
                ContentUnavailableView("No entries yet", systemImage: "clock",
                                       description: Text("Questions you answer or bookmark are listed here, newest first."))
                    .frame(maxHeight: .infinity)
            } else {
                List(entries) { entry in
                    if let question = model.bank[entry.questionID] {
                        Button { Haptics.tap(); opened = question } label: {
                            QuestionRow(question: question, detail: detail(entry), mark: mark(entry.kind)) {}
                        }
                        .buttonStyle(.plain).listRowBackground(Color.page)
                    }
                }
                .listStyle(.plain).scrollContentBackground(.hidden)
            }
        }
        .background(Color.page).navigationTitle("Question log").inlineTitle()
        .navigationDestination(item: $opened) { QuestionDetail(question: $0) }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button { Haptics.tap(); showClearOptions = true } label: {
                    // A white minus on a red circle. iOS tints the symbol's own colours green, and the
                    // Mac toolbar drops palette colours, so each uses the way that works there.
                    Label { Text("Clear logged data") } icon: {
                        #if os(iOS)
                        Image(systemName: "minus.circle.fill").symbolRenderingMode(.palette).foregroundStyle(.white, .red)
                        #else
                        Image(systemName: "minus.circle.fill").symbolRenderingMode(.multicolor)
                        #endif
                    }
                }
                .help("Clear logged data")
            }
        }
        .clearDataAlerts(isPresented: $showClearOptions)
        .onChange(of: filter) { Haptics.select() }
    }

    private func detail(_ entry: LogEntry) -> String {
        let kind = switch entry.kind { case .right: "Correct"; case .wrong: "Incorrect"; case .bookmarked: "Bookmarked" }
        let place = switch entry.source { case .study: " in Study"; case .review: " in Review"; case .exam: " in Exam"; case .other: "" }
        return "\(kind)\(place) · \(entry.date.formatted(date: .abbreviated, time: .shortened))"
    }

    private func mark(_ kind: LogEntry.Kind) -> (symbol: String, color: Color) {
        switch kind {
        case .right: ("checkmark.circle.fill", .right)
        case .wrong: ("xmark.circle.fill", .wrong)
        case .bookmarked: ("bookmark.fill", theme.accent)
        }
    }
}

/// The clear options, the check before clearing, and the message when there is nothing to clear.
/// Used by the button on the Log page and the one in Settings.
private struct ClearDataAlerts: ViewModifier {
    @Binding var isPresented: Bool
    @Environment(AppModel.self) private var model
    @State private var clearing: AppModel.ClearChoice?
    @State private var nothingToClear: AppModel.ClearChoice?
    @State private var cleared: AppModel.ClearChoice?

    private var hasData: Bool { model.canClear(.everything) }

    private func showing(_ empty: Bool) -> Binding<Bool> {
        Binding { isPresented && hasData != empty } set: { if !$0 { isPresented = false } }
    }

    func body(content: Content) -> some View {
        // Kept in the background so their text colour changes nothing else.
        content.background { alerts }
    }

    private var alerts: some View {
        Color.clear
        // An alert rather than a confirmation dialog, which hides Cancel when it shows as a popover.
        .alert("Clear logged data", isPresented: showing(false)) {
            ForEach(AppModel.ClearChoice.allCases) { choice in
                Button(choice.button, role: .destructive) {
                    // Wait for this alert to close before showing the next one.
                    DispatchQueue.main.async {
                        if model.canClear(choice) { clearing = choice } else { nothingToClear = choice }
                    }
                }
            }
            Button("Cancel", role: .cancel) {}
        }
        .alert("No logged data to clear", isPresented: showing(true)) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("There are no logged questions or bookmarks.")
        }
        .alert(nothingToClear == .bookmarks ? "No bookmarks to clear" : "No logged questions to clear",
               isPresented: Binding { nothingToClear != nil } set: { if !$0 { nothingToClear = nil } }) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(nothingToClear == .bookmarks ? "There are no bookmarks." : "There are no logged questions apart from bookmarks.")
        }
        .alert("Are you sure?", isPresented: Binding { clearing != nil } set: { if !$0 { clearing = nil } }, presenting: clearing) { choice in
            Button("Cancel", role: .cancel) {}
            Button("Confirm", role: .destructive) {
                model.clear(choice)
                Haptics.result(true)
                DispatchQueue.main.async { cleared = choice }
            }
        } message: { choice in
            Text("This will clear all logged data from \(choice.target). This action cannot be undone.")
        }
        .alert(cleared?.done.title ?? "", isPresented: Binding { cleared != nil } set: { if !$0 { cleared = nil } }, presenting: cleared) { _ in
            Button("OK", role: .cancel) {}
        } message: { choice in
            Text(choice.done.message)
        }
        // Cancel and OK take the normal text colour: white in Dark appearance, black in Light.
        .tint(.primary)
    }
}

extension View {
    func clearDataAlerts(isPresented: Binding<Bool>) -> some View {
        modifier(ClearDataAlerts(isPresented: isPresented))
    }
}

struct BookmarksView: View {
    enum Order: String, CaseIterable, Identifiable {
        case newest = "Newest first", oldest = "Oldest first", lowID = "Question number, low to high", highID = "Question number, high to low"
        var id: String { rawValue }
    }

    @Environment(AppModel.self) private var model
    @AppStorage("bookmarkOrder") private var order = Order.newest
    @State private var opened: Question?

    private var questions: [Question] {
        let pairs = model.bookmarks.sorted { a, b in
            switch order {
            case .newest: (a.value, a.key) > (b.value, b.key)
            case .oldest: (a.value, a.key) < (b.value, b.key)
            case .lowID: a.key < b.key
            case .highID: a.key > b.key
            }
        }
        return pairs.compactMap { model.bank[$0.key] }
    }

    var body: some View {
        Group {
            if model.bookmarks.isEmpty {
                ContentUnavailableView("No bookmarks yet", systemImage: "bookmark",
                                       description: Text("Tap the bookmark on any question to keep it here."))
            } else {
                List(questions) { question in
                    HStack(spacing: 4) {
                        Button { Haptics.tap(); opened = question } label: {
                            QuestionRow(question: question, detail: "No. \(question.id) · \(model.bookmarks[question.id, default: .now].formatted(date: .abbreviated, time: .shortened))") {}
                        }.buttonStyle(.plain)
                        BookmarkButton(question: question)
                    }
                    .listRowBackground(Color.page)
                }
                .listStyle(.plain).scrollContentBackground(.hidden)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.page)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Picker("Sort by", selection: $order) { ForEach(Order.allCases) { Text($0.rawValue).tag($0) } }.pickerStyle(.inline)
                } label: { Label("Sort", systemImage: "arrow.up.arrow.down") }
                .disabled(model.bookmarks.isEmpty)
            }
        }
        .navigationDestination(item: $opened) { QuestionDetail(question: $0) }
        .onChange(of: order) { Haptics.select() }
    }
}
