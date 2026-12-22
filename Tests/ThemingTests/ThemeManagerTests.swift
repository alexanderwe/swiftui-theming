//
//  ThemeManagerTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 03.01.25.
//

import Testing
@testable import Theming

@MainActor
struct ThemeManagerTests {
    @Test("Selected Theme is correctly set")
    func themeSelection() {
        // Given
        let themeManager = ThemeManager(initialTheme: .default)

        // When
        themeManager.selectedTheme = .custom

        // Then
        #expect(themeManager.selectedTheme.id == Theme.custom.name)
    }

    @Test("Observation reports every theme until the target is deallocated")
    func observation() async {
        // Given
        final class Target: Sendable {}
        let themeManager = ThemeManager(initialTheme: .default)
        var target: Target? = Target()
        var names: [String] = []
        if let target {
            themeManager.observe(target) { _, theme in names.append(theme.name) }
        }
        #expect(names == ["Default"])

        // When
        themeManager.selectedTheme = .custom
        #expect(await eventually { names.count == 2 })
        themeManager.selectedTheme = .red
        #expect(await eventually { names.count == 3 })
        target = nil
        themeManager.selectedTheme = .blue
        try? await Task.sleep(for: .milliseconds(100))

        // Then
        #expect(names == ["Default", "Custom", "Red"])
        #expect(target == nil)
    }
}
