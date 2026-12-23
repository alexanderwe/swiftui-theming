//
//  MockTokens.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// MARK: - Mocked Token Groups
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 1
    @ThemeToken var medium: CGFloat = 2

    /// Not a token, but it can be set because it has a setter.
    var doubleSmall: CGFloat {
        get { small * 2 }
        set { small = newValue / 2 }
    }
}

/// Shares its value type and a token name with ``ThemeSpacing``.
@ThemeTokenGroup
struct ThemeRadius {
    @ThemeToken var small: CGFloat = 3
    @ThemeToken("extra-large") var extraLarge: CGFloat = 30
}

/// Stores a different type than the one of its tokens.
@ThemeTokenGroup
struct ThemeAnimation {
    let values: ThemeValues<Double>

    @ThemeToken(default: 0.25) var short: Animation

    static func output(for value: Double) -> Animation {
        .linear(duration: value)
    }
}

extension Theme {
    @ThemeEntry var animation: ThemeAnimation
    @ThemeEntry var spacing: ThemeSpacing
    @ThemeEntry var radius: ThemeRadius
}

// MARK: - Mocked Colors
extension ThemeColors {
    @ThemeToken var primaryGroupedBackground: ThemeColor

    /// Not a token, but it can be used like one.
    var calculated: ThemeColor { primaryGroupedBackground }
}

// MARK: - Mocked Fonts
extension ThemeFonts {
    @ThemeToken var price: Font = .system(.title)
    @ThemeToken var code: Font = .caption.monospaced()

    /// Not a token, but it can be used like one.
    var calculated: Font { .system(size: 42) }
}
