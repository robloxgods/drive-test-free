import SwiftUI

enum IssueReport {
    static let address = "unknownyayuseryay@gmail.com"

    static func url(about question: Question?) -> URL {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "?"
        #if os(macOS)
        let system = "Mac"
        #else
        let system = UIDevice.current.userInterfaceIdiom == .pad ? "iPad" : "iPhone"
        #endif
        var body = "What is wrong?\n\n\n\n---\n"
        if let question { body += "Question \(question.id): \(question.question)\n" }
        body += "App version \(version), \(system)"
        var parts = URLComponents()
        parts.scheme = "mailto"
        parts.path = address
        parts.queryItems = [URLQueryItem(name: "subject", value: "Issue Report"), URLQueryItem(name: "body", value: body)]
        // Mail apps read "+" literally or as a space, so encode it.
        parts.percentEncodedQuery = parts.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%2B")
        return parts.url!
    }
}

/// Opens the mail app with a report ready to finish. Shows the address if there is no mail app.
struct ReportButton<Label: View>: View {
    var question: Question?
    @ViewBuilder let label: Label
    @Environment(\.openURL) private var openURL
    @State private var failed = false

    var body: some View {
        Button { Haptics.tap(); openURL(IssueReport.url(about: question)) { if !$0 { failed = true } } } label: { label }
            .alert("No mail app found", isPresented: $failed) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Send your report to \(IssueReport.address)\(question.map { " and mention question \($0.id)" } ?? "").")
            }
    }
}
