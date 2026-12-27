import SwiftUI

/// One card of the tutorial. A step with a place gets a button that goes there.
struct TutorialStep: Identifiable {
    let symbol: String
    let title: String
    let text: String
    /// A screenshot in Assets, with a numbered box around each thing that a marked point describes.
    /// It has its own version for iPhone, iPad and Mac, in light and dark.
    var picture: String?
    var points: [Point] = []
    var place: HomeView.Place?
    var id: String { title }

    /// The number beside each point, for the ones marked in the picture.
    var numbered: [(point: Point, number: Int?)] {
        var last = 0
        return points.map { point in
            if point.isMarked { last += 1 }
            return (point, point.isMarked ? last : nil)
        }
    }

    struct Point: Hashable, ExpressibleByStringLiteral {
        let text: String
        var isMarked = false

        init(stringLiteral text: String) { self.text = text }
        private init(_ text: String, isMarked: Bool) { self.text = text; self.isMarked = isMarked }

        static func marked(_ text: String) -> Point { Point(text, isMarked: true) }
        #if os(iOS)
        /// Marked only in the picture for one kind of device.
        @MainActor static func marked(_ text: String, on device: UIUserInterfaceIdiom) -> Point {
            Point(text, isMarked: UIDevice.current.userInterfaceIdiom == device)
        }
        #endif
    }
}

@MainActor extension TutorialStep {
    #if os(macOS)
    static let all: [TutorialStep] = [
        TutorialStep(symbol: "hand.wave", title: "Welcome",
                     text: "This tour shows you everything the app can do. Use Next and Back, or the left and right arrow keys, to move through it. Click Open on a step to go straight to that feature. The numbers on each picture match the numbers in the list below it."),
        TutorialStep(symbol: "sidebar.left", title: "The sidebar",
                     text: "Use the sidebar on the left to move around the app.",
                     picture: "tutorial-sidebar",
                     points: [.marked("Home, Study, Questions, Exam, Review, Log and Bookmarks each have their own page"),
                              .marked("Settings is at the bottom of the sidebar"),
                              .marked("Click the sidebar button at the top to hide or show it")]),
        TutorialStep(symbol: "house", title: "Home",
                     text: "The Home page has a button for every part of the app. It’s the first page you see when you open the app."),
        TutorialStep(symbol: "book", title: "Study",
                     text: "Answer practice questions one at a time. Pick an answer to see right away whether it’s correct, with a short explanation.",
                     picture: "tutorial-study",
                     points: [.marked("Press 1, 2, 3 or 4 to pick an answer"),
                              .marked("Press Return for the next question"),
                              "The answers come in a new order each time"],
                     place: .study),
        TutorialStep(symbol: "list.bullet.rectangle", title: "Questions",
                     text: "Read through every question in order. The answers stay hidden until you want to see them, and nothing here is scored.",
                     picture: "tutorial-questions",
                     points: [.marked("Click the eye beside the bookmark to show the correct answer and explanation, and again to hide them"),
                              "The answer hides by itself when you move to another question",
                              "Click the eye twice quickly to keep answers showing on every question. Click it once to turn that off",
                              .marked("Click Previous and Next, or press the left and right arrow keys")],
                     place: .questions),
        TutorialStep(symbol: "bookmark", title: "Bookmarks",
                     text: "Click the bookmark at the top right of any question to keep it for later.",
                     picture: "tutorial-bookmarks",
                     points: ["Bookmarks lists every question you’ve bookmarked",
                              .marked("Click a question to open it"),
                              .marked("Use the sort button in the toolbar to change the order"),
                              .marked("Click the bookmark again to remove it")],
                     place: .bookmarks),
        TutorialStep(symbol: "checklist", title: "Exam",
                     text: "Test yourself the way the real exam works.",
                     picture: "tutorial-exam",
                     points: [.marked("Official exam: 20 rules questions, then 20 sign questions, like the real G1 test"),
                              "You need at least 16 correct in each section to pass",
                              .marked("Custom exam: choose how many rules and sign questions you want")],
                     place: .exam),
        TutorialStep(symbol: "stopwatch", title: "Taking an exam",
                     text: "While an exam is running, the sidebar is hidden so you can focus, and a timer shows how long you’ve taken.",
                     picture: "tutorial-taking",
                     points: [.marked("Use the arrow buttons, the arrow keys or the numbered squares to move between questions"),
                              .marked("Click Save to mark a question you want to come back to"),
                              .marked("Submit each section when you’re done. You can’t go back to it after"),
                              .marked("The red power button ends the exam without grading it"),
                              "Most settings are locked until you finish",
                              "To keep the menu and settings available, turn off Locked mode under Exam options in Settings before you start"]),
        TutorialStep(symbol: "rectangle.stack", title: "Review",
                     text: "Quiz yourself on the questions you’ve bookmarked, so you can practise the ones you find hardest.",
                     picture: "tutorial-review",
                     points: ["Answer them just like in Study",
                              .marked("Click Next bookmark for another one")],
                     place: .review),
        TutorialStep(symbol: "clock", title: "Log",
                     text: "See every question you’ve answered or bookmarked, newest first.",
                     picture: "tutorial-log",
                     points: [.marked("Show all entries, or only Correct, Incorrect or Bookmarked"),
                              .marked("Click an entry to see that question again")],
                     place: .log),
        TutorialStep(symbol: "flag", title: "Report a problem",
                     text: "If something in a question looks wrong, you can tell us about it.",
                     picture: "tutorial-report",
                     points: [.marked("Click the red flag at the top of the question. This starts an email to us about it"),
                              "You can also report a problem from Settings, under Help and legal"]),
        TutorialStep(symbol: "gearshape", title: "Settings",
                     text: "Open Settings from the bottom of the sidebar, or press Command-comma.",
                     picture: "tutorial-settings",
                     points: [.marked("Choose System, Light or Dark appearance"),
                              .marked("Pick a color theme, or make your own with Custom"),
                              .marked("Pick a different app icon for the Dock"),
                              "Under Exam options, choose Locked mode, pass or fail for custom exams, and whether the stopwatch shows",
                              "Under Accessibility, turn on Expandable Images to click a question’s picture and see it full screen",
                              "Follow us on X, join our Discord or view the app on GitHub",
                              "Find this tutorial, the terms and the privacy policy under Help and legal"],
                     place: .settings),
        TutorialStep(symbol: "checkmark.seal", title: "You’re all set",
                     text: "Good luck on your G1 test! You can come back to this tutorial any time from the Home page, or from Settings, under Help and legal."),
    ]
    #else
    static let all: [TutorialStep] = [
        TutorialStep(symbol: "hand.wave", title: "Welcome",
                     text: "This tour shows you everything the app can do. Use Next and Back to move through it. Tap Open on a step to go straight to that feature. The numbers on each picture match the numbers in the list below it."),
        TutorialStep(symbol: "house", title: "Home",
                     text: "The Home page has a button for every part of the app.",
                     picture: "tutorial-home",
                     points: [.marked("Tap the gear to open Settings"),
                              .marked("Type in the search bar to find a button"),
                              .marked("Reset clears your logged questions, bookmarks or both"),
                              .marked("On iPhone, the tab bar at the bottom takes you to Home, Study, Exam, Review and Log", on: .phone),
                              .marked("On iPad, use the sidebar on the left", on: .pad)]),
        TutorialStep(symbol: "book", title: "Study",
                     text: "Answer practice questions one at a time. Tap an answer to see right away whether it’s correct, with a short explanation.",
                     picture: "tutorial-study",
                     points: [.marked("Switch between Practice mode, Review mode and Bookmarks at the top of the page"),
                              .marked("Tap Next question for another one"),
                              "The answers come in a new order each time"],
                     place: .study),
        TutorialStep(symbol: "list.bullet.rectangle", title: "Questions",
                     text: "Review mode in Study goes through every question in order. The answers stay hidden until you want to see them, and nothing here is scored.",
                     picture: "tutorial-questions",
                     points: [.marked("Tap the eye beside the bookmark to show the correct answer and explanation, and again to hide them"),
                              "The answer hides by itself when you move to another question",
                              "Tap the eye twice quickly to keep answers showing on every question. Tap it once to turn that off",
                              .marked("Tap Previous and Next to move"),
                              "The Questions button on the Home page opens it directly"],
                     place: .questions),
        TutorialStep(symbol: "bookmark", title: "Bookmarks",
                     text: "Tap the bookmark at the top right of any question to keep it for later.",
                     picture: "tutorial-bookmarks",
                     points: [.marked("The Bookmarks option in Study lists every question you’ve bookmarked"),
                              .marked("Tap a question to open it"),
                              .marked("Tap the sort button to change the order"),
                              .marked("Tap the bookmark again to remove it")],
                     place: .bookmarks),
        TutorialStep(symbol: "checklist", title: "Exam",
                     text: "Test yourself the way the real exam works.",
                     picture: "tutorial-exam",
                     points: [.marked("Official exam: 20 rules questions, then 20 sign questions, like the real G1 test"),
                              "You need at least 16 correct in each section to pass",
                              .marked("Custom exam: choose how many rules and sign questions you want")],
                     place: .exam),
        TutorialStep(symbol: "stopwatch", title: "Taking an exam",
                     text: "While an exam is running, the menu is hidden so you can focus, and a timer shows how long you’ve taken.",
                     picture: "tutorial-taking",
                     points: [.marked("Use the arrow buttons or the numbered squares to move between questions"),
                              .marked("Tap Save to mark a question you want to come back to"),
                              .marked("Submit each section when you’re done. You can’t go back to it after"),
                              .marked("The red power button ends the exam without grading it"),
                              "Most settings are locked until you finish",
                              "To keep the menu and settings available, turn off Locked mode under Exam options in Settings before you start"]),
        TutorialStep(symbol: "rectangle.stack", title: "Review",
                     text: "Quiz yourself on the questions you’ve bookmarked, so you can practise the ones you find hardest.",
                     picture: "tutorial-review",
                     points: ["Answer them just like in Study",
                              .marked("Tap Next bookmark for another one")],
                     place: .review),
        TutorialStep(symbol: "clock", title: "Log",
                     text: "See every question you’ve answered or bookmarked, newest first.",
                     picture: "tutorial-log",
                     points: [.marked("Show all entries, or only Correct, Incorrect or Bookmarked"),
                              .marked("Tap an entry to see that question again")],
                     place: .log),
        TutorialStep(symbol: "flag", title: "Report a problem",
                     text: "If something in a question looks wrong, you can tell us about it.",
                     picture: "tutorial-report",
                     points: [.marked("Tap the red flag at the top of the question. This starts an email to us about it"),
                              "You can also report a problem from Settings, under Help and legal"]),
        TutorialStep(symbol: "gearshape", title: "Settings",
                     text: "Tap the gear to open Settings. Use the search bar at the top to find a setting.",
                     picture: "tutorial-settings",
                     points: [.marked("Choose System, Light or Dark appearance"),
                              .marked("Make the text bigger or smaller"),
                              .marked("Pick a color theme, or make your own with Custom"),
                              .marked("Pick a different app icon for your Home Screen"),
                              "Under Exam options, choose Locked mode, pass or fail for custom exams, and whether the stopwatch shows",
                              "Under Accessibility, turn on Expandable Images to tap a question’s picture and see it full screen, or vibrations on iPhone",
                              "Follow us on X, join our Discord or view the app on GitHub",
                              "Read the terms and privacy policy under Help and legal"],
                     place: .settings),
        TutorialStep(symbol: "checkmark.seal", title: "You’re all set",
                     text: "Good luck on your G1 test! You can come back to this tutorial any time from the Home page."),
    ]
    #endif
}

/// Something RootView does for the pages below it. RootView makes its actions again each time it updates, and
/// closures never count as equal, so passing them on directly redraws those pages and RootView in turn without
/// end, which freezes the iPad app. These count as equal, because the new one does the same as the old one.
struct SharedAction<Value>: Equatable {
    private let run: ((Value) -> Void)?

    /// Does nothing without a closure.
    init(_ run: ((Value) -> Void)? = nil) { self.run = run }

    func callAsFunction(_ value: Value) { run?(value) }

    static func == (a: Self, b: Self) -> Bool { (a.run == nil) == (b.run == nil) }
}

/// Goes to a place in the app, from anywhere below RootView.
private struct OpenPlaceKey: EnvironmentKey {
    static let defaultValue = SharedAction<HomeView.Place>()
}

extension EnvironmentValues {
    var openPlace: SharedAction<HomeView.Place> {
        get { self[OpenPlaceKey.self] }
        set { self[OpenPlaceKey.self] = newValue }
    }
}

/// Walks through the app's features one card at a time.
struct TutorialView: View {
    /// Whether it was opened inside Settings.
    var inSettings = false
    /// Goes back to the page before. The dismiss action isn't read here, because it changes whenever the iPad's
    /// sidebar layout updates, which would redraw this page and update the layout again without end.
    let close: () -> Void
    @Environment(AppModel.self) private var model
    @Environment(\.openPlace) private var openPlace
    @Environment(\.theme) private var theme
    @Environment(\.expandImage) private var expandImage
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault
    @AppStorage(ExpandableImages.key) private var expandsImages = ExpandableImages.isOnDefault
    @State private var index = 0
    /// The picture showing over the tutorial. Only used in Settings, which covers the page RootView shows pictures on.
    @State private var expanded: Question.Picture?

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
                if let name = step.picture { picture(Question.Picture(name: name, description: "Screenshot for \(step.title), with numbers that match the list below")) }
                if !step.points.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(step.numbered, id: \.point) { point, number in
                            HStack(alignment: .firstTextBaseline, spacing: 10) {
                                if let number {
                                    Image(systemName: "\(number).circle.fill").symbolRenderingMode(.palette)
                                        .foregroundStyle(.white, Color.marker).accessibilityLabel("\(number)")
                                } else {
                                    Image(systemName: "checkmark.circle.fill").foregroundStyle(theme.accent).accessibilityHidden(true)
                                }
                                Text(point.text).fixedSize(horizontal: false, vertical: true)
                            }
                            .accessibilityElement(children: .combine)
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
                    Button { Haptics.tap(); if isLast { close() } else { index += 1 } } label: {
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
        .background(Color.page)
        .disabled(expanded != nil) // its keyboard shortcuts would still work behind the picture
        .overlay { if let picture = expanded { ImageViewer(picture: picture) { expanded = nil } } }
        .navigationTitle("Tutorial").inlineTitle()
    }

    /// Opens full screen when Expandable Images is on, like the pictures in questions.
    @ViewBuilder private func picture(_ picture: Question.Picture) -> some View {
        let image = Image(picture.name).resizable().scaledToFit()
            .frame(maxWidth: picture.width).frame(maxWidth: .infinity)
            .accessibilityLabel(picture.description)
        if expandsImages {
            Button { Haptics.tap(); if inSettings { expanded = picture } else { expandImage(picture) } } label: { image.contentShape(Rectangle()) }
                .buttonStyle(.plain).accessibilityHint("Expands the image")
        } else {
            image
        }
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
            if place == .settings { close() } else { openPlace(place) }
        } else {
            // Settings opens on top, so keep the tutorial underneath to come back to.
            if place != .settings { close() }
            openPlace(place)
        }
    }
}

/// The tutorial inside Settings, as it can be on the Mac.
struct SettingsTutorial: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View { TutorialView(inSettings: true) { dismiss() } }
}

private extension Question.Picture {
    /// The width it was taken at, so it is never stretched past that.
    var width: CGFloat? {
        #if os(macOS)
        NSImage(named: name)?.size.width
        #else
        UIImage(named: name)?.size.width
        #endif
    }
}
