import SwiftUI

/// Whether the terms have been agreed to. Erase all Settings leaves this alone, so the welcome message
/// never comes back once Agree & Continue has been pressed.
enum Agreement {
    static let key = "agreedToTerms"
}

extension View {
    /// Covers the app with the welcome message until the terms are agreed to, then offers the tutorial.
    func welcome(isPresented: Bool, offersTutorial: Binding<Bool>, onAgree: @escaping () -> Void, openTutorial: @escaping () -> Void) -> some View {
        let popup = WelcomePopup(offersTutorial: offersTutorial, onAgree: onAgree, openTutorial: openTutorial)
        #if os(macOS)
        // A sheet, so it also covers the toolbar and can't be clicked past.
        return sheet(isPresented: .constant(isPresented)) { popup.appTheme().interactiveDismissDisabled().background(AllowsQuitting()) }
        #else
        return disabled(isPresented).accessibilityHidden(isPresented)
            .overlay {
                if isPresented {
                    ZStack {
                        Color.black.opacity(0.5).ignoresSafeArea()
                        popup.background(Color.panel, in: RoundedRectangle(cornerRadius: 34, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: 34, style: .continuous).stroke(Color.hairline, lineWidth: 1))
                            .padding(20)
                    }
                    .accessibilityAddTraits(.isModal)
                }
            }
        #endif
    }
}

/// The welcome message and the tutorial offer. System alerts can't give
/// each button its own colour, so these are drawn here to look like one.
private struct WelcomePopup: View {
    @Binding var offersTutorial: Bool
    let onAgree: () -> Void
    let openTutorial: () -> Void
    @State private var page: Page?
    @AppStorage("appearance") private var appearance = Appearance.system

    private enum Page: String, Identifiable {
        case terms = "Terms of Service", privacy = "Privacy Policy"
        var id: String { rawValue }
        var file: String { self == .terms ? "terms" : "privacy" }
    }

    var body: some View {
        ViewThatFits(in: .vertical) {
            content
            ScrollView { content } // for the largest text sizes
        }
        .frame(width: 320)
        .sheet(item: $page) { page in
            NavigationStack {
                LegalView(title: page.rawValue, file: page.file)
                    .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { Haptics.tap(); self.page = nil } } }
            }
            .appTheme().preferredColorScheme(appearance.sheetScheme).appTextSize()
            #if os(macOS)
            .frame(width: 480, height: 540).background(AllowsQuitting())
            #endif
        }
        #if os(macOS)
        .preferredColorScheme(appearance.sheetScheme)
        #endif
    }

    @ViewBuilder private var content: some View {
        if offersTutorial {
            message("Tutorial", "Would you like to check out the tutorial page?") {
                button("OK") { offersTutorial = false; openTutorial() }.keyboardShortcut(.defaultAction)
                button("Skip") { offersTutorial = false }.keyboardShortcut(.cancelAction)
            }
        } else {
            message("Welcome", "Thank you for downloading our app! By using the app you agree with the Terms of Service and Privacy Policy.") {
                button("Terms of Service") { page = .terms }
                button("Privacy Policy") { page = .privacy }
                button("Agree & Continue", .right, action: onAgree)
            }
        }
    }

    private func message<Buttons: View>(_ title: String, _ text: String? = nil, @ViewBuilder buttons: () -> Buttons) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline).accessibilityAddTraits(.isHeader)
            if let text { Text(text).foregroundStyle(.secondary) }
            VStack(spacing: 8) { buttons() }.padding(.top, 12)
        }
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16).padding(.top, 22).padding(.bottom, 16)
    }

    /// White text in Dark appearance and black in Light, unless a colour is given.
    private func button(_ title: String, _ color: Color = .primary, action: @escaping () -> Void) -> some View {
        Button { Haptics.tap(); action() } label: { Text(title).foregroundStyle(color) }.buttonStyle(PopupButtonStyle())
    }
}

private struct PopupButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.medium))
            .frame(maxWidth: .infinity, minHeight: height)
            .background(Color.primary.opacity(configuration.isPressed ? 0.2 : 0.1), in: Capsule())
            .contentShape(Capsule())
    }

    private var height: CGFloat {
        #if os(macOS)
        34
        #else
        46
        #endif
    }
}

#if os(macOS)
/// A sheet normally stops the app from quitting. This lets people who don't agree to the terms quit as usual.
private struct AllowsQuitting: NSViewRepresentable {
    final class Finder: NSView {
        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            window?.preventsApplicationTerminationWhenModal = false
        }
    }

    func makeNSView(context: Context) -> Finder { Finder() }
    func updateNSView(_ view: Finder, context: Context) {}
}
#endif
