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
    @ThemeToken var background: ThemeColor
    @ThemeToken var cardBackground: ThemeColor
    @ThemeToken var primaryLabel: ThemeColor
    @ThemeToken var secondaryLabel: ThemeColor

    /// The color of buttons and highlighted areas.
    @ThemeToken var accent: ThemeColor
    /// The color of content on top of the accent color.
    @ThemeToken var onAccent: ThemeColor
}

// MARK: - Fonts
/// All text styles of Apple are already part of the fonts.
extension ThemeFonts {
    /// The font of source code.
    @ThemeToken var code: Font = .caption.monospaced()
}

// MARK: - Spacing
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 6
    @ThemeToken var medium: CGFloat = 14
}

// MARK: - Corner Radius
@ThemeTokenGroup
struct ThemeCornerRadius {
    @ThemeToken var card: CGFloat = 20
}

// MARK: - Shadow
/// Tokens are not limited to numbers.
@ThemeTokenGroup
struct ThemeShadow {
    @ThemeToken var card: ShadowStyle = .drop(color: .black.opacity(0.08), radius: 10, y: 4)
}

// MARK: - Theme
extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
    @ThemeEntry var cornerRadius: ThemeCornerRadius
    @ThemeEntry var shadow: ThemeShadow
}
