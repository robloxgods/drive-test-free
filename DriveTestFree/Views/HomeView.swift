import SwiftUI

/// The first page on iPhone and iPad: the app's name and a button for each place.
struct HomeView: View {
    enum Place { case study, questions, exam, review, log, bookmarks, settings }

    let open: (Place) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Ontario G1 Driving Exam")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)
                    .padding(.bottom, 8)

                button("Study", "book", .study)
                button("Questions", "list.bullet.rectangle", .questions)
                button("Exam", "checklist", .exam)
                button("Review", "rectangle.stack", .review)
                button("Log", "clock", .log)
                button("Bookmarks", "bookmark", .bookmarks)
                button("Settings", "gearshape", .settings)
                NavigationLink { TutorialView() } label: { HomeButtonLabel(title: "Tutorial", symbol: "graduationcap") }
                    .buttonStyle(HomeButtonStyle())
            }
            .readingWidth().padding(.vertical, 20)
        }
        .background(Color.page).navigationTitle("Home").inlineTitle()
    }

    private func button(_ title: String, _ symbol: String, _ place: Place) -> some View {
        Button { open(place) } label: { HomeButtonLabel(title: title, symbol: symbol) }
            .buttonStyle(HomeButtonStyle())
    }
}

private struct HomeButtonLabel: View {
    let title: String
    let symbol: String
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol).font(.title3).foregroundStyle(Color.accentColor).frame(width: 28)
                .accessibilityHidden(true)
            Text(title).font(.headline).foregroundStyle(.primary)
            Spacer(minLength: 0)
        }
    }
}

/// A rectangular button with smooth corners.
private struct HomeButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Color.panel, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(Color.hairline, lineWidth: 1))
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

/// A place for the tutorial, still to be built.
struct TutorialView: View {
    var body: some View {
        Color.page.ignoresSafeArea().navigationTitle("Tutorial").inlineTitle()
    }
}
