import Foundation

/// One exam, from its first question to its results. Answers are never graded on screen until `isFinished`.
struct Exam: Codable, Equatable {
    enum Mode: String, Codable { case official, custom }

    struct Section: Codable, Equatable {
        let category: Question.Category
        let questionIDs: [Int]
        var answers: [Int: Int] = [:]
        var saved: Set<Int> = []
        var index = 0

        var currentID: Int { questionIDs[index] }
        var unanswered: [Int] { questionIDs.filter { answers[$0] == nil } }
    }

    struct Score: Equatable {
        let right: Int
        let total: Int
        var passes: Bool { right >= Exam.passMark(total) }
        var percent: Int { total == 0 ? 0 : Int((Double(right) / Double(total) * 100).rounded()) }
    }

    static let officialCount = 20
    /// The fewest right answers that pass a section: 80%, so 16 of 20 in the official exam.
    static func passMark(_ total: Int) -> Int { (total * 4 + 4) / 5 }

    let mode: Mode
    let started: Date
    private(set) var ended: Date?
    private(set) var sectionIndex = 0
    /// Mixes up the options, the same way for the whole exam. Exams saved before this was added have none.
    private(set) var optionShuffle: UInt64?
    var shuffle: UInt64 { optionShuffle ?? 0 }
    var sections: [Section]

    /// Sections asked for with no questions are left out. Counts are limited to what the bank holds.
    init?(mode: Mode, counts: [Question.Category: Int], bank: QuestionBank, now: Date = .now) {
        self.mode = mode
        started = now
        optionShuffle = Question.newShuffle()
        sections = Question.Category.allCases.compactMap { category in
            let pool = bank.all.filter { $0.category == category }.map(\.id).shuffled()
            let picked = Array(pool.prefix(max(0, counts[category] ?? 0)))
            return picked.isEmpty ? nil : Section(category: category, questionIDs: picked)
        }
        if sections.isEmpty { return nil }
    }

    static func official(bank: QuestionBank) -> Exam? {
        Exam(mode: .official, counts: [.rules: officialCount, .signs: officialCount], bank: bank)
    }

    /// What is wrong with a typed question count, or nil if it can be used.
    static func countProblem(_ text: String, limit: Int) -> String? {
        let text = text.trimmingCharacters(in: .whitespaces)
        if text.isEmpty { return "Enter a number from 0 to \(limit)." }
        let digits = text.hasPrefix("-") ? text.dropFirst() : text[...]
        guard !digits.isEmpty, digits.allSatisfy({ "0123456789".contains($0) }) else { return "Enter a whole number from 0 to \(limit)." }
        if text.hasPrefix("-"), digits.contains(where: { $0 != "0" }) { return "The number can’t be negative." }
        // Too long for Int also means far over the limit.
        if Int(text) ?? .max > limit { return "There are only \(limit) questions. Enter \(limit) or fewer." }
        return nil
    }

    var isFinished: Bool { ended != nil }
    var isLastSection: Bool { sectionIndex == sections.count - 1 }

    var section: Section {
        get { sections[sectionIndex] }
        set { if !isFinished { sections[sectionIndex] = newValue } }
    }

    /// Locks the current section, then opens the next one or finishes the exam.
    mutating func submitSection(now: Date = .now) {
        guard !isFinished else { return }
        if isLastSection { ended = now } else { sectionIndex += 1 }
    }

    func elapsed(at now: Date = .now) -> TimeInterval { max(0, (ended ?? now).timeIntervalSince(started)) }

    func score(_ section: Section, bank: QuestionBank) -> Score {
        Score(right: section.questionIDs.count { section.answers[$0] != nil && section.answers[$0] == bank[$0]?.correctOptionId },
              total: section.questionIDs.count)
    }

    func total(bank: QuestionBank) -> Score {
        let scores = sections.map { score($0, bank: bank) }
        return Score(right: scores.reduce(0) { $0 + $1.right }, total: scores.reduce(0) { $0 + $1.total })
    }

    /// Each section must reach the pass mark on its own. A custom exam has no outcome unless asked for.
    func passed(bank: QuestionBank, gradingCustom: Bool = false) -> Bool? {
        guard mode == .official || gradingCustom, isFinished else { return nil }
        return sections.allSatisfy { score($0, bank: bank).passes }
    }
}
