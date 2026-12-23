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

    @Test("Tokens can have a different name than their property")
    func customNames() {
        // Given
        let theme = Theme(name: "Named") { ThemeRadius(named: ["extra-large": 60]) }

        // Then
        #expect(Theme.red.radius.extraLarge == 30)
        #expect(theme.radius.extraLarge == 60)
        #expect(theme.radius["extraLarge"] == nil)
        #expect(theme.radius["extra-large"] == 60)
        #expect(theme == Theme(name: "Named") { ThemeRadius([\.extraLarge: 60]) })
        #expect(theme.removing([\.extraLarge], from: ThemeRadius.self).radius.extraLarge == 30)
    }

    @Test("Calculated properties use and set the values of the tokens")
    func calculatedProperties() {
        // Given
        let theme = Theme(name: "Calculated") { ThemeSpacing([\.doubleSmall: 100]) }

        // Then
        #expect(Theme.red.spacing.doubleSmall == 8)
        #expect(theme.spacing.small == 50)
        #expect(theme.spacing.doubleSmall == 100)
        #expect(theme.spacing.medium == 2)
    }

    @Test("Groups can be used without a theme")
    func groupWithoutTheme() {
        // Given
        var spacing = ThemeSpacing([\.small: 6])

        // Then
        #expect(spacing.small == 6)
        #expect(spacing.medium == 2)

        // When
        spacing.medium = 12

        // Then
        #expect(spacing.small == 6)
        #expect(spacing.medium == 12)
    }

    @Test("Tokens do not have to be declared as properties")
    func undeclaredTokens() {
        // Given
        let hero = ThemeSpacing.Token("hero", default: 40)

        // Then
        #expect(Theme.red.spacing[hero] == 40)
        #expect(Theme.red.adding { ThemeSpacing(named: ["hero": 80]) }.spacing[hero] == 80)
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
