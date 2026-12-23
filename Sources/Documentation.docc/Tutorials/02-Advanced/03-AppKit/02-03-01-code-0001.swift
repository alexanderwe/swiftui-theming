import AppKit

@main
final class AppDelegate: NSObject, NSApplicationDelegate {
    // MARK: - Properties
    private var window: NSWindow?

    // MARK: - NSApplicationDelegate
    func applicationDidFinishLaunching(_: Notification) {
        let window = NSWindow(contentViewController: ViewController())
        window.title = "Theming"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }
}
