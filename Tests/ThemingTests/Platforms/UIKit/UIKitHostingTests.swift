//
//  UIKitHostingTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import SwiftUI
import Testing
import UIKit
@testable import Theming

extension UIKitTests {
    @MainActor
    struct Hosting {
        // MARK: - Mocks
        struct RecordingView: View {
            @Environment(\.theme) private var theme
            let recorder: Recorder<CGFloat>

            var body: some View {
                let _ = recorder.values.append(theme.spacing.small)
                Color.clear
            }
        }

        struct CountingView: View {
            @Environment(\.theme) private var theme
            let counter: Counter
            let recorder: Recorder<String>

            var body: some View {
                let _ = recorder.values.append(theme.isMissing ? "missing" : theme.name)
                Text("\(counter.value)")
            }
        }

        struct EmbeddedView: UIViewRepresentable {
            let view: UIView

            func makeUIView(context _: Context) -> UIView { view }
            func updateUIView(_ uiView: UIView, context: Context) {
                uiView.traitOverrides.theme = context.environment.theme
            }
        }

        // MARK: - Tests
        @Test("Theme manager themes a window, including embedded SwiftUI views")
        func themeFromUIKitToSwiftUI() async {
            // Given
            let themeManager = ThemeManager(initialTheme: .red)
            let recorder = Recorder<CGFloat>()

            // When
            let window = makeWindow(UIHostingController(rootView: RecordingView(recorder: recorder))) { window in
                themeManager.observe(window) { window, theme in window.traitOverrides.theme = theme }
            }

            // Then
            #expect(await eventually { recorder.values.last == 4 })
            themeManager.selectedTheme = .blue
            #expect(await eventually { recorder.values.last == 10 })
            withExtendedLifetime(window) {}
        }

        @Test("SwiftUI views never lose the theme when they leave the window and come back")
        func leavingTheWindow() async {
            // Given
            let (counter, recorder) = (Counter(), Recorder<String>())
            let hostingController = UIHostingController(rootView: CountingView(counter: counter, recorder: recorder))
            let navigationController = UINavigationController(rootViewController: UIViewController())
            let window = makeWindow(navigationController) { $0.traitOverrides.theme = .red }
            navigationController.pushViewController(hostingController, animated: false)
            #expect(await eventually { recorder.values.last == "Red" })

            // When
            navigationController.popViewController(animated: false)
            #expect(await eventually { hostingController.view.window == nil })
            let updates = recorder.values.count
            counter.value += 1
            hostingController.view.setNeedsLayout()
            hostingController.view.layoutIfNeeded()
            try? await Task.sleep(for: .milliseconds(200))
            window.traitOverrides.theme = .blue
            navigationController.pushViewController(hostingController, animated: false)

            // Then
            #expect(await eventually { recorder.values.last == "Blue" })
            #expect(recorder.values.count > updates)
            #expect(!recorder.values.contains("missing"), "\(recorder.values)")
            withExtendedLifetime(window) {}
        }

        @Test("Theme set on a scene is not replaced by the traits of the window")
        func themeFromScene() {
            // Given
            var environment = EnvironmentValues()
            environment.theme = .red

            // When
            environment[UIKitTheme.self] = nil

            // Then
            #expect(environment.theme == .red)
        }

        @Test("Theme set in SwiftUI is available in embedded UIKit views")
        func themeFromSwiftUIToUIKit() async {
            // Given
            let themeManager = ThemeManager(initialTheme: .red)
            let view = UIView()
            view.backgroundColor = .themeColor(for: \.primaryGroupedBackground)

            // When
            let window = makeWindow(
                UIHostingController(rootView: EmbeddedView(view: view).withThemeManager(themeManager: themeManager))
            )

            // Then
            #expect(await eventually { view.layer.backgroundColor == UIColor(.mockRed).cgColor })
            themeManager.selectedTheme = .blue
            #expect(await eventually { view.layer.backgroundColor == UIColor(.mockBlue).cgColor })
            withExtendedLifetime(window) {}
        }

        @Test("Views embedded without a theme have none")
        func embeddedWithoutTheme() async {
            // Given
            let view = UIView()

            // When
            let window = makeWindow(UIHostingController(rootView: EmbeddedView(view: view)))

            // Then
            #expect(await eventually { view.window != nil })
            #expect(view.traitCollection.theme == nil)
            withExtendedLifetime(window) {}
        }
    }
}
#endif
