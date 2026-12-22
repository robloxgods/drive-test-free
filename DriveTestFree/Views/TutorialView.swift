import SwiftUI

/// One card of the tutorial. A step with a place gets a button that goes there.
struct TutorialStep: Identifiable {
    let symbol: String
    let title: String
    let text: String
    var points: [String] = []
    var place: HomeView.Place?
    var id: String { title }
}

extension TutorialStep {
    #if os(macOS)
    static let all: [TutorialStep] = [
        TutorialStep(symbol: "hand.wave", title: "Welcome",
                     text: "This tour shows you everything the app can do. Use Next and Back, or the left and right arrow keys, to move through it. Click Open on a step to go straight to that feature."),
        TutorialStep(symbol: "sidebar.left", title: "The sidebar",
                     text: "Use the sidebar on the left to move around the app.",
                     points: ["Home, Study, Questions, Exam, Review, Log and Bookmarks each have their own page",
                              "Settings is at the bottom of the sidebar",
                              "Click the sidebar button at the top to hide or show it"]),
        TutorialStep(symbol: "house", title: "Home",
                     text: "The Home page has a button for every part of the app. It’s the first page you see when you open the app."),
        TutorialStep(symbol: "book", title: "Study",
                     text: "Answer practice questions one at a time. Pick an answer to see right away whether it’s correct, with a short explanation.",
                     points: ["Press 1, 2, 3 or 4 to pick an answer",
                              "Press Return for the next question",
                              "The answers come in a new order each time"],
                     place: .study),
        TutorialStep(symbol: "list.bullet.rectangle", title: "Questions",
                     text: "Read through every question in order. The answers stay hidden until you want to see them, and nothing here is scored.",
                     points: ["Click the eye beside the bookmark to show the correct answer and explanation, and again to hide them",
                              "The answer hides by itself when you move to another question",
                              "Click the eye twice quickly to keep answers showing on every question. Click it once to turn that off",
                              "Click Previous and Next, or press the left and right arrow keys"],
                     place: .questions),
        TutorialStep(symbol: "bookmark", title: "Bookmarks",
                     text: "Click the bookmark at the top right of any question to keep it for later.",
                     points: ["Bookmarks lists every question you’ve bookmarked",
                              "Click a question to open it",
                              "Use the sort button in the toolbar to change the order",
                              "Click the bookmark again to remove it"],
                     place: .bookmarks),
        TutorialStep(symbol: "checklist", title: "Exam",
                     text: "Test yourself the way the real exam works.",
                     points: ["Official exam: 20 rules questions, then 20 sign questions, like the real G1 test",
                              "You need at least 16 correct in each section to pass",
                              "Custom exam: choose how many rules and sign questions you want"],
                     place: .exam),
        TutorialStep(symbol: "stopwatch", title: "Taking an exam",
                     text: "While an exam is running, the sidebar is hidden so you can focus, and a timer shows how long you’ve taken.",
                     points: ["Use the arrow buttons, the arrow keys or the numbered squares to move between questions",
                              "Click Save to mark a question you want to come back to",
                              "Submit each section when you’re done. You can’t go back to it after",
                              "The red power button ends the exam without grading it",
                              "Most settings are locked until you finish",
                              "To keep the menu and settings available, turn off Locked mode under Exam options in Settings before you start"]),
        TutorialStep(symbol: "rectangle.stack", title: "Review",
                     text: "Quiz yourself on the questions you’ve bookmarked, so you can practise the ones you find hardest.",
                     points: ["Answer them just like in Study",
                              "Click Next bookmark for another one"],
                     place: .review),
        TutorialStep(symbol: "clock", title: "Log",
                     text: "See every question you’ve answered or bookmarked, newest first.",
                     points: ["Show all entries, or only Correct, Incorrect or Bookmarked",
                              "Click an entry to see that question again"],
                     place: .log),
        TutorialStep(symbol: "flag", title: "Report a problem",
                     text: "If something in a question looks wrong, click the red flag at the top of it. This starts an email to us about that question.",
                     points: ["You can also report a problem from Settings, under Help and legal"]),
        TutorialStep(symbol: "gearshape", title: "Settings",
                     text: "Open Settings from the bottom of the sidebar, or press Command-comma.",
                     points: ["Choose System, Light or Dark appearance",
                              "Pick a color theme, or make your own with Custom",
                              "Under Exam options, choose Locked mode, pass or fail for custom exams, and whether the stopwatch shows",
                              "Under Accessibility, turn on Expandable Images to click a question’s picture and see it full screen",
                              "Pick a different app icon for the Dock",
                              "Follow us on X, join our Discord or view the app on GitHub",
                              "Find this tutorial, the terms and the privacy policy under Help and legal"],
                     place: .settings),
        TutorialStep(symbol: "checkmark.seal", title: "You’re all set",
                     text: "Good luck on your G1 test! You can come back to this tutorial any time from the Home page, or from Settings, under Help and legal."),
    ]
    #else
    static let all: [TutorialStep] = [
        TutorialStep(symbol: "hand.wave", title: "Welcome",
                     text: "This tour shows you everything the app can do. Use Next and Back to move through it. Tap Open on a step to go straight to that feature."),
        TutorialStep(symbol: "house", title: "Home",
                     text: "The Home page has a button for every part of the app.",
                     points: ["Type in the search bar to find a button",
                              "On iPhone, the tab bar at the bottom takes you to Home, Study, Exam, Review and Log",
                              "On iPad, use the sidebar on the left",
                              "Tap the gear to open Settings",
                              "Reset clears your logged questions, bookmarks or both"]),
        TutorialStep(symbol: "book", title: "Study",
                     text: "Answer practice questions one at a time. Tap an answer to see right away whether it’s correct, with a short explanation.",
                     points: ["Tap Next question for another one",
                              "The answers come in a new order each time",
                              "Switch between Practice mode, Review mode and Bookmarks at the top of the page"],
                     place: .study),
        TutorialStep(symbol: "list.bullet.rectangle", title: "Questions",
                     text: "Review mode in Study goes through every question in order. The answers stay hidden until you want to see them, and nothing here is scored.",
                     points: ["Tap the eye beside the bookmark to show the correct answer and explanation, and again to hide them",
                              "The answer hides by itself when you move to another question",
                              "Tap the eye twice quickly to keep answers showing on every question. Tap it once to turn that off",
                              "Tap Previous and Next to move",
                              "The Questions button on the Home page opens it directly"],
                     place: .questions),
        TutorialStep(symbol: "bookmark", title: "Bookmarks",
                     text: "Tap the bookmark at the top right of any question to keep it for later.",
                     points: ["The Bookmarks option in Study lists every question you’ve bookmarked",
                              "Tap a question to open it",
                              "Tap the sort button to change the order",
                              "Tap the bookmark again to remove it"],
                     place: .bookmarks),
        TutorialStep(symbol: "checklist", title: "Exam",
                     text: "Test yourself the way the real exam works.",
                     points: ["Official exam: 20 rules questions, then 20 sign questions, like the real G1 test",
                              "You need at least 16 correct in each section to pass",
                              "Custom exam: choose how many rules and sign questions you want"],
                     place: .exam),
        TutorialStep(symbol: "stopwatch", title: "Taking an exam",
                     text: "While an exam is running, the menu is hidden so you can focus, and a timer shows how long you’ve taken.",
                     points: ["Use the arrow buttons or the numbered squares to move between questions",
                              "Tap Save to mark a question you want to come back to",
                              "Submit each section when you’re done. You can’t go back to it after",
                              "The red power button ends the exam without grading it",
                              "Most settings are locked until you finish",
                              "To keep the menu and settings available, turn off Locked mode under Exam options in Settings before you start"]),
        TutorialStep(symbol: "rectangle.stack", title: "Review",
                     text: "Quiz yourself on the questions you’ve bookmarked, so you can practise the ones you find hardest.",
                     points: ["Answer them just like in Study",
                              "Tap Next bookmark for another one"],
                     place: .review),
        TutorialStep(symbol: "clock", title: "Log",
                     text: "See every question you’ve answered or bookmarked, newest first.",
                     points: ["Show all entries, or only Correct, Incorrect or Bookmarked",
                              "Tap an entry to see that question again"],
                     place: .log),
        TutorialStep(symbol: "flag", title: "Report a problem",
                     text: "If something in a question looks wrong, tap the red flag at the top of it. This starts an email to us about that question.",
                     points: ["You can also report a problem from Settings, under Help and legal"]),
        TutorialStep(symbol: "gearshape", title: "Settings",
                     text: "Tap the gear to open Settings. Use the search bar at the top to find a setting.",
                     points: ["Choose System, Light or Dark appearance",
                              "Pick a color theme, or make your own with Custom",
                              "Under Exam options, choose Locked mode, pass or fail for custom exams, and whether the stopwatch shows",
                              "Under Accessibility, turn on Expandable Images to tap a question’s picture and see it full screen, or vibrations on iPhone",
                              "Make the text bigger or smaller",
                              "Pick a different app icon for your Home Screen",
                              "Follow us on X, join our Discord or view the app on GitHub",
                              "Read the terms and privacy policy under Help and legal"],
                     place: .settings),
        TutorialStep(symbol: "checkmark.seal", title: "You’re all set",
                     text: "Good luck on your G1 test! You can come back to this tutorial any time from the Home page."),
    ]
    #endif
}

/// Goes to a place in the app, from anywhere below RootView.
private struct OpenPlaceKey: EnvironmentKey {
    static let defaultValue: (HomeView.Place) -> Void = { _ in }
}

extension EnvironmentValues {
    var openPlace: (HomeView.Place) -> Void {
        get { self[OpenPlaceKey.self] }
        set { self[OpenPlaceKey.self] = newValue }
    }
}

/// Walks through the app's features one card at a time.
struct TutorialView: View {
    /// Whether it was opened inside Settings, as it can be on the Mac.
    var inSettings = false
    @Environment(AppModel.self) private var model
    @Environment(\.openPlace) private var openPlace
    @Environment(\.dismiss) private var dismiss
    @Environment(\.theme) private var theme
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault
    @State private var index = 0

    private let steps = TutorialStep.all
    private var isLast: Bool { index == steps.count - 1 }

    var body: some View {
        let step = steps[index]
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 14) {
                    Image(systemName: step.symbol)
                        .font(.system(size: 26, weight: .medium)).foregroundStyle(theme.accent)
                        .frame(width: 56, height: 56).background(Color.panel, in: Circle())
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Step \(index + 1) of \(steps.count)").font(.subheadline).foregroundStyle(.secondary)
                        Text(step.title).font(.title2.bold()).accessibilityAddTraits(.isHeader)
                    }
                }
                Text(step.text).fixedSize(horizontal: false, vertical: true)
                if !step.points.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(step.points, id: \.self) { point in
                            HStack(alignment: .firstTextBaseline, spacing: 10) {
                                Image(systemName: "checkmark.circle.fill").foregroundStyle(theme.accent).accessibilityHidden(true)
                                Text(point).fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .padding(16).frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.panel, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .readingWidth(560).padding(.vertical, 20)
        }
        .id(index)
        .bottomBar {
            VStack(spacing: 12) {
                // Kept in the bar so it shows even when the card has to scroll.
                if let place = step.place { openButton(place, title: step.title) }
                HStack(spacing: 6) {
                    ForEach(steps.indices, id: \.self) { i in
                        Circle().fill(i == index ? theme.accent : Color.hairline).frame(width: 7, height: 7)
                    }
                }
                .accessibilityHidden(true)
                HStack(spacing: 10) {
                    Button { Haptics.tap(); index -= 1 } label: { Label("Back", systemImage: "chevron.left") }
                        .buttonStyle(MainButtonStyle(prominent: false))
                        .disabled(index == 0)
                        .keyboardShortcut(.leftArrow, modifiers: [])
                    Button { Haptics.tap(); if isLast { dismiss() } else { index += 1 } } label: {
                        HStack(spacing: 8) {
                            Text(isLast ? "Finish" : "Next")
                            if !isLast { Image(systemName: "chevron.right").accessibilityHidden(true) }
                        }
                    }
                    .buttonStyle(MainButtonStyle())
                    .keyboardShortcut(.rightArrow, modifiers: [])
                }
            }
        }
        .background(Color.page).navigationTitle("Tutorial").inlineTitle()
    }

    @ViewBuilder private func openButton(_ place: HomeView.Place, title: String) -> some View {
        let label = inSettings && place == .settings ? "Back to Settings" : "Open \(title)"
        // Leaving for another page would end up behind the exam, so wait until it's over.
        let locked = model.isTakingExam && lockedMode && place != .settings
        VStack(spacing: 6) {
            Button { Haptics.tap(); go(place) } label: { Label(label, systemImage: "arrow.up.forward.app") }
                .buttonStyle(MainButtonStyle(prominent: false))
                .disabled(locked)
            if locked { Text("Available after your exam.").font(.footnote).foregroundStyle(.secondary) }
        }
        .frame(maxWidth: .infinity)
    }

    private func go(_ place: HomeView.Place) {
        if inSettings {
            if place == .settings { dismiss() } else { openPlace(place) }
        } else {
            // Settings opens on top, so keep the tutorial underneath to come back to.
            if place != .settings { dismiss() }
            openPlace(place)
        }
    }
}
