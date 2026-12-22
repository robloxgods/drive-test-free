import Foundation

struct Question: Codable, Identifiable, Hashable {
    enum Category: String, Codable, CaseIterable, Identifiable {
        case rules, signs
        var id: String { rawValue }
        var title: String { self == .rules ? "Rules of the road" : "Road signs" }
    }
    struct Picture: Codable, Hashable, Identifiable {
        let name: String
        let description: String
        var id: String { name }
    }
    struct Option: Codable, Identifiable, Hashable {
        let id: Int
        let text: String
    }

    /// Bookmarks and the log refer to questions by id, so never reuse or renumber ids.
    let id: Int
    let category: Category
    let question: String
    let image: Picture?
    let options: [Option]
    let correctOptionId: Int
    let explanation: String

    /// The options in a mixed-up order. The same seed always gives the same order, so a question
    /// keeps its order while it is on screen and for the whole of an exam.
    func options(shuffledWith seed: UInt64) -> [Option] {
        var rng = SeededGenerator(seed: seed ^ (UInt64(id) &* 0x9E37_79B9_7F4A_7C15))
        return options.shuffled(using: &rng)
    }

    /// A new seed for `options(shuffledWith:)`.
    static func newShuffle() -> UInt64 { .random(in: .min ... .max) }
}

/// SplitMix64: a small generator that gives the same numbers for the same seed.
struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

struct QuestionBank {
    let all: [Question]
    private let byID: [Int: Question]

    init(_ questions: [Question]) {
        all = questions
        byID = Dictionary(uniqueKeysWithValues: questions.map { ($0.id, $0) })
    }

    init(contentsOf url: URL) throws {
        self.init(try JSONDecoder().decode([Question].self, from: Data(contentsOf: url)))
    }

    static let bundled: QuestionBank = {
        guard let url = Bundle.main.url(forResource: "questions", withExtension: "json"),
              let bank = try? QuestionBank(contentsOf: url) else {
            fatalError("questions.json is missing or not valid")
        }
        return bank
    }()

    subscript(id: Int) -> Question? { byID[id] }
    func count(_ category: Question.Category) -> Int { all.count { $0.category == category } }
}
