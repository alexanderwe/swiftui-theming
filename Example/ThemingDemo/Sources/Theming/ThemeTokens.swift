//
//  ThemeTokens.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// MARK: - Colors
extension ThemeColors {
    var background: Token { Token("background") }
    var cardBackground: Token { Token("cardBackground") }
    var primaryLabel: Token { Token("primaryLabel") }
    var secondaryLabel: Token { Token("secondaryLabel") }

    /// The color of buttons and highlighted areas.
    var accent: Token { Token("accent") }
    /// The color of content on top of the accent color.
    var onAccent: Token { Token("onAccent") }
}

// MARK: - Fonts
/// All text styles of Apple are already part of the fonts.
extension ThemeFonts {
    /// The font of source code.
    var code: Token { Token("code", default: ThemeFont(.caption.monospaced())) }
}

// MARK: - Spacing
struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 6) }
    var medium: Token { Token("medium", default: 14) }
}

// MARK: - Corner Radius
struct ThemeCornerRadius: ThemeTokenGroup {
    var values: [ThemeToken<ThemeCornerRadius>: CGFloat]

    var card: Token { Token("card", default: 20) }
}

// MARK: - Shadow
/// Tokens are not limited to numbers.
struct ThemeShadow: ThemeTokenGroup {
    var values: [ThemeToken<ThemeShadow>: ShadowStyle]

    var card: Token { Token("card", default: .drop(color: .black.opacity(0.08), radius: 10, y: 4)) }
}

// MARK: - Theme
extension Theme {
    var spacing: ThemeValues<ThemeSpacing> { self[ThemeSpacing.self] }
    var cornerRadius: ThemeValues<ThemeCornerRadius> { self[ThemeCornerRadius.self] }
    var shadow: ThemeValues<ThemeShadow> { self[ThemeShadow.self] }
}
