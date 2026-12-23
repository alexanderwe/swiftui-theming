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
///     @ThemeToken var primaryLabel: ThemeColor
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
@ThemeTokenGroup
public struct ThemeColors: ThemeTokenGroup {
    /// The protocol is declared here, because Xcode does not suggest tokens in other modules if only the macro adds it.
    public let values: ThemeValues<ThemeColor>
}
