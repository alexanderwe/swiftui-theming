//
//  ThemeColorTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
@testable import Theming

@MainActor
struct ThemeColorTests {
    // MARK: - Resolving
    @Test("Color is correctly resolved", arguments: expectedColors)
    func resolution(traits: ThemeTraits, expectedColor: Color) {
        #expect(color.resolve(with: traits) == expectedColor)
    }

    // MARK: - Tokens
    @Test("Colors are tokens")
    func tokens() {
        // Given
        let red = ThemeColor.mock(light: .mockRed, dark: .mockRed)
        let blue = ThemeColor.mock(light: .mockBlue, dark: .mockBlue)
        let accent = ThemeColors.Token("accent", default: blue)
        let theme = Theme.red.adding { ThemeColors(named: [accent.name: red]) }

        // Then
        #expect(Theme.red.colors[accent] == blue)
        #expect(theme.colors[accent] == red)
        #expect(theme.colors.primaryGroupedBackground == red)
        #expect(theme.removing(named: ["accent"], from: ThemeColors.self) == .red)
        #expect(theme.removing([\.primaryGroupedBackground], from: ThemeColors.self).colors["primaryGroupedBackground"] == nil)
    }
}

// MARK: - Expected colors
#if os(iOS) || os(visionOS)
private let color: ThemeColor = ThemeColor(
    lightColor: .black,
    lightHighContrast: .blue,
    lightElevated: .brown,
    lightElevatedHighContrast: .clear,
    darkColor: .cyan,
    darkHighContrast: .gray,
    darkElevated: .green,
    darkElevatedHighContrast: .indigo
)

private let expectedColors: [(ThemeTraits, Color)] = [
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .standard, interfaceLevel: .base), .black),
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .increased, interfaceLevel: .base), .blue),
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .standard, interfaceLevel: .elevated), .brown),
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .increased, interfaceLevel: .elevated), .clear),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .standard, interfaceLevel: .base), .cyan),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased, interfaceLevel: .base), .gray),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .standard, interfaceLevel: .elevated), .green),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased, interfaceLevel: .elevated), .indigo),
]
#elseif os(watchOS)
private let color: ThemeColor = ThemeColor(darkColor: .cyan, darkHighContrast: .gray)

private let expectedColors: [(ThemeTraits, Color)] = [
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .standard), .cyan),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased), .gray),
]
#else
private let color: ThemeColor = ThemeColor(
    lightColor: .black,
    lightHighContrast: .blue,
    darkColor: .cyan,
    darkHighContrast: .gray
)

private let expectedColors: [(ThemeTraits, Color)] = [
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .standard), .black),
    (ThemeTraits(colorScheme: .light, colorSchemeContrast: .increased), .blue),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .standard), .cyan),
    (ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased), .gray),
]
#endif
