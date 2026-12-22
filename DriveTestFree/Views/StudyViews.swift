import SwiftUI

struct StudyView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        VStack(spacing: 0) {
            #if os(macOS)
            // On the Mac, review mode and bookmarks have their own places in the sidebar.
            PracticeMode()
            #else
            Picker("Mode", selection: Binding { model.studyMode } set: { Haptics.select(); model.studyMode = $0 }) {
                ForEach(AppModel.StudyMode.allCases) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented).labelsHidden().readingWidth(480).padding(.vertical, 10)

            switch model.studyMode {
            case .practice: PracticeMode()
            case .review: ReviewMode()
            case .bookmarks: BookmarksView()
            }
            #endif
        }
        .background(Color.page).navigationTitle("Study").inlineTitle()
    }
}

/// Review mode on its own page, for the Mac sidebar.
struct QuestionsView: View {
    var body: some View {
        ReviewMode().background(Color.page).navigationTitle("Questions").inlineTitle()
    }
}

private struct PracticeMode: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ScrollView {
            QuestionCard(question: model.studyQuestion, answer: model.studyAnswer, shuffle: model.studyShuffle, onAnswer: model.answerStudy)
                .readingWidth().padding(.vertical, 12)
        }
        .id(model.studyQuestion.id)
        .bottomBar {
            Button("Next question") { Haptics.tap(); model.nextStudyQuestion() }
                .buttonStyle(MainButtonStyle(prominent: model.studyAnswer != nil))
                .keyboardShortcut(.return, modifiers: [])
        }
    }
}

/// Reads through questions in order. The eye shows the answer, and nothing here is answered or logged.
private struct ReviewMode: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        ScrollView {
            QuestionCard(question: model.browseQuestion, answer: nil, style: model.eye == .off ? .hidden : .reveal, hasEye: true, shuffle: model.browseShuffle)
                .readingWidth().padding(.vertical, 12)
        }
        .id(model.browseIndex)
        .bottomBar {
            HStack(spacing: 10) {
                Button { Haptics.tap(); model.previousBrowseQuestion() } label: { Label("Previous", systemImage: "chevron.left") }
                    .buttonStyle(MainButtonStyle(prominent: false))
                    .keyboardShortcut(.leftArrow, modifiers: [])
                Button { Haptics.tap(); model.nextBrowseQuestion() } label: {
                    HStack(spacing: 8) { Text("Next"); Image(systemName: "chevron.right").accessibilityHidden(true) }
                }
                .buttonStyle(MainButtonStyle())
                .keyboardShortcut(.rightArrow, modifiers: [])
            }
        }
    }
}

struct ReviewView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        Group {
            if let question = model.reviewQuestion {
                ScrollView {
                    QuestionCard(question: question, answer: model.reviewAnswer, source: .review, shuffle: model.reviewShuffle, onAnswer: model.answerReview)
                        .readingWidth().padding(.vertical, 12)
                }
                .id(question.id)
                .bottomBar {
                    VStack(spacing: 8) {
                        Button("Next bookmark") { Haptics.tap(); model.nextReviewQuestion() }
                            .buttonStyle(MainButtonStyle(prominent: model.reviewAnswer != nil))
                            .keyboardShortcut(.return, modifiers: [])
                        Text(model.bookmarks.count == 1 ? "1 question bookmarked" : "\(model.bookmarks.count) questions bookmarked")
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                }
            } else {
                ContentUnavailableView("Nothing to review yet", systemImage: "bookmark",
                                       description: Text("Bookmark a question in Study or Exam and it will come up here."))
            }
        }
        // Fill the page, so the background covers it all when only the empty message shows.
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.page).navigationTitle("Review bookmarked").inlineTitle()
        .onAppear { if model.reviewQuestion.map({ !model.isBookmarked($0) }) ?? true { model.nextReviewQuestion() } }
    }
}
