import SwiftUI

@main
struct DriveTestFreeApp: App {
    @State private var model = AppModel()

    var body: some Scene {
        #if os(macOS)
        Window("Ontario G1 Drive Test Free", id: "main") {
            RootView().environment(model).frame(minWidth: 720, minHeight: 560)
        }
        .defaultSize(width: 1040, height: 780)
        .commands {
            CommandGroup(replacing: .appSettings) {
                Button("Settings…") { NotificationCenter.default.post(name: .openSettings, object: nil) }
                    .keyboardShortcut(",")
            }
        }
        #else
        WindowGroup { RootView().environment(model) }
        #endif
    }
}

extension Notification.Name {
    static let openSettings = Notification.Name("openSettings")
}
