//
//  ThemeManagerTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import Testing
import Theming

@MainActor
struct ThemeManagerTests {
    @Test("Selected Theme is correctly set")
    func themeSelection() {
        // Given
        let themeManager = ThemeManager(initialTheme: .red)

        // When
        themeManager.selectedTheme = .blue

        // Then
        #expect(themeManager.selectedTheme.id == Theme.blue.name)
    }

    @Test("Observation reports every theme until the target is deallocated")
    func observation() async {
        // Given
        final class Target: Sendable {}
        let themeManager = ThemeManager(initialTheme: .red)
        var target: Target? = Target()
        var names: [String] = []
        if let target {
            themeManager.observe(target) { _, theme in names.append(theme.name) }
        }
        #expect(names == ["Red"])

        // When
        themeManager.selectedTheme = .blue
        #expect(await eventually { names.count == 2 })
        themeManager.selectedTheme = .red
        #expect(await eventually { names.count == 3 })
        target = nil
        themeManager.selectedTheme = .blue
        try? await Task.sleep(for: .milliseconds(100))

        // Then
        #expect(names == ["Red", "Blue", "Red"])
        #expect(target == nil)
    }
}
