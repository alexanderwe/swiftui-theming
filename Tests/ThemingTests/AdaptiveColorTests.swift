//
//  AdaptiveColorTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if os(iOS) || os(macOS)
import SwiftUI
import Testing
@testable import Theming

/// Compares the colors that are visible on screen.
@MainActor
@Suite(.serialized)
struct AdaptiveColorTests {
    // MARK: - Mocks
    final class Recorder {
        var updates: Int = 0
        var childUpdates: Int = 0
        var isThemeEqual: Bool = false
    }

    @Observable
    final class Counter {
        var value: Int = 0
    }

    struct ChildView: View {
        let color: ThemeColor
        let recorder: Recorder

        var body: some View {
            let _ = recorder.childUpdates += 1
            Rectangle().fill(color)
        }
    }

    /// Shows the same color in different ways, each 20 points wide. The last one always uses dark mode.
    struct StripesView: View {
        @Environment(\.theme) private var theme
        let recorder: Recorder
        let counter: Counter

        var body: some View {
            let _ = recorder.updates += 1
            let _ = recorder.isThemeEqual = theme == .adaptive
            let _ = counter.value
            let color = theme.colors.primaryGroupedBackground

            HStack(spacing: 0) {
                Rectangle().fill(.themeColor(for: \.primaryGroupedBackground))
                Rectangle().fill(color)
                Rectangle().fill(LinearGradient(colors: [Color(color), Color(color)], startPoint: .top, endPoint: .bottom))
                ChildView(color: color, recorder: recorder)
                Rectangle().fill(color).environment(\.colorScheme, .dark)
            }
            .frame(width: 100, height: 100)
            .ignoresSafeArea()
        }
    }

    private let recorder: Recorder = Recorder()
    private let counter: Counter = Counter()

    private var rootView: some View {
        StripesView(recorder: recorder, counter: counter).environment(\.theme, .adaptive)
    }

    private func stripes(of layer: CALayer?) -> [String?] {
        (0 ..< 5).map { pixel(of: layer, x: CGFloat($0 * 20 + 10), y: 50) }
    }

    private func expectNoNeedlessChildUpdates() async {
        #expect(recorder.isThemeEqual)

        let (updates, childUpdates) = (recorder.updates, recorder.childUpdates)
        counter.value += 1
        #expect(await eventually { recorder.updates > updates })
        #expect(recorder.childUpdates == childUpdates)
    }

    // MARK: - Tests
    #if os(iOS)
    @Test("Colors of the theme adapt to dark mode, contrast and interface level")
    func adaptiveColors() async {
        // Given
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        window.rootViewController = UIHostingController(rootView: rootView)
        window.isHidden = false
        defer { window.isHidden = true }

        for (style, contrast, level, expected, expectedDark) in [
            (UIUserInterfaceStyle.light, UIAccessibilityContrast.normal, UIUserInterfaceLevel.base, "100", "101"),
            (.light, .normal, .elevated, "001", "111"),
            (.light, .high, .base, "010", "011"),
            (.light, .high, .elevated, "110", "000"),
            (.dark, .normal, .base, "101", "101"),
            (.dark, .normal, .elevated, "111", "111"),
            (.dark, .high, .base, "011", "011"),
            (.dark, .high, .elevated, "000", "000"),
        ] {
            // When
            window.traitOverrides.userInterfaceStyle = style
            window.traitOverrides.accessibilityContrast = contrast
            window.traitOverrides.userInterfaceLevel = level

            // Then
            let colors = [expected, expected, expected, expected, expectedDark]
            #expect(await eventually { stripes(of: window.layer) == colors }, "\(style) \(contrast) \(level)")
        }
        await expectNoNeedlessChildUpdates()
    }
    #else
    @Test("Colors of the theme adapt to dark mode")
    func adaptiveColors() async {
        // Given
        NSApplication.shared.setActivationPolicy(.prohibited)
        let window = NSWindow(
            contentRect: CGRect(x: -20000, y: -20000, width: 100, height: 100),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isReleasedWhenClosed = false
        window.contentView = NSHostingView(rootView: rootView)
        window.orderFrontRegardless()
        defer { window.close() }

        for (name, expected) in [(NSAppearance.Name.aqua, "100"), (.darkAqua, "101")] {
            // When
            window.appearance = NSAppearance(named: name)

            // Then
            let colors = [expected, expected, expected, expected, "101"]
            #expect(await eventually { stripes(of: window.contentView?.layer) == colors }, "\(name)")
        }
        await expectNoNeedlessChildUpdates()
    }

    @Test("Colors of the theme can be used in AppKit", arguments: [(NSAppearance.Name.aqua, 0.0), (.darkAqua, 1.0)])
    func platformColor(name: NSAppearance.Name, expectedBlue: CGFloat) throws {
        // Given
        let color = NSColor(Color(Theme.adaptive.colors.primaryGroupedBackground))

        // When
        var resolvedColor: NSColor?
        try #require(NSAppearance(named: name)).performAsCurrentDrawingAppearance {
            resolvedColor = color.usingColorSpace(.sRGB)
        }

        // Then
        #expect(resolvedColor?.blueComponent == expectedBlue)
    }
    #endif
}

// MARK: - Mocked Theme
extension Theme {
    /// Uses a different color for every combination of traits.
    fileprivate static let adaptive: Theme = Theme(name: "Adaptive") {
        #if os(iOS)
        ThemeColors([
            \.primaryGroupedBackground: ThemeColor(
                lightColor: Color(red: 1, green: 0, blue: 0),
                lightHighContrast: Color(red: 0, green: 1, blue: 0),
                lightElevated: Color(red: 0, green: 0, blue: 1),
                lightElevatedHighContrast: Color(red: 1, green: 1, blue: 0),
                darkColor: Color(red: 1, green: 0, blue: 1),
                darkHighContrast: Color(red: 0, green: 1, blue: 1),
                darkElevated: Color(red: 1, green: 1, blue: 1),
                darkElevatedHighContrast: Color(red: 0, green: 0, blue: 0)
            ),
        ])
        #else
        ThemeColors([
            \.primaryGroupedBackground: ThemeColor(
                lightColor: Color(red: 1, green: 0, blue: 0),
                darkColor: Color(red: 1, green: 0, blue: 1)
            ),
        ])
        #endif
    }
}
#endif
