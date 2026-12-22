//
//  ThemeFontTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 03.01.25.
//

import SwiftUI
import Testing
import Theming

private let tokens: ThemeFonts = ThemeFonts([:])

@MainActor
struct ThemeFontTests {
    @Test(
        "Default Font is correctly resolved",
        arguments: [
            (tokens.largeTitle, Font.largeTitle),
            (tokens.title, Font.title),
            (tokens.title2, Font.title2),
            (tokens.title3, Font.title3),
            (tokens.headline, Font.headline),
            (tokens.body, Font.body),
            (tokens.callout, Font.callout),
            (tokens.subheadline, Font.subheadline),
            (tokens.footnote, Font.footnote),
            (tokens.caption, Font.caption),
            (tokens.caption2, Font.caption2),
        ]
    )
    func defaultThemeFontResolution(token: ThemeFonts.Token, expectedFont: Font) {
        // Given
        let theme: Theme = .default

        // When
        let resolvedFont = theme.fonts[token]

        // Then
        #expect(resolvedFont == expectedFont)
    }
}
