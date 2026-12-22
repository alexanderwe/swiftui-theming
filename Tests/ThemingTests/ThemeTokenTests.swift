//
//  ThemeTokenTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
@testable import Theming

@MainActor
struct ThemeTokenTests {
    // MARK: - Reading
    @Test("Groups with the same value type and token names do not collide")
    func groupsAreIndependent() {
        #expect(Theme.red.spacing.small == 4)
        #expect(Theme.red.radius.small == 3)
    }

    @Test("Default values are used if the theme defines no value")
    func defaultValues() {
        // Given
        let theme = Theme(name: "Partial") {
            ThemeSpacing([\.medium: 20])
        }

        // Then
        #expect(theme.spacing.small == 1)
        #expect(theme.spacing.medium == 20)
        #expect(theme.radius.small == 3)
    }

    @Test("Names only return values set in the theme")
    func names() {
        #expect(Theme.red.spacing["small"] == 4)
        #expect(Theme.red.radius["small"] == nil)
        #expect(Theme.red.spacing["unknown"] == nil)
        #expect(Theme.red.colors["primaryGroupedBackground"] == Theme.red.colors.primaryGroupedBackground)
        #expect(Theme.red.colors["unknown"] == nil)
    }

    // MARK: - Builder
    @Test("Colors, fonts and tokens can be combined and shared, the last value is used")
    func builder() {
        // Given
        @ThemeBuilder var shared: ThemeContent {
            ThemeColors([\.primaryGroupedBackground: .mock(light: .mockRed, dark: .mockRed)])
            ThemeFonts([\.body: .system(.title), \.callout: .system(.caption)])
            ThemeSpacing([\.small: 5, \.medium: 6])
        }

        // When
        let theme = Theme(name: "Shared") {
            shared
            ThemeFonts([\.body: .system(.footnote)])
            ThemeSpacing([\.medium: 60])
        }

        // Then
        #expect(theme.colors.primaryGroupedBackground == .mock(light: .mockRed, dark: .mockRed))
        #expect(theme.fonts.body == .footnote)
        #expect(theme.fonts.callout == .caption)
        #expect(theme.fonts.headline == .headline)
        #expect(theme.spacing.small == 5)
        #expect(theme.spacing.medium == 60)
    }

    @Test("Content can depend on conditions", arguments: [true, false])
    func builderConditions(isCompact: Bool) {
        let theme = Theme(name: "Condition") {
            if isCompact {
                ThemeSpacing([\.small: 10])
            } else {
                ThemeSpacing([\.small: 20])
            }
            if isCompact {
                ThemeRadius([\.small: 30])
            }
        }

        #expect(theme.spacing.small == (isCompact ? 10 : 20))
        #expect(theme.radius.small == (isCompact ? 30 : 3))
    }

    @Test("Every text style has a property")
    func fontProperties() {
        let fonts = Theme.default.fonts

        #expect(
            [
                fonts.largeTitle, fonts.title, fonts.title2, fonts.title3, fonts.headline, fonts.subheadline, fonts.body,
                fonts.callout, fonts.footnote, fonts.caption, fonts.caption2,
            ] == [
                .largeTitle, .title, .title2, .title3, .headline, .subheadline, .body, .callout, .footnote, .caption, .caption2,
            ]
        )
    }

    @Test("Colors are tokens")
    func colors() {
        // Given
        let red = ThemeColor.mock(light: .mockRed, dark: .mockRed)
        let blue = ThemeColor.mock(light: .mockBlue, dark: .mockBlue)
        let accent = ThemeColors.Token("accent", default: blue)
        let theme = Theme.red.adding { ThemeColors(values: [accent: red]) }

        // Then
        #expect(Theme.red.colors[accent] == blue)
        #expect(theme.colors[accent] == red)
        #expect(theme.colors.primaryGroupedBackground == red)
        #expect(theme.removing(named: ["accent"], from: ThemeColors.self) == .red)
        #expect(theme.removing([\.primaryGroupedBackground], from: ThemeColors.self).colors["primaryGroupedBackground"] == nil)
    }

    @Test("Fonts are tokens")
    func fonts() {
        // Given
        let courier = ThemeFont.custom("Courier", size: 20, relativeTo: .title)
        let theme = Theme.red.adding { ThemeFonts([\.price: courier]) }

        // Then
        #expect(Theme.red.fonts.price == .title)
        #expect(theme.fonts.price == courier.font)
        #expect(theme.fonts["price"] == courier.font)
        #expect(theme.fonts.body == Theme.red.fonts.body)
        #expect(theme.removing([\.price], from: ThemeFonts.self) == .red)
        #expect(theme.removing([\.body], from: ThemeFonts.self).fonts.body == .body)
    }

    @Test("Groups can return a different type than the one they store")
    func output() {
        // Given
        let theme = Theme(name: "Animated") { ThemeAnimation(named: ["short": 0.5, "long": 2]) }

        // Then
        #expect(Theme.red.animation.short == .linear(duration: 0.25))
        #expect(theme.animation.short == .linear(duration: 0.5))
        #expect(theme.animation["long"] == .linear(duration: 2))
        #expect(theme.animation["unknown"] == nil)
    }

    // MARK: - Runtime changes
    @Test("Values can be added at runtime")
    func adding() throws {
        // Given
        let json = Data(#"{"small": 40, "hero": 80}"#.utf8)
        let spacings = try JSONDecoder().decode([String: CGFloat].self, from: json)

        // When
        let theme = Theme.red.adding {
            ThemeSpacing(named: spacings)
            ThemeColors(named: ["promotion": .mock(light: .mockBlue, dark: .mockBlue)])
        }

        // Then
        #expect(theme.name == "Red")
        #expect(theme.spacing.small == 40)
        #expect(theme.spacing.medium == 8)
        #expect(theme.spacing["hero"] == 80)
        #expect(theme.colors["promotion"] == .mock(light: .mockBlue, dark: .mockBlue))
        #expect(theme.fonts.body == Theme.red.fonts.body)
        #expect(Theme.red.spacing["hero"] == nil)
    }

    @Test("Values can be removed at runtime")
    func removing() {
        // Given
        let theme = Theme.red.adding { ThemeSpacing(named: ["hero": 80]) }

        // When
        let removed = theme
            .removing([\.small], from: ThemeSpacing.self)
            .removing(named: ["hero"], from: ThemeSpacing.self)

        // Then
        #expect(removed.spacing["hero"] == nil)
        #expect(removed.spacing.small == 1)
        #expect(removed.spacing.medium == 8)
        #expect(theme.removing(named: ["hero"], from: ThemeSpacing.self) == .red)
    }

    @Test("Views follow values that are added at runtime")
    func addingInView() {
        // Given
        struct ThemedView: View {
            @Environment(\.theme) private var theme

            var body: some View {
                Color.red
                    .frame(width: 10, height: 10)
                    .padding(theme.spacing["hero"] ?? theme.spacing.small)
            }
        }

        // Then
        #expect(size(of: ThemedView(), theme: .red) == CGSize(width: 18, height: 18))
        #expect(
            size(of: ThemedView(), theme: .red.adding { ThemeSpacing(named: ["hero": 20]) }) == CGSize(width: 50, height: 50)
        )
    }

    // MARK: - Equality
    @Test("Themes are equal if name and values are equal")
    func equality() {
        let theme = Theme.mock(name: "A", color: .mockRed, spacing: 1)

        #expect(theme == .mock(name: "A", color: .mockRed, spacing: 1))
        #expect(theme.hashValue == Theme.mock(name: "A", color: .mockRed, spacing: 1).hashValue)
        #expect(theme != .mock(name: "B", color: .mockRed, spacing: 1))
        #expect(theme != .mock(name: "A", color: .mockBlue, spacing: 1))
        #expect(theme != .mock(name: "A", color: .mockRed, spacing: 2))
        #expect(theme != theme.adding { ThemeFonts([\.body: .system(.title)]) })
        #expect(theme != theme.adding { ThemeRadius([\.small: 1]) })
        #expect(theme != Theme(name: "A") {})
    }

    // MARK: - SwiftUI
    @Test("Values can be used with standard SwiftUI modifiers", arguments: [(Theme.red, 26, 24), (Theme.blue, 50, 30)])
    func standardModifiers(theme: Theme, width: Int, height: Int) {
        // Given
        struct ThemedView: View {
            @Environment(\.theme) private var theme

            var body: some View {
                VStack(spacing: theme.spacing.small) {
                    Rectangle().fill(theme.colors.primaryGroupedBackground).frame(width: 10, height: 10)
                    Color.red.frame(width: 10, height: 10)
                }
                .padding(.horizontal, theme.spacing.medium)
                .font(theme.fonts.body)
                .clipShape(.rect(cornerRadius: theme.radius.small))
            }
        }

        // Then
        #expect(size(of: ThemedView(), theme: theme) == CGSize(width: width, height: height))
    }

    @Test("Fonts can be used without reading the theme")
    func fontReference() {
        // Given
        struct ThemedView: View {
            @Environment(\.theme) private var theme

            var body: some View {
                Text("Hello World").font(theme.fonts.body)
            }
        }
        let small = size(of: Text("Hello World").font(.themeFont(for: \.body)), theme: .red)
        let large = size(of: Text("Hello World").font(.themeFont(for: \.body)), theme: .blue)

        // Then
        #expect(small == size(of: ThemedView(), theme: .red))
        #expect(large == size(of: ThemedView(), theme: .blue))
        #expect(large?.width ?? 0 > small?.width ?? 0)
    }

    @Test("Declaring the theme property does not require a theme")
    func unusedTheme() {
        // Given
        struct UnthemedView: View {
            @Environment(\.theme) private var theme

            var body: some View {
                Color.red.frame(width: 10, height: 10)
            }
        }

        // Then
        #expect(size(of: UnthemedView(), theme: nil) == CGSize(width: 10, height: 10))
    }

    #if os(macOS)
    @Test("Using a value without a theme is a programmer error")
    func missingTheme() async {
        await #expect(processExitsWith: .failure) {
            _ = await MainActor.run { EnvironmentValues().theme.spacing.small }
        }
    }
    #endif

    // MARK: - Helper
    private func size(of view: some View, theme: Theme?) -> CGSize? {
        let content = if let theme { AnyView(view.environment(\.theme, theme)) } else { AnyView(view) }
        let renderer = ImageRenderer(content: content)
        renderer.scale = 1
        return renderer.cgImage.map { CGSize(width: $0.width, height: $0.height) }
    }
}
