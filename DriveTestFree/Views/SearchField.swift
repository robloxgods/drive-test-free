import SwiftUI

enum Search {
    /// True when nothing is typed, or when every word typed starts one of `words`. A word with an
    /// ending added also counts, so "testing" finds "test".
    static func matches(_ query: String, _ words: String) -> Bool {
        guard isActive(query) else { return true }
        let typed = split(query), known = split(words)
        return !typed.isEmpty && typed.allSatisfy { word in
            known.contains { $0.hasPrefix(word) || (word.hasPrefix($0) && endings.contains(String(word.dropFirst($0.count)))) }
        }
    }

    private static let endings: Set = ["s", "es", "ed", "er", "ing"]

    static func isActive(_ query: String) -> Bool { !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    private static func split(_ text: String) -> [String] {
        text.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: nil)
            .components(separatedBy: CharacterSet.alphanumerics.inverted).filter { !$0.isEmpty }
    }
}

/// The search bar on the Home and Settings pages.
struct SearchField: View {
    let prompt: String
    @Binding var text: String
    @FocusState private var focused: Bool

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass").foregroundStyle(.secondary).accessibilityHidden(true)
            TextField(prompt, text: $text)
                .textFieldStyle(.plain).focused($focused).submitLabel(.search).autocorrectionDisabled()
                #if os(iOS)
                .textInputAutocapitalization(.never)
                #endif
            if !text.isEmpty {
                Button { Haptics.tap(); text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary).frame(width: 44, height: 44).contentShape(Rectangle())
                }
                .buttonStyle(.plain).accessibilityLabel("Clear search")
            }
        }
        .padding(.leading, 14).padding(.trailing, text.isEmpty ? 14 : 2)
        .frame(minHeight: 46)
        .contentShape(Rectangle())
        .onTapGesture { focused = true }
    }
}

/// Plain text on the page's background, for a search that finds nothing.
struct NoResults: View {
    var body: some View {
        Text("No results").font(.title3).foregroundStyle(.secondary)
            .frame(maxWidth: .infinity).padding(.vertical, 60)
    }
}
