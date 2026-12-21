import SwiftUI

struct LogView: View {
    @Environment(AppModel.self) private var model
    @State private var filter: LogEntry.Kind?
    @State private var opened: Question?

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
                        Button { opened = question } label: {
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
        case .bookmarked: ("bookmark.fill", .accentColor)
        }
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
                        Button { opened = question } label: {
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
        .background(Color.page).navigationTitle("Bookmarked").inlineTitle()
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Picker("Sort by", selection: $order) { ForEach(Order.allCases) { Text($0.rawValue).tag($0) } }.pickerStyle(.inline)
                } label: { Label("Sort", systemImage: "arrow.up.arrow.down") }
                .disabled(model.bookmarks.isEmpty)
            }
        }
        .navigationDestination(item: $opened) { QuestionDetail(question: $0) }
    }
}
