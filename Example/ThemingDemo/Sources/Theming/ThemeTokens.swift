//
//  ThemeTokens.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// This file declares what a theme of the app consists of. The themes set the values, for example in `Theme+Forest.swift`.

// MARK: - Colors
/// The colors of the app. They have no default value, so every theme has to set all of them.
extension ThemeColors {
    /// The background of a screen.
    @ThemeToken var background: ThemeColor

    /// The background of cards and form rows.
    @ThemeToken var cardBackground: ThemeColor

    /// The color of regular text.
    @ThemeToken var primaryLabel: ThemeColor

    /// The color of less important text, for example footers.
    @ThemeToken var secondaryLabel: ThemeColor

    /// The color of buttons and highlighted areas.
    @ThemeToken var accent: ThemeColor

    /// The color of content on top of the accent color.
    @ThemeToken var onAccent: ThemeColor
}

// MARK: - Fonts
/// The additional fonts of the app. All text styles of Apple are already part of the library.
extension ThemeFonts {
    /// The font of source code. Themes that do not set it use the default value.
    @ThemeToken var code: Font = .caption.monospaced()
}

// MARK: - Spacing
/// The spacings of the app. The library has no spacings, this group belongs to the app.
///
/// Use them with the modifiers of SwiftUI, for example `.padding(theme.spacing.medium)`.
@ThemeTokenGroup
struct ThemeSpacing {
    /// The spacing between elements that belong together, for example a title and its subtitle.
    @ThemeToken var small: CGFloat = 6

    /// The spacing between the edge of an element and its content.
    @ThemeToken var medium: CGFloat = 14
}

// MARK: - Corner Radius
/// The corner radii of the app.
@ThemeTokenGroup
struct ThemeCornerRadius {
    /// The corner radius of cards.
    @ThemeToken var card: CGFloat = 26
}

// MARK: - Shadow
/// The shadows of the app. Tokens are not limited to numbers, a group can contain any type that is `Equatable` and `Sendable`.
@ThemeTokenGroup
struct ThemeShadow {
    /// The shadow of cards.
    @ThemeToken var card: ShadowStyle = .drop(color: .black.opacity(0.08), radius: 10, y: 4)
}

// MARK: - Theme
/// Adds the groups of the app to all themes. Colors and fonts are already part of ``Theme``.
extension Theme {
    /// The spacings of the theme.
    @ThemeEntry var spacing: ThemeSpacing

    /// The corner radii of the theme.
    @ThemeEntry var cornerRadius: ThemeCornerRadius

    /// The shadows of the theme.
    @ThemeEntry var shadow: ThemeShadow
}
