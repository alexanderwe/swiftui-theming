//
//  ThemeFontsTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Testing
import Theming

private let fonts: ThemeFonts = Theme(name: "Default") {}.fonts

@MainActor
struct ThemeFontsTests {
    // MARK: - Default fonts
    @Test(
        "Text styles use Apple's fonts by default",
        arguments: [
            (fonts.largeTitle, Font.largeTitle),
            (fonts.title, Font.title),
            (fonts.title2, Font.title2),
            (fonts.title3, Font.title3),
            (fonts.headline, Font.headline),
            (fonts.subheadline, Font.subheadline),
            (fonts.body, Font.body),
            (fonts.callout, Font.callout),
            (fonts.footnote, Font.footnote),
            (fonts.caption, Font.caption),
            (fonts.caption2, Font.caption2),
        ]
    )
    func defaultFonts(font: Font, expectedFont: Font) {
        #expect(font == expectedFont)
    }

    // MARK: - Tokens
    @Test("Fonts are tokens")
    func tokens() {
        // Given
        let courier = ThemeFont.custom("Courier", size: 20, relativeTo: .title)
        let theme = Theme.red.adding { ThemeFonts([\.price: courier]) }

        // Then
        #expect(Theme.red.fonts.price == .title)
        #expect(Theme.red.fonts.code == .caption.monospaced())
        #expect(theme.fonts.price == courier.font)
        #expect(theme.fonts["price"] == courier.font)
        #expect(theme.fonts.body == Theme.red.fonts.body)
        #expect(theme.removing([\.price], from: ThemeFonts.self) == .red)
        #expect(theme.removing([\.body], from: ThemeFonts.self).fonts.body == .body)
    }
}
