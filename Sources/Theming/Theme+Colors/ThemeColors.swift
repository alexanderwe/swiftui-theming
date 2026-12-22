//
//  ThemeColors.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

// MARK: - ThemeColors

/// The colors of a ``Theme``.
///
/// Declare the colors of your app in an extension:
///
/// ```swift
/// extension ThemeColors {
///     var primaryLabel: Token { Token("primaryLabel") }
/// }
/// ```
///
/// Set them when you create a theme:
///
/// ```swift
/// Theme(name: "Default") {
///     ThemeColors([
///         \.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white),
///     ])
/// }
/// ```
///
/// Like in every other ``ThemeTokenGroup``, a color can have a default value. Without one, every theme has to define it.
public struct ThemeColors: ThemeTokenGroup {
    public let values: [ThemeToken<ThemeColors>: ThemeColor]

    public init(values: [ThemeToken<ThemeColors>: ThemeColor]) {
        self.values = values
    }
}
