//
//  ThemeTokenGroupTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
import Theming

@MainActor
struct ThemeTokenGroupTests {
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
}
