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
    var background: ThemeColorStyle { ThemeColorStyle(name: "background") }
    var cardBackground: ThemeColorStyle { ThemeColorStyle(name: "cardBackground") }
    var primaryLabel: ThemeColorStyle { ThemeColorStyle(name: "primaryLabel") }
    var secondaryLabel: ThemeColorStyle { ThemeColorStyle(name: "secondaryLabel") }

    /// The color of buttons and highlighted areas.
    var accent: ThemeColorStyle { ThemeColorStyle(name: "accent") }
    /// The color of content on top of the accent color.
    var onAccent: ThemeColorStyle { ThemeColorStyle(name: "onAccent") }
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
    var spacing: GroupValues<ThemeSpacing> { self[ThemeSpacing.self] }
    var cornerRadius: GroupValues<ThemeCornerRadius> { self[ThemeCornerRadius.self] }
    var shadow: GroupValues<ThemeShadow> { self[ThemeShadow.self] }
}
