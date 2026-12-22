//
//  AppKitInheritanceTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import Testing
@testable import Theming

extension AppKitTests {
    @MainActor
    struct Inheritance {
        // MARK: - Mocks
        /// Properties of the library must not prevent views from having properties with the same name.
        final class ViewWithOwnTheme: NSView {
            let theme: String = "Own"
            let effectiveTheme: String = "Own"
        }

        // MARK: - Tests
        @Test("The theme is inherited from superview, window and app")
        func inheritance() {
            // Given
            let app = NSApplication.shared
            defer { app.theme = nil }
            let view = NSView()
            let window = makeWindow(view)
            defer { window.close() }
            #expect(view.effectiveTheme == nil)

            // Then
            app.theme = .red
            #expect(view.effectiveTheme == .red)
            #expect(window.effectiveTheme == .red)
            #expect(view.theme == nil)

            window.theme = .blue
            #expect(view.effectiveTheme == .blue)
            #expect(app.effectiveTheme == .red)

            view.superview?.theme = .red
            #expect(view.effectiveTheme == .red)
            #expect(window.effectiveTheme == .blue)

            view.superview?.theme = nil
            window.theme = nil
            app.theme = .blue
            #expect(view.effectiveTheme == .blue)

            // The environment of SwiftUI views without a theme
            window.theme = .missing
            #expect(window.theme == nil)
        }

        @Test("Views follow the theme of the place they are moved to")
        func movingViews() async {
            // Given
            let view = RecordingView()
            let window = makeWindow(view)
            let otherWindow = makeWindow(NSView())
            defer {
                window.close()
                otherWindow.close()
            }
            window.theme = .red
            otherWindow.theme = .blue
            #expect(await eventually { view.spacing == 4 })

            // When
            otherWindow.contentView?.addSubview(view)

            // Then
            #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })
        }

        @Test("Sheets and popovers inherit the theme of their window")
        func sheetsAndPopovers() async throws {
            // Given
            let window = makeWindow(NSView())
            defer { window.close() }
            window.theme = .red
            let contentView = try #require(window.contentView)

            // When
            let popoverView = RecordingView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
            let popover = NSPopover()
            popover.contentViewController = NSViewController()
            popover.contentViewController?.view = popoverView
            popover.animates = false
            popover.show(relativeTo: contentView.bounds, of: contentView, preferredEdge: .maxY)

            // Then
            #expect(await eventually { popoverView.spacing == 4 })
            popover.close()

            // When
            let sheetView = RecordingView()
            let sheet = makeWindow(sheetView)
            sheet.orderOut(nil)
            #expect(sheetView.effectiveTheme == nil)
            window.beginSheet(sheet) { _ in }

            // Then
            #expect(await eventually { sheetView.spacing == 4 })
            window.theme = .blue
            #expect(await eventually { sheetView.spacing == 10 })
            window.endSheet(sheet)
        }

        @Test("Views can have their own properties with the same name")
        func ownProperties() {
            let view = ViewWithOwnTheme()
            #expect(view.theme == "Own")
            #expect(view.effectiveTheme == "Own")
            (view as NSView).theme = .red
            #expect((view as NSView).effectiveTheme == .red)
        }

        @Test("Views are not retained")
        func memory() {
            // Given
            weak var weakView: NSView?
            let window = makeWindow(NSView())
            defer { window.close() }

            // When
            autoreleasepool {
                let view = NSView()
                weakView = view
                _ = NSColor.themeColor(for: \.primaryGroupedBackground, in: view)
                view.theme = .red
                window.contentView?.addSubview(view)
                view.removeFromSuperview()
            }

            // Then
            #expect(weakView == nil)
            window.theme = .blue
        }
    }
}
#endif
