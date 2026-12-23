//
//  AppKitTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import Testing
import Theming

/// All AppKit tests. They run one after another, because they show windows and change the theme of the app.
@Suite(.serialized)
enum AppKitTests {
    /// Records the values of the theme while it is updated.
    final class RecordingView: NSView {
        var spacing: CGFloat?
        var drawnColor: NSColor?

        override func layout() {
            super.layout()
            spacing = effectiveTheme?.spacing.small
        }

        override func draw(_: NSRect) {
            drawnColor = NSColor.themeColor(for: \.primaryGroupedBackground, in: self).usingColorSpace(.sRGB)
        }
    }

    /// Shows a view in a window outside of the visible screen area.
    @MainActor
    static func makeWindow(_ view: NSView) -> NSWindow {
        NSApplication.shared.setActivationPolicy(.prohibited)
        let root = NSView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        root.wantsLayer = true
        view.frame = root.bounds
        root.addSubview(view)

        let window = NSWindow(
            contentRect: CGRect(x: -20000, y: -20000, width: 50, height: 50),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isReleasedWhenClosed = false
        window.contentView = root
        window.orderFrontRegardless()
        return window
    }
}
#endif
