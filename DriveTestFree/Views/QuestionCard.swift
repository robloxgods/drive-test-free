import SwiftUI

/// A question with its picture and options.
struct QuestionCard: View {
    enum Style {
        case study   // shows right and wrong once answered
        case exam    // shows only what is selected
        case results // shows right and wrong, and cannot be changed
        case reveal  // shows only the correct answer, and cannot be answered
    }

    let question: Question
    let answer: Int?
    var style: Style = .study
    var source: LogEntry.Source = .study
    /// Shown in place of the category and number, for example "Question 3 of 20".
    var heading: String?
    /// Adds a Save button. Used in exams to mark a question to come back to.
    var saved: Binding<Bool>?
    /// Decides the order of the options. See `Question.options(shuffledWith:)`.
    var shuffle: UInt64 = 0
    var onAnswer: (Int) -> Void = { _ in }

    @Environment(AppModel.self) private var model
    @Environment(\.theme) private var theme
    @Environment(\.expandImage) private var expandImage
    @AppStorage(ExpandableImages.key) private var expandsImages = ExpandableImages.isOnDefault
    private var graded: Bool { style == .results || style == .reveal || (style == .study && answer != nil) }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 4) {
                let strong = style == .reveal || heading != nil
                Text(heading ?? "\(question.category.title) · No. \(question.id)")
                    .font(strong ? .headline : .subheadline)
                    .foregroundStyle(strong ? Color.primary : Color.secondary)
                Spacer()
                if let saved { SaveButton(isSaved: saved) }
                ReportButton(question: question) {
                    Image(systemName: "flag.fill").foregroundStyle(Color.wrong).frame(width: 44, height: 44).contentShape(Rectangle())
                }
                .accessibilityLabel("Report an issue with this question").help("Report an issue with this question")
                BookmarkButton(question: question, source: source)
            }
            .buttonStyle(.plain)

            if let image = question.image {
                if expandsImages {
                    Button { Haptics.tap(); expandImage(image) } label: { picture(image).contentShape(RoundedRectangle(cornerRadius: 18)) }
                        .buttonStyle(.plain).accessibilityHint("Expands the image")
                } else {
                    picture(image)
                }
            }

            Text(question.question)
                .font(.title2.weight(.semibold)).fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 10) {
                let options = question.options(shuffledWith: shuffle)
                ForEach(Array(options.enumerated()), id: \.element.id) { place, option in row(option, key: place + 1) }
            }

            if graded {
                VStack(alignment: .leading, spacing: 6) {
                    Text(verdict).font(.headline).foregroundStyle(style == .reveal || answer == question.correctOptionId ? Color.right : Color.wrong)
                    Text(question.explanation).fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16).background(Color.panel, in: RoundedRectangle(cornerRadius: 14))
                .accessibilityElement(children: .combine)
            }
        }
    }

    private func picture(_ image: Question.Picture) -> some View {
        Image(image.name).resizable().scaledToFit()
            .frame(height: 170)
            .frame(maxWidth: .infinity).padding(.vertical, 22)
            .background(Color.panel, in: RoundedRectangle(cornerRadius: 18))
            .accessibilityLabel(image.description)
    }

    /// Exams give every answer the same tap, so it can't reveal which one is right.
    private func choose(_ option: Question.Option) {
        if style == .study { Haptics.result(option.id == question.correctOptionId) } else { Haptics.tap() }
        onAnswer(option.id)
    }

    private var verdict: String {
        if style == .reveal { return "Why this is correct" }
        guard let answer else { return "Not answered" }
        return answer == question.correctOptionId ? "Correct" : "Incorrect"
    }

    /// `key` is the option's place on screen, so pressing 1 on a keyboard picks the top option.
    private func row(_ option: Question.Option, key: Int) -> some View {
        let picked = answer == option.id
        let isRight = graded && option.id == question.correctOptionId
        let isWrong = graded && picked && !isRight
        let tint: Color = isRight ? .right : isWrong ? .wrong : theme.accent
        let marked = isRight || isWrong || (picked && !graded)
        return Button { choose(option) } label: {
            HStack(spacing: 14) {
                Image(systemName: isRight ? "checkmark.circle.fill" : isWrong ? "xmark.circle.fill" : picked ? "largecircle.fill.circle" : "circle")
                    .font(.title3).foregroundStyle(marked ? tint : Color.secondary)
                Text(option.text).multilineTextAlignment(.leading).fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 16).padding(.vertical, 12).frame(minHeight: 54)
            .background(marked ? tint.opacity(0.12) : Color.clear, in: RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(marked ? tint : Color.hairline, lineWidth: marked ? 2 : 1))
            .contentShape(RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
        .allowsHitTesting(!graded)
        .keyboardShortcut(KeyEquivalent(Character("\(key)")), modifiers: [])
        .accessibilityValue(isRight ? "Correct answer" : isWrong ? "Your answer, incorrect" : picked ? "Selected" : "")
    }
}

private struct SaveButton: View {
    @Binding var isSaved: Bool

    var body: some View {
        Button { Haptics.tap(); isSaved.toggle() } label: {
            Label(isSaved ? "Saved" : "Save", systemImage: isSaved ? "star.fill" : "star")
                .font(.subheadline.weight(.semibold)).lineLimit(1).fixedSize()
                .padding(.horizontal, 12).frame(minHeight: 36)
                .foregroundStyle(isSaved ? Color.black : Color.primary)
                .background(isSaved ? Color.saved : Color.panel, in: Capsule())
                .frame(minHeight: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isSaved ? "Saved for later" : "Save for later").help("Mark this question so you can come back to it")
    }
}

struct BookmarkButton: View {
    let question: Question
    var source: LogEntry.Source = .other
    @Environment(AppModel.self) private var model
    @Environment(\.theme) private var theme

    var body: some View {
        let on = model.isBookmarked(question)
        Button { Haptics.tap(); model.toggleBookmark(question, source: source) } label: {
            Image(systemName: on ? "bookmark.fill" : "bookmark")
                .foregroundStyle(theme.accent).frame(width: 44, height: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(on ? "Remove bookmark" : "Bookmark this question").help(on ? "Remove bookmark" : "Bookmark this question")
    }
}

/// One line for a question in the log, bookmarks and results.
struct QuestionRow<Trailing: View>: View {
    let question: Question
    let detail: String
    var mark: (symbol: String, color: Color)?
    @ViewBuilder let trailing: Trailing

    var body: some View {
        HStack(spacing: 14) {
            if let mark { Image(systemName: mark.symbol).font(.title3).foregroundStyle(mark.color).frame(width: 24).accessibilityHidden(true) }
            VStack(alignment: .leading, spacing: 3) {
                Text(question.question).lineLimit(2)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            if let image = question.image {
                Image(image.name).resizable().scaledToFit().frame(width: 40, height: 40).accessibilityLabel(image.description)
            }
            trailing
        }
        .padding(.vertical, 4).contentShape(Rectangle())
    }
}

/// A question opened from a list, with its answer showing.
struct QuestionDetail: View {
    let question: Question
    @State private var shuffle = Question.newShuffle()
    var body: some View {
        ScrollView {
            QuestionCard(question: question, answer: nil, style: .reveal, source: .other, shuffle: shuffle)
                .readingWidth().padding(.vertical, 16)
        }
        .background(Color.page).navigationTitle("Question \(question.id)").inlineTitle()
    }
}
