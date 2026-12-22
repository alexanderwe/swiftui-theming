//
//  UIKitThemingTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import SwiftUI
import Testing
import UIKit
@testable import Theming

@MainActor
@Suite(.serialized)
struct UIKitThemingTests {
    // MARK: - Mocks
    /// Records what a SwiftUI view reads from its environment.
    final class Recorder {
        var spacing: CGFloat?
    }

    struct RecordingView: View {
        @Environment(\.theme) private var theme
        let recorder: Recorder

        var body: some View {
            let _ = recorder.spacing = theme.spacing.small
            Color.clear
        }
    }

    @Observable
    final class Counter {
        var value: Int = 0
    }

    final class ThemeNameRecorder {
        var themes: [String] = []
    }

    struct CountingView: View {
        @Environment(\.theme) private var theme
        let counter: Counter
        let recorder: ThemeNameRecorder

        var body: some View {
            let _ = recorder.themes.append(theme.isMissing ? "missing" : theme.name)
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

    final class LayoutView: UIView {
        var spacing: CGFloat?
        var font: UIFont?

        override func layoutSubviews() {
            super.layoutSubviews()
            font = .themeFont(for: \.body, compatibleWith: traitCollection)
            spacing = traitCollection.theme?.spacing.small
        }
    }

    private func makeWindow(
        _ rootViewController: UIViewController,
        configure: (UIWindow) -> Void = { _ in }
    ) -> UIWindow {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        configure(window)
        window.rootViewController = rootViewController
        window.isHidden = false
        window.layoutIfNeeded()
        return window
    }

    // MARK: - Tests
    @Test("Theme manager themes a window, including embedded SwiftUI views")
    func themeFromUIKitToSwiftUI() async {
        // Given
        let themeManager = ThemeManager(initialTheme: .red)
        let recorder = Recorder()

        // When
        let window = makeWindow(UIHostingController(rootView: RecordingView(recorder: recorder))) { window in
            themeManager.observe(window) { window, theme in window.traitOverrides.theme = theme }
        }

        // Then
        #expect(await eventually { recorder.spacing == 4 })
        themeManager.selectedTheme = .blue
        #expect(await eventually { recorder.spacing == 10 })
        withExtendedLifetime(window) {}
    }

    @Test("SwiftUI views never lose the theme when they leave the window and come back")
    func leavingTheWindow() async {
        // Given
        let (counter, recorder) = (Counter(), ThemeNameRecorder())
        let hostingController = UIHostingController(rootView: CountingView(counter: counter, recorder: recorder))
        let navigationController = UINavigationController(rootViewController: UIViewController())
        let window = makeWindow(navigationController) { $0.traitOverrides.theme = .red }
        navigationController.pushViewController(hostingController, animated: false)
        #expect(await eventually { recorder.themes.last == "Red" })

        // When
        navigationController.popViewController(animated: false)
        #expect(await eventually { hostingController.view.window == nil })
        let updates = recorder.themes.count
        counter.value += 1
        hostingController.view.setNeedsLayout()
        hostingController.view.layoutIfNeeded()
        try? await Task.sleep(for: .milliseconds(200))
        window.traitOverrides.theme = .blue
        navigationController.pushViewController(hostingController, animated: false)

        // Then
        #expect(await eventually { recorder.themes.last == "Blue" })
        #expect(recorder.themes.count > updates)
        #expect(!recorder.themes.contains("missing"), "\(recorder.themes)")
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

    @Test("Colors, fonts and layout update without further code")
    func automaticUpdates() async {
        // Given
        let viewController = UIViewController()
        let view = LayoutView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        view.backgroundColor = .themeColor(for: \.primaryGroupedBackground)
        viewController.view.addSubview(view)
        #expect(view.traitCollection.theme == nil)
        let window = makeWindow(viewController)

        for (theme, color, spacing) in [(Theme.red, Color.mockRed, 4.0), (.blue, .mockBlue, 10)] {
            // When
            window.traitOverrides.theme = theme

            // Then
            #expect(await eventually { view.layer.backgroundColor == UIColor(color).cgColor })
            #expect(await eventually { view.spacing == spacing })
            #expect(view.font == .themeFont(for: \.body, compatibleWith: view.traitCollection))
            #expect(view.font?.familyName == "Courier")
        }

        // When
        window.traitOverrides.theme = .blue.adding { ThemeSpacing([\.small: 11]) }

        // Then
        #expect(await eventually { view.spacing == 11 })
    }

    @Test("Changed values are applied even if the name of the theme stays the same")
    func sameName() async {
        // Given
        let view = LayoutView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        let viewController = UIViewController()
        viewController.view.addSubview(view)
        let window = makeWindow(viewController)
        window.traitOverrides.theme = .mock(name: "Same", color: .mockRed, spacing: 1)
        #expect(await eventually { view.spacing == 1 })

        // When
        window.traitOverrides.theme = .mock(name: "Same", color: .mockRed, spacing: 2)

        // Then
        #expect(await eventually { view.spacing == 2 })
    }

    #if os(iOS)
    @Test("SwiftUI colors are updated if only the interface level changes")
    func interfaceLevel() async {
        // Given
        let themeColor = ThemeColor(
            lightColor: .mockRed,
            lightElevated: .mockBlue,
            darkColor: .mockRed,
            darkElevated: .mockBlue
        )
        let window = makeWindow(
            UIHostingController(
                rootView: Rectangle()
                    .fill(.themeColor(for: \.primaryGroupedBackground))
                    .ignoresSafeArea()
                    .environment(\.theme, Theme(name: "Elevated") { ThemeColors([\.primaryGroupedBackground: themeColor]) })
            )
        )
        #expect(await eventually { pixel(of: window.layer, x: 100, y: 100) == "100" })

        // When
        window.traitOverrides.userInterfaceLevel = .elevated

        // Then
        #expect(await eventually { pixel(of: window.layer, x: 100, y: 100) == "001" })
    }
    #endif

    @Test("Fonts that are not a text style are available as UIFont")
    func additionalFont() {
        // Given
        let traits = UITraitCollection(preferredContentSizeCategory: .large)
        let courier = ThemeFont.custom("Courier", size: 20, relativeTo: .title)
        let themedTraits = traits.modifyingTraits { $0.theme = .red.adding { ThemeFonts([\.price: courier]) } }

        // Then
        #expect(
            UIFont.themeFont(for: \.price, compatibleWith: traits)
                == .preferredFont(forTextStyle: .title1, compatibleWith: traits)
        )
        #expect(UIFont.themeFont(for: \.price, compatibleWith: themedTraits).familyName == "Courier")
    }

    @available(iOS 26, tvOS 26, visionOS 26, *)
    @Test(
        "UIKit uses the same font as SwiftUI",
        arguments: [
            ThemeFont.system(.largeTitle),
            .system(.body),
            .custom("Courier", size: 17, relativeTo: .body),
            ThemeFont(.system(size: 21, weight: .bold)),
        ],
        [(DynamicTypeSize.large, UIContentSizeCategory.large), (.accessibility3, .accessibilityExtraLarge)]
    )
    func platformFont(themeFont: ThemeFont, size: (swiftUI: DynamicTypeSize, uiKit: UIContentSizeCategory)) {
        // Given
        var environment = EnvironmentValues()
        environment.dynamicTypeSize = size.swiftUI
        let expected = themeFont.font.resolve(in: environment.fontResolutionContext).ctFont as UIFont

        // When
        let font = themeFont.uiFont(
            for: .body,
            compatibleWith: UITraitCollection(preferredContentSizeCategory: size.uiKit)
        )

        // Then
        #expect(font.pointSize == expected.pointSize)
        #expect(font.fontName == expected.fontName)
    }
}
#endif
