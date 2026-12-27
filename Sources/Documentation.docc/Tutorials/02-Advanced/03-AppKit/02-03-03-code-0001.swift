import AppKit
import Theming

@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    // MARK: - Properties
    private var window: NSWindow?
    private let themeManager: ThemeManager = ThemeManager(initialTheme: .default)

    // MARK: - NSApplicationDelegate
    func applicationDidFinishLaunching(_: Notification) {
        themeManager.observe(NSApplication.shared) { app, theme in
            app.theme = theme
        }

        let window = NSWindow(contentViewController: ViewController(themeManager: themeManager))
        window.title = "Theming"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }
}
