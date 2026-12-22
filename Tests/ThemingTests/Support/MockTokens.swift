//
//  MockTokens.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// MARK: - Mocked Token Groups
struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 1) }
    var medium: Token { Token("medium", default: 2) }
}

/// Shares its value type and a token name with ``ThemeSpacing``.
struct ThemeRadius: ThemeTokenGroup {
    var values: [ThemeToken<ThemeRadius>: CGFloat]

    var small: Token { Token("small", default: 3) }
}

/// Stores a different type than the one a theme returns.
struct ThemeAnimation: ThemeTokenGroup {
    var values: [ThemeToken<ThemeAnimation>: Double]

    var short: Token { Token("short", default: 0.25) }

    static func output(for value: Double) -> Animation {
        .linear(duration: value)
    }
}

extension Theme {
    var animation: ThemeValues<ThemeAnimation> { self[ThemeAnimation.self] }
    var spacing: ThemeValues<ThemeSpacing> { self[ThemeSpacing.self] }
    var radius: ThemeValues<ThemeRadius> { self[ThemeRadius.self] }
}

// MARK: - Mocked Colors
extension ThemeColors {
    var primaryGroupedBackground: Token { Token("primaryGroupedBackground") }
}

// MARK: - Mocked Fonts
extension ThemeFonts {
    var price: Token { Token("price", default: .system(.title)) }
}
