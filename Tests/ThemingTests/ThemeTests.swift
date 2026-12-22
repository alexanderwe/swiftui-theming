//
//  ThemeTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import Foundation
import SwiftUI
import Testing
import Theming

@MainActor
struct ThemeTests {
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
}
