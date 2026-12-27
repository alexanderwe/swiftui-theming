//
//  AppKitLayoutTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import Testing
import Theming

extension AppKitTests {
    @MainActor
    struct Layout {
        // MARK: - Mocks
        final class RecordingViewController: NSViewController {
            var spacing: CGFloat?

            override func loadView() { view = NSView() }

            override func viewDidLayout() {
                super.viewDidLayout()
                spacing = view.effectiveTheme?.spacing.small
            }
        }

        // MARK: - Tests
        @Test("Layout and drawing follow the theme")
        func automaticLayoutAndDrawing() async {
            // Given
            let view = RecordingView()
            let window = makeWindow(view)
            defer { window.close() }
            window.theme = .red
            #expect(await eventually { view.spacing == 4 && view.drawnColor?.redComponent == 1 })

            // When
            window.theme = .blue

            // Then
            #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })

            // When
            window.theme = window.theme?.adding { ThemeSpacing([\.small: 11]) }

            // Then
            #expect(await eventually { view.spacing == 11 })
        }

        @Test("View controllers follow the theme")
        func viewController() async {
            // Given
            let viewController = RecordingViewController()
            let window = makeWindow(viewController.view)
            defer { window.close() }
            window.theme = .red
            #expect(await eventually { viewController.spacing == 4 })

            // When
            window.theme = .blue

            // Then
            #expect(await eventually { viewController.spacing == 10 })
        }
    }
}
#endif
