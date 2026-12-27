//
//  AppKitHostingTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import SwiftUI
import Testing
import Theming

extension AppKitTests {
    @MainActor
    struct Hosting {
        // MARK: - Mocks
        struct RepresentedView: NSViewRepresentable {
            let view: RecordingView

            func makeNSView(context _: Context) -> RecordingView { view }
            func updateNSView(_ nsView: RecordingView, context: Context) { nsView.theme = context.environment.theme }
        }

        struct HostedView: View {
            @Environment(\.colorScheme) private var colorScheme
            @Environment(\.theme) private var theme
            let recorder: Recorder<String>

            var body: some View {
                let _ = recorder.values.append("\(colorScheme) \(theme.spacing.small)")
                Color.clear
            }
        }

        // MARK: - Tests
        @Test("Views embedded in SwiftUI use the theme of the environment")
        func representedView() async {
            // Given
            let themeManager = ThemeManager(initialTheme: .red)
            let view = RecordingView()
            let window = makeWindow(
                NSHostingView(rootView: RepresentedView(view: view).withThemeManager(themeManager: themeManager))
            )
            defer { window.close() }
            #expect(await eventually { view.spacing == 4 && view.drawnColor?.redComponent == 1 })

            // When
            themeManager.selectedTheme = .blue

            // Then
            #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })
        }

        @Test("Hosted SwiftUI views follow the selected theme and never see another color scheme")
        func hostedSwiftUI() async {
            // Given
            let themeManager = ThemeManager(initialTheme: .red)
            let recorder = Recorder<String>()
            let view = NSHostingView(rootView: HostedView(recorder: recorder).withThemeManager(themeManager: themeManager))
            view.appearance = NSAppearance(named: .aqua)
            _ = view.effectiveTheme
            let window = makeWindow(view)
            defer { window.close() }
            themeManager.observe(window) { $0.theme = $1 }
            #expect(await eventually { recorder.values.last == "light 4.0" })

            // When
            themeManager.selectedTheme = .blue

            // Then
            #expect(await eventually { recorder.values.last == "light 10.0" })
            #expect(recorder.values.allSatisfy { $0.hasPrefix("light") })
        }
    }
}
#endif
