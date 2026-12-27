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
        let window = NSWindow(contentViewController: ViewController())
        window.title = "Theming"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }
}
