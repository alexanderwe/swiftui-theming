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
///     var primaryLabel: ThemeColorStyle { ThemeColorStyle(name: "primaryLabel") }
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
public struct ThemeColors: Sendable {
    let values: Theme.ColorMap

    /// - Parameters:
    ///   - values: The color of each style that is declared in an extension of ``ThemeColors``.
    public init(_ values: [KeyPath<ThemeColors, ThemeColorStyle>: ThemeColor]) {
        self.values = Dictionary(values.map { (ThemeColorStyle($0.key), $0.value) }) { _, new in new }
    }

    /// - Parameters:
    ///   - values: The color of each style. Use it for styles that are only known at runtime or that are declared as a static
    ///   property of ``ThemeColorStyle``.
    public init(_ values: Theme.ColorMap) {
        self.values = values
    }
}

extension ThemeColorStyle {
    /// Get the style that is declared by a property of ``ThemeColors``.
    init(_ keyPath: KeyPath<ThemeColors, ThemeColorStyle>) {
        self = ThemeColors(Theme.ColorMap())[keyPath: keyPath]
    }
}

// MARK: - ColorValues

/// The colors of a specific ``Theme``.
///
/// Every color that is declared in an extension of ``ThemeColors`` is available as a property, for example
/// `theme.colors.primaryLabel`. Use a name to access colors that are only known at runtime, for example
/// `theme.colors["promotion"]`.
///
/// Each ``ThemeColor`` is a shape style that adapts to light and dark mode, contrast and interface level where it is used:
///
/// ```swift
/// Text("Hello World")
///     .foregroundStyle(theme.colors.primaryLabel)
/// ```
@dynamicMemberLookup
public struct ColorValues {
    let theme: Theme

    /// Get the color of a style that is declared in an extension of ``ThemeColors``.
    ///
    /// It is a programmer error if the theme does not define it.
    public subscript(dynamicMember keyPath: KeyPath<ThemeColors, ThemeColorStyle>) -> ThemeColor {
        self[ThemeColorStyle(keyPath)]
    }

    /// Get the color of a style.
    ///
    /// It is a programmer error if the theme does not define it.
    public subscript(_ style: ThemeColorStyle) -> ThemeColor {
        guard let color = theme.color(for: style) else {
            fatalError(
                "No color for style '\(style.name)' found in theme named '\(theme.name)'. Please make sure that all themes cover all available color styles. This is a programmer error"
            )
        }
        return color
    }

    /// Get a color that is only known at runtime.
    ///
    /// - Parameters:
    ///   - name: The name of the ``ThemeColorStyle``.
    /// - Returns: The color set in the theme. Returns nil if there is none.
    public subscript(_ name: String) -> ThemeColor? {
        theme.color(for: ThemeColorStyle(name: name))
    }
}
