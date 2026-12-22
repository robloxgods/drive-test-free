import Foundation
import Observation

struct LogEntry: Codable, Identifiable, Equatable {
    enum Kind: String, Codable, CaseIterable { case right, wrong, bookmarked }
    enum Source: String, Codable { case study, review, exam, other }
    var id = UUID()
    let questionID: Int
    let kind: Kind
    let source: Source
    let date: Date
}

/// Everything the user builds up while studying. Saved to one file on this device.
@MainActor @Observable
final class AppModel {
    /// The log keeps this many right or wrong answers. Bookmarks are counted separately.
    static let logLimit = 1000

    private struct Saved: Codable {
        var bookmarks: [Int: Date] = [:]
        var log: [LogEntry] = []
        var exam: Exam?
        /// Optional, so files saved before this was added still load.
        var browseID: Int?
        var eyeLocked: Bool?
    }

    let bank: QuestionBank
    private let file: URL?
    private(set) var bookmarks: [Int: Date] = [:]
    /// Newest first.
    private(set) var log: [LogEntry] = []
    var exam: Exam? { didSet { if exam != oldValue { save() } } }

    // Study tab. Practice and review keep separate places, so switching modes loses nothing.
    enum StudyMode: String, CaseIterable, Identifiable {
        case practice = "Practice mode", review = "Review mode", bookmarks = "Bookmarks"
        var id: String { rawValue }
    }
    var studyMode = StudyMode.practice
    private(set) var studyQuestion: Question
    var studyAnswer: Int?
    /// A new option order each time a question is shown in study, review mode and review bookmarked.
    private(set) var studyShuffle = Question.newShuffle()
    private(set) var browseShuffle = Question.newShuffle()
    private(set) var reviewShuffle = Question.newShuffle()

    /// Review mode goes through every question in number order. The place is kept between launches.
    private let browseOrder: [Int]
    private(set) var browseIndex = 0
    var browseQuestion: Question { bank[browseOrder[browseIndex]]! }

    /// The eye in review mode. `on` shows the answer to one question, and `locked` shows every answer
    /// until it is turned off. Only `locked` is kept between launches.
    enum Eye { case off, on, locked }
    private(set) var eye = Eye.off
    private var lastEyeTap: Date?

    // Review bookmarked tab: a shuffled deck, so every bookmark comes up before any repeats.
    private(set) var reviewQuestion: Question?
    var reviewAnswer: Int?
    private var reviewDeck: [Int] = []

    init(bank: QuestionBank = .bundled, file: URL? = AppModel.defaultFile) {
        self.bank = bank
        self.file = file
        studyQuestion = bank.all.randomElement()!
        browseOrder = bank.all.map(\.id).sorted()
        if let file, let data = try? Data(contentsOf: file), let saved = try? JSONDecoder().decode(Saved.self, from: data) {
            bookmarks = saved.bookmarks.filter { bank[$0.key] != nil }
            log = saved.log.filter { bank[$0.questionID] != nil }
            browseIndex = saved.browseID.flatMap { browseOrder.firstIndex(of: $0) } ?? 0
            if saved.eyeLocked == true { eye = .locked }
            if let exam = saved.exam, exam.sections.allSatisfy({ $0.questionIDs.allSatisfy { bank[$0] != nil } }) { self.exam = exam }
        }
    }

    nonisolated static var defaultFile: URL? {
        guard let folder = try? FileManager.default.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true) else { return nil }
        // A Mac app that is not sandboxed shares this folder with other apps, so use a folder of our own.
        let own = folder.appending(path: Bundle.main.bundleIdentifier ?? "DriveTestFree")
        try? FileManager.default.createDirectory(at: own, withIntermediateDirectories: true)
        return own.appending(path: "progress.json")
    }

    private func save() {
        guard let file, let data = try? JSONEncoder().encode(Saved(bookmarks: bookmarks, log: log, exam: exam, browseID: browseQuestion.id, eyeLocked: eye == .locked)) else { return }
        try? data.write(to: file, options: .atomic)
    }

    // MARK: Study

    func nextStudyQuestion() {
        studyQuestion = bank.all.filter { $0.id != studyQuestion.id }.randomElement() ?? studyQuestion
        studyAnswer = nil
        studyShuffle = Question.newShuffle()
    }

    func answerStudy(_ option: Int) {
        guard studyAnswer == nil else { return }
        studyAnswer = option
        record(studyQuestion, answer: option, source: .study)
    }

    /// Moves through review mode, going from the last question back to the first and the other way round.
    func nextBrowseQuestion() { browse(by: 1) }
    func previousBrowseQuestion() { browse(by: -1) }

    private func browse(by step: Int) {
        browseIndex = (browseIndex + step + browseOrder.count) % browseOrder.count
        browseShuffle = Question.newShuffle()
        if eye == .on { eye = .off }
        lastEyeTap = nil
        save()
    }

    /// One tap turns the eye on or off. A second tap within `interval` seconds locks it on.
    func tapEye(now: Date = .now, interval: TimeInterval) {
        if let last = lastEyeTap, now.timeIntervalSince(last) <= interval {
            lockEye()
        } else {
            lastEyeTap = now
            eye = eye == .off ? .on : .off
            save()
        }
    }

    /// Keeps the last tap, so the second tap of a pair can't turn the eye off if it arrives after this.
    func lockEye() {
        eye = .locked
        save()
    }

    // MARK: Review bookmarked

    func nextReviewQuestion() {
        reviewDeck.removeAll { bookmarks[$0] == nil }
        if reviewDeck.isEmpty {
            reviewDeck = bookmarks.keys.shuffled()
            // The next card is taken from the end, so keep the last question away from there.
            if reviewDeck.count > 1, reviewDeck.last == reviewQuestion?.id { reviewDeck.swapAt(0, reviewDeck.count - 1) }
        }
        reviewQuestion = reviewDeck.popLast().flatMap { bank[$0] }
        reviewAnswer = nil
        reviewShuffle = Question.newShuffle()
    }

    func answerReview(_ option: Int) {
        guard reviewAnswer == nil, let reviewQuestion else { return }
        reviewAnswer = option
        record(reviewQuestion, answer: option, source: .review)
    }

    // MARK: Bookmarks

    func isBookmarked(_ question: Question) -> Bool { bookmarks[question.id] != nil }

    func toggleBookmark(_ question: Question, source: LogEntry.Source, now: Date = .now) {
        if bookmarks.removeValue(forKey: question.id) == nil {
            bookmarks[question.id] = now
            add([LogEntry(questionID: question.id, kind: .bookmarked, source: source, date: now)])
        }
        save()
    }

    // MARK: Log

    /// What the clear button on the Log page can remove.
    enum ClearChoice: CaseIterable, Identifiable {
        case answers, bookmarks, everything
        var id: Self { self }
        var button: String {
            switch self { case .answers: "Clear Logged Questions"; case .bookmarks: "Clear Bookmarked"; case .everything: "Clear All Logged Data" }
        }
        /// Finishes "This will clear all logged data from …".
        var target: String {
            switch self { case .answers: "logged questions"; case .bookmarks: "bookmarks"; case .everything: "logged questions and bookmarks" }
        }
        /// The message after clearing.
        var done: (title: String, message: String) {
            switch self {
            case .answers: ("Logged questions cleared", "Your logged questions have been cleared. Your bookmarks were kept.")
            case .bookmarks: ("Bookmarks cleared", "Your bookmarks have been cleared. Your logged questions were kept.")
            case .everything: ("All logged data cleared", "Your logged questions and bookmarks have been cleared.")
            }
        }
    }

    /// True when the choice would remove something.
    func canClear(_ choice: ClearChoice) -> Bool {
        switch choice {
        case .answers: log.contains { $0.kind != .bookmarked }
        case .bookmarks: !bookmarks.isEmpty || log.contains { $0.kind == .bookmarked }
        case .everything: !bookmarks.isEmpty || !log.isEmpty
        }
    }

    /// Logged questions are the right and wrong answers in the log. Bookmarks go with their own log entries.
    func clear(_ choice: ClearChoice) {
        switch choice {
        case .answers: log.removeAll { $0.kind != .bookmarked }
        case .bookmarks: bookmarks = [:]; log.removeAll { $0.kind == .bookmarked }
        case .everything: bookmarks = [:]; log = []
        }
        if choice != .answers {
            reviewDeck = []
            reviewQuestion = nil
            reviewAnswer = nil
        }
        save()
    }

    private func record(_ question: Question, answer: Int, source: LogEntry.Source) {
        add([LogEntry(questionID: question.id, kind: answer == question.correctOptionId ? .right : .wrong, source: source, date: .now)])
        save()
    }

    private func add(_ entries: [LogEntry]) {
        log.insert(contentsOf: entries, at: 0)
        var answers = 0, marks = 0
        log.removeAll { entry in
            if entry.kind == .bookmarked { marks += 1; return marks > Self.logLimit }
            answers += 1
            return answers > Self.logLimit
        }
    }

    // MARK: Exam

    /// True from the start of an exam until its results. The app hides its menu meanwhile, if locked mode is on.
    var isTakingExam: Bool { exam.map { !$0.isFinished } ?? false }

    /// Submits the current section. When the exam finishes, its answers go into the log.
    func submitExamSection(now: Date = .now) {
        guard var exam, !exam.isFinished else { return }
        exam.submitSection(now: now)
        if exam.isFinished {
            let entries = exam.sections.flatMap { section in
                section.questionIDs.map { id in
                    LogEntry(questionID: id, kind: section.answers[id] == bank[id]?.correctOptionId ? .right : .wrong, source: .exam, date: now)
                }
            }
            add(entries.reversed())
        }
        self.exam = exam
    }
}
