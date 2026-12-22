//
//  EnvironmentTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
import Theming

/// Uses themes in SwiftUI views.
@MainActor
struct EnvironmentTests {
    // MARK: - Tests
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
