//
//  ThemeBuilderTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
import Theming

@MainActor
struct ThemeBuilderTests {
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
}
