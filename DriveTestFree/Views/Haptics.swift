import SwiftUI

/// Vibrations for taps and answers, when they are turned on in Settings.
/// iPads and Macs have nothing to vibrate with, so only iPhones have the setting.
@MainActor enum Haptics {
    static let key = "haptics"
    static let isOnDefault = false

    static var isAvailable: Bool {
        #if os(iOS)
        UIDevice.current.userInterfaceIdiom == .phone
        #else
        false
        #endif
    }

    #if os(iOS)
    private static var isOn: Bool { isAvailable && UserDefaults.standard.bool(forKey: key) }
    private static let light = UIImpactFeedbackGenerator(style: .light)
    private static let selection = UISelectionFeedbackGenerator()
    private static let notice = UINotificationFeedbackGenerator()
    #endif

    /// A light tap, for buttons.
    static func tap() {
        #if os(iOS)
        if isOn { light.impactOccurred() }
        #endif
    }

    /// A small click, for switches, pickers and the menu.
    static func select() {
        #if os(iOS)
        if isOn { selection.selectionChanged() }
        #endif
    }

    /// The system's success or error vibration.
    static func result(_ good: Bool) {
        #if os(iOS)
        if isOn { notice.notificationOccurred(good ? .success : .error) }
        #endif
    }
}

/// The system's switch, without the vibration iOS adds when it is touched. That one can't be turned off,
/// so on iPhone the touches are handled here instead, and the switch only shows the value.
struct QuietSwitchStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        if Haptics.isAvailable {
            HStack {
                configuration.label
                Spacer()
                Toggle("", isOn: configuration.$isOn).labelsHidden().toggleStyle(.switch)
                    .allowsHitTesting(false)
                    .overlay { SwitchTouches(isOn: configuration.$isOn) }
            }
            .accessibilityRepresentation { Toggle(isOn: configuration.$isOn) { configuration.label }.toggleStyle(.switch) }
        } else {
            Toggle(configuration).toggleStyle(.switch)
        }
    }
}

/// Tap to change the switch, or slide it to either side.
private struct SwitchTouches: View {
    @Binding var isOn: Bool
    @Environment(\.layoutDirection) private var direction

    private func set(_ on: Bool) { if on != isOn { withAnimation { isOn = on } } }

    var body: some View {
        Color.clear.contentShape(Rectangle())
            .onTapGesture { set(!isOn) }
            .gesture(DragGesture(minimumDistance: 8).onChanged { drag in
                let x = direction == .rightToLeft ? -drag.translation.width : drag.translation.width
                if abs(x) > 10 { set(x > 0) }
            })
    }
}
