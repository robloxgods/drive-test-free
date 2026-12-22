import SwiftUI

struct ExamView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(ExamOptions.lockedKey) private var lockedMode = ExamOptions.lockedDefault

    var body: some View {
        Group {
            if let exam = model.exam {
                if exam.isFinished { ExamResults(exam: exam) } else { ExamRunner(exam: exam) }
            } else { ExamStart() }
        }
        .background(Color.page).navigationTitle("Exam").inlineTitle()
        #if os(iOS)
        .toolbar(model.isTakingExam && lockedMode ? .hidden : .visible, for: .tabBar)
        #endif
    }
}

func clock(_ seconds: TimeInterval) -> String {
    let s = Int(seconds)
    return s >= 3600 ? String(format: "%d:%02d:%02d", s / 3600, s / 60 % 60, s % 60) : String(format: "%02d:%02d", s / 60, s % 60)
}

// MARK: - Start

private struct ExamStart: View {
    @Environment(AppModel.self) private var model
    @AppStorage("customRulesText") private var rules = "10"
    @AppStorage("customSignsText") private var signs = "10"
    @State private var error: String?
    @FocusState private var isTyping: Bool

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 36) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 2) {
                        Text("Official exam").font(.title.bold())
                        InfoButton(title: "Official exam",
                                   message: "This exam follows the official test format, but it is not officially from the Government of Ontario.")
                            .font(.title3)
                    }
                    Text("20 rules questions, then 20 sign questions, like the real G1 test. You need at least 16 correct in each section to pass.")
                        .fixedSize(horizontal: false, vertical: true)
                    Button("Start official exam") { Haptics.tap(); model.exam = .official(bank: model.bank) }
                        .buttonStyle(MainButtonStyle()).padding(.top, 6)
                }
                Divider()
                VStack(alignment: .leading, spacing: 16) {
                    Text("Custom exam").font(.title.bold())
                    Text("Choose how many questions to answer.")
                    CountField(title: "Rules", text: $rules, limit: model.bank.count(.rules)).focused($isTyping)
                    CountField(title: "Signs", text: $signs, limit: model.bank.count(.signs)).focused($isTyping)
                    Button("Start custom exam", action: startCustom)
                        .buttonStyle(MainButtonStyle(prominent: false))
                }
            }
            .readingWidth().padding(.vertical, 24)
        }
        .scrollDismissesKeyboard(.interactively)
        #if os(iOS)
        // The number pad has no key that closes it.
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { isTyping = false }
            }
        }
        #endif
        .alert("The exam can’t start yet", isPresented: Binding { error != nil } set: { if !$0 { error = nil } }) {
            Button("OK", role: .cancel) {}
        } message: { Text(error ?? "") }
    }

    private func startCustom() {
        Haptics.tap()
        let problems = [("Rules questions", rules, model.bank.count(.rules)), ("Sign questions", signs, model.bank.count(.signs))]
            .compactMap { title, text, limit in Exam.countProblem(text, limit: limit).map { "\(title): \($0)" } }
        guard problems.isEmpty else { error = problems.joined(separator: "\n"); return }
        let number = { (text: String) in Int(text.trimmingCharacters(in: .whitespaces)) ?? 0 }
        guard let exam = Exam(mode: .custom, counts: [.rules: number(rules), .signs: number(signs)], bank: model.bank) else {
            error = "Choose at least one question."
            return
        }
        model.exam = exam
    }
}

private struct CountField: View {
    let title: String
    @Binding var text: String
    let limit: Int

    private var number: Binding<Int> {
        Binding { min(max(Int(text.trimmingCharacters(in: .whitespaces)) ?? 0, 0), limit) } set: { Haptics.select(); text = String($0) }
    }

    var body: some View {
        let problem = Exam.countProblem(text, limit: limit)
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.headline)
                    Text("Up to \(limit)").font(.subheadline).foregroundStyle(.secondary)
                }
                Spacer()
                TextField(title, text: $text).labelsHidden()
                    .multilineTextAlignment(.center).font(.title3.monospacedDigit())
                    .textFieldStyle(.plain).frame(width: 72, height: 44)
                    .background(Color.page, in: RoundedRectangle(cornerRadius: 10))
                    .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(problem == nil ? Color.hairline : Color.wrong, lineWidth: problem == nil ? 1 : 2))
                    #if os(iOS)
                    .keyboardType(.numberPad)
                    #endif
                Stepper(title, value: number, in: 0...limit).labelsHidden()
            }
            if let problem {
                Label(problem, systemImage: "exclamationmark.circle.fill")
                    .font(.subheadline).foregroundStyle(Color.wrong).fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16).background(Color.panel, in: RoundedRectangle(cornerRadius: 14))
    }
}

// MARK: - Taking the exam

private struct ExamRunner: View {
    let exam: Exam
    @Environment(AppModel.self) private var model
    @AppStorage(ExamOptions.showTimeKey) private var showTime = ExamOptions.showTimeDefault
    @State private var askUnanswered = false
    @State private var askSubmitAnyway = false
    @State private var askSubmit = false
    @State private var askLeave = false

    private var section: Exam.Section { exam.section }
    private func edit(_ change: (inout Exam.Section) -> Void) {
        guard var exam = model.exam, !exam.isFinished else { return }
        change(&exam.section)
        model.exam = exam
    }

    var body: some View {
        let id = section.currentID
        let missing = section.unanswered.count
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(section.category.title).font(.headline)
                        Text("Section \(exam.sectionIndex + 1)/\(exam.sections.count) · \(section.questionIDs.count - missing)/\(section.questionIDs.count) answered")
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                    Spacer()
                    if showTime {
                        TimelineView(.periodic(from: exam.started, by: 1)) { context in
                            Label(clock(exam.elapsed(at: context.date)), systemImage: "stopwatch")
                                .font(.title3.monospacedDigit().weight(.semibold))
                        }
                    }
                    Button { Haptics.tap(); askLeave = true } label: {
                        Image(systemName: "power").font(.title3.weight(.bold)).foregroundStyle(Color.wrong)
                            .frame(width: 44, height: 44).background(Color.wrong.opacity(0.12), in: Circle()).contentShape(Circle())
                    }
                    .buttonStyle(.plain).padding(.leading, 6)
                    .accessibilityLabel("End exam without grading").help("End exam without grading")
                }
                .readingWidth()
                QuestionStrip(section: section) { index in edit { $0.index = index } }
            }
            .padding(.vertical, 12)
            Divider()
            if let question = model.bank[id] {
                ScrollView {
                    QuestionCard(question: question, answer: section.answers[id], style: .exam, source: .exam,
                                 heading: "Question \(section.index + 1) of \(section.questionIDs.count)",
                                 saved: Binding { section.saved.contains(id) } set: { on in
                                     edit { if on { $0.saved.insert(id) } else { $0.saved.remove(id) } }
                                 }, shuffle: exam.shuffle) { option in
                        edit { $0.answers[id] = option }
                    }
                    .readingWidth().padding(.vertical, 14)
                }
                .id(id)
            }
        }
        .bottomBar {
            HStack(spacing: 10) {
                Button { Haptics.tap(); edit { $0.index -= 1 } } label: { Image(systemName: "chevron.left") }
                    .disabled(section.index == 0).frame(width: 64)
                    .buttonStyle(MainButtonStyle(prominent: false)).keyboardShortcut(.leftArrow, modifiers: [])
                    .accessibilityLabel("Previous question").help("Previous question")
                Button(exam.isLastSection ? "Submit exam" : "Submit section") { Haptics.tap(); if missing > 0 { askUnanswered = true } else { askSubmit = true } }
                    .buttonStyle(MainButtonStyle(prominent: missing == 0))
                Button { Haptics.tap(); edit { $0.index += 1 } } label: { Image(systemName: "chevron.right") }
                    .disabled(section.index == section.questionIDs.count - 1).frame(width: 64)
                    .buttonStyle(MainButtonStyle(prominent: missing > 0)).keyboardShortcut(.rightArrow, modifiers: [])
                    .accessibilityLabel("Next question").help("Next question")
            }
        }
        .alert(missing == 1 ? "1 question is not answered" : "\(missing) questions are not answered", isPresented: $askUnanswered) {
            Button("Go to question", role: .cancel) {
                if let first = section.unanswered.first, let index = section.questionIDs.firstIndex(of: first) { edit { $0.index = index } }
            }
            Button("Submit anyway") { DispatchQueue.main.async { askSubmitAnyway = true } }
        } message: { Text("Answer every question in this section before you submit it.") }
        .alert("Unanswered questions count as incorrect", isPresented: $askSubmitAnyway) {
            Button("Keep working", role: .cancel) {}
            Button("Submit", role: .destructive) { Haptics.tap(); model.submitExamSection() }
        } message: { Text("Each unanswered question will be graded as incorrect. You can’t come back to this section.") }
        .alert(exam.isLastSection ? "Submit your exam?" : "Submit this section?", isPresented: $askSubmit) {
            Button("Keep checking", role: .cancel) {}
            Button("Submit") { Haptics.tap(); model.submitExamSection() }
        } message: { Text(exam.isLastSection ? "You’ll see your results next." : "You can’t come back to this section after you submit it.") }
        .alert("Are you sure you want to end this exam?", isPresented: $askLeave) {
            Button("Keep going", role: .cancel) {}
            Button("End exam", role: .destructive) { Haptics.tap(); model.exam = nil }
        } message: { Text("The exam will end immediately. It won’t be graded and you won’t see any results.") }
    }
}

/// Numbered buttons for jumping between questions. The theme's colour is answered, yellow is saved.
private struct QuestionStrip: View {
    let section: Exam.Section
    let go: (Int) -> Void
    @Environment(\.theme) private var theme

    var body: some View {
        ScrollViewReader { reader in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(Array(section.questionIDs.enumerated()), id: \.element) { index, id in
                        let isSaved = section.saved.contains(id), isAnswered = section.answers[id] != nil, isCurrent = index == section.index
                        Button { Haptics.tap(); go(index) } label: {
                            Text("\(index + 1)").font(.subheadline.monospacedDigit().weight(.semibold))
                                .foregroundStyle(isSaved ? Color.black : isAnswered ? theme.onAccent : Color.primary)
                                .frame(minWidth: 40, minHeight: 40)
                                .background(isSaved ? Color.saved : isAnswered ? theme.accent : Color.panel, in: RoundedRectangle(cornerRadius: 10))
                                .overlay(alignment: .bottom) {
                                    if isSaved && isAnswered { Capsule().fill(.black).frame(width: 16, height: 3).padding(.bottom, 4) }
                                }
                                .overlay(alignment: .topTrailing) {
                                    if isSaved && theme.resemblesSaved {
                                        Image(systemName: "star.fill").font(.system(size: 9)).foregroundStyle(.black).padding(3)
                                    }
                                }
                                .padding(3)
                                .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(isCurrent ? Color.primary : .clear, lineWidth: 2))
                        }
                        .buttonStyle(.plain).id(index)
                        .accessibilityLabel("Question \(index + 1)")
                        .accessibilityValue([isCurrent ? "current" : nil, isAnswered ? "answered" : "not answered", isSaved ? "saved" : nil].compactMap { $0 }.joined(separator: ", "))
                    }
                }.padding(.horizontal, 20)
            }
            .onChange(of: section.index) { _, index in withAnimation { reader.scrollTo(index, anchor: .center) } }
            .onAppear { reader.scrollTo(section.index, anchor: .center) }
        }
        .frame(maxWidth: 720).frame(maxWidth: .infinity)
    }
}

// MARK: - Results

private struct ExamResults: View {
    let exam: Exam
    @Environment(AppModel.self) private var model
    @AppStorage(ExamOptions.customOutcomeKey) private var customOutcome = ExamOptions.customOutcomeDefault
    @State private var opened: Question?

    private var isGraded: Bool { exam.mode == .official || customOutcome }

    var body: some View {
        let bank = model.bank, total = exam.total(bank: bank)
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                VStack(alignment: .leading, spacing: 8) {
                    if let passed = exam.passed(bank: bank, gradingCustom: customOutcome) {
                        HStack(spacing: 2) {
                            Label(passed ? "Passed" : "Not passed", systemImage: passed ? "checkmark.seal.fill" : "xmark.seal.fill")
                                .font(.title.bold()).foregroundStyle(passed ? Color.right : Color.wrong)
                            if exam.mode == .custom {
                                InfoButton(title: "Custom exam outcome",
                                           message: "This result is graded only on percentage and is not like the real exam. You need at least 80% in each category to pass.")
                                    .font(.title3)
                            }
                        }
                    }
                    HStack(alignment: .firstTextBaseline, spacing: 14) {
                        Text("\(total.percent)%").font(.system(size: 72, weight: .bold)).minimumScaleFactor(0.6).lineLimit(1)
                        Text("\(total.right) of \(total.total) correct").font(.title3)
                    }
                    Label("Time \(clock(exam.elapsed()))", systemImage: "stopwatch").foregroundStyle(.secondary)
                    if !isGraded {
                        Text("Turn on Custom Exam Outcome in Settings to see if you passed.").font(.footnote).foregroundStyle(.secondary)
                    }
                }
                VStack(spacing: 18) {
                    ForEach(exam.sections, id: \.category) { section in
                        ScoreBar(title: section.category.title, score: exam.score(section, bank: bank), isGraded: isGraded)
                    }
                }
                .padding(18).background(Color.panel, in: RoundedRectangle(cornerRadius: 16))
                Button("Start a new exam") { Haptics.tap(); model.exam = nil }.buttonStyle(MainButtonStyle())
                ForEach(exam.sections, id: \.category) { section in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(section.category.title).font(.title2.bold()).padding(.bottom, 4)
                        LazyVStack(spacing: 0) {
                            ForEach(section.questionIDs, id: \.self) { id in
                                if let question = bank[id] { row(question, section.answers[id]) }
                            }
                        }
                    }
                }
            }
            .readingWidth().padding(.vertical, 24)
        }
        .navigationDestination(item: $opened) { question in
            ScrollView {
                QuestionCard(question: question, answer: exam.sections.compactMap { $0.answers[question.id] }.first, style: .results, source: .exam, shuffle: exam.shuffle)
                    .readingWidth().padding(.vertical, 16)
            }.background(Color.page).navigationTitle("Question \(question.id)").inlineTitle()
        }
    }

    private func row(_ question: Question, _ answer: Int?) -> some View {
        let isRight = answer == question.correctOptionId
        return VStack(spacing: 0) {
            HStack(spacing: 4) {
                Button { Haptics.tap(); opened = question } label: {
                    QuestionRow(question: question, detail: isRight ? "Correct" : answer == nil ? "Not answered" : "Incorrect",
                                mark: (isRight ? "checkmark.circle.fill" : "xmark.circle.fill", isRight ? .right : .wrong)) {}
                }.buttonStyle(.plain)
                BookmarkButton(question: question, source: .exam)
            }.padding(.vertical, 6)
            Divider()
        }
    }
}

private struct ScoreBar: View {
    let title: String
    let score: Exam.Score
    /// Whether to show if the section passed.
    let isGraded: Bool
    @Environment(\.theme) private var theme

    var body: some View {
        let ok = !isGraded || score.passes
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(title).font(.headline)
                Spacer()
                Text("\(score.right)/\(score.total)").monospacedDigit()
                Text("\(score.percent)%").font(.headline.monospacedDigit()).frame(minWidth: 56, alignment: .trailing)
            }
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.hairline)
                    Capsule().fill(!isGraded ? theme.accent : ok ? Color.right : Color.wrong)
                        .frame(width: proxy.size.width * CGFloat(score.right) / CGFloat(max(score.total, 1)))
                }
            }.frame(height: 10)
            if isGraded { Text(ok ? "Section passed" : "Needs at least \(Exam.passMark(score.total)) correct").font(.subheadline).foregroundStyle(.secondary) }
        }
        .accessibilityElement(children: .combine)
    }
}
