import SwiftUI

/// The switches under Exam options in Settings. None of them can be changed while an exam is running.
enum ExamOptions {
    /// Hides the menu and locks most settings during an exam.
    static let lockedKey = "examLockedMode"
    /// Shows pass or fail for custom exams too.
    static let customOutcomeKey = "examCustomOutcome"
    /// Shows the stopwatch during an exam.
    static let showTimeKey = "examShowTime"

    static let lockedDefault = true
    static let customOutcomeDefault = false
    static let showTimeDefault = true
}

/// A small information icon that explains something in a popup.
struct InfoButton: View {
    let title: String
    let message: String
    @State private var isShown = false
    @Environment(\.theme) private var theme

    var body: some View {
        Button { Haptics.tap(); isShown = true } label: {
            Image(systemName: "info.circle").foregroundStyle(theme.accent)
                .frame(width: 44, height: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain).padding(.vertical, -10)
        .accessibilityLabel("About \(title)").help("About \(title)")
        .background {
            // In the background so its text colour changes nothing else.
            Color.clear
                .alert(title, isPresented: $isShown) { Button("OK", role: .cancel) {} } message: { Text(message) }
                .tint(.primary)
        }
    }
}
