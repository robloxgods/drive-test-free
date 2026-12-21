import Foundation

struct Question: Codable, Identifiable, Hashable {
    enum Category: String, Codable, CaseIterable, Identifiable {
        case rules, signs
        var id: String { rawValue }
        var title: String { self == .rules ? "Rules of the road" : "Road signs" }
    }
    struct Picture: Codable, Hashable {
        let name: String
        let description: String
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
