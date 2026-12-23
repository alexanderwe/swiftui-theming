//
//  Theming+UIKit.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
public import SwiftUI
public import UIKit

// MARK: - ThemeTrait

/// The trait that passes a ``Theme`` down the UIKit view hierarchy.
///
/// Set the theme with ``UIKit/UIMutableTraits/theme``. Embedded SwiftUI views use it as well.
///
/// Dynamic colors created with `themeColor(for:)` update automatically. UIKit calls `layoutSubviews()` again if
/// it uses the theme. Use this trait with `registerForTraitChanges(_:handler:)` to observe changes in other places.
public struct ThemeTrait: UITraitDefinition {
    public static let defaultValue: Theme? = nil
    public static let affectsColorAppearance: Bool = true
    public static let name: String = "Theme"
    public static let identifier: String = "dev.alexanderweiss.swiftui-theming.theme"
}

extension UIMutableTraits {
    /// The theme used by a part of the view hierarchy.
    ///
    /// Set it on the `traitOverrides` of a window to theme everything inside of it. Use ``ThemeManager/observe(_:apply:)`` to
    /// keep it up to date:
    ///
    /// ```swift
    /// themeManager.observe(window) { window, theme in
    ///     window.traitOverrides.theme = theme
    /// }
    /// ```
    ///
    /// SwiftUI does not pass its theme to embedded UIKit views. Do this in `updateUIView(_:context:)`:
    ///
    /// ```swift
    /// uiView.traitOverrides.theme = context.environment.theme
    /// ```
    public var theme: Theme? {
        get { self[ThemeTrait.self] }
        set { self[ThemeTrait.self] = newValue?.isMissing == true ? nil : newValue }
    }
}

// MARK: - UITraitCollection
extension UITraitCollection {
    /// The currently active theme in this trait collection. Nil if there is none, for example because the view is not part of a
    /// window yet.
    ///
    /// If you use it in `layoutSubviews()`, UIKit calls the method again if the theme changes:
    ///
    /// ```swift
    /// override func layoutSubviews() {
    ///     super.layoutSubviews()
    ///     stackView.spacing = traitCollection.theme?.spacing.small ?? 0
    /// }
    /// ```
    public var theme: Theme? {
        self[ThemeTrait.self]
    }

    /// The traits important for themes.
    var themeTraits: ThemeTraits {
        let colorScheme: ColorScheme = userInterfaceStyle == .dark ? .dark : .light
        let colorSchemeContrast: ColorSchemeContrast = accessibilityContrast == .high ? .increased : .standard

        #if os(iOS) || os(visionOS)
        return ThemeTraits(
            colorScheme: colorScheme,
            colorSchemeContrast: colorSchemeContrast,
            interfaceLevel: userInterfaceLevel == .elevated ? .elevated : .base
        )
        #else
        return ThemeTraits(colorScheme: colorScheme, colorSchemeContrast: colorSchemeContrast)
        #endif
    }
}

// MARK: - UIColor
extension UIColor {
    /// A dynamic theme color that adapts to the active theme, light and dark mode, contrast and interface level.
    ///
    /// Set it once, UIKit updates it automatically. The color is clear as long as there is no active theme, since UIKit already
    /// resolves colors before a view is added to a window.
    ///
    /// - Parameters:
    ///   - token: The token of the color to be used.
    /// - Returns: A dynamic color.
    public static func themeColor(for token: ThemeColors.Token) -> UIColor {
        themeColor { $0[token] }
    }

    /// A dynamic theme color that adapts to the active theme, light and dark mode, contrast and interface level.
    ///
    /// ```swift
    /// label.textColor = .themeColor(for: \.primaryLabel)
    /// ```
    ///
    /// - Parameters:
    ///   - keyPath: The color to be used, declared in an extension of ``ThemeColors``.
    /// - Returns: A dynamic color. It is clear as long as there is no active theme.
    public static func themeColor(for keyPath: any KeyPath<ThemeColors, ThemeColor> & Sendable) -> UIColor {
        themeColor { $0[keyPath: keyPath] }
    }

    private static func themeColor(_ color: @escaping @Sendable (ThemeColors) -> ThemeColor) -> UIColor {
        UIColor { traits in
            traits.theme.map { UIColor(color($0.colors).resolve(with: traits.themeTraits)) } ?? .clear
        }
    }
}

// MARK: - UIFont
extension UIFont {
    /// Get a font of the active theme.
    ///
    /// Fonts are not dynamic. Set them in `layoutSubviews()`, which UIKit calls again if the theme or the dynamic type size
    /// changes.
    ///
    /// - Parameters:
    ///   - token: The token of the font to be used.
    ///   - traitCollection: The trait collection containing the theme and the dynamic type size.
    /// - Returns: The font of the theme. Returns the default font of the token if there is no active theme.
    public static func themeFont(
        for token: ThemeFonts.Token,
        compatibleWith traitCollection: UITraitCollection
    ) -> UIFont {
        let font = traitCollection.theme?.fonts[token] ?? token.defaultValue ?? .body
        return font.uiFont(compatibleWith: traitCollection)
    }

    /// Get a font of the active theme.
    ///
    /// Fonts are not dynamic. Set them in `layoutSubviews()`, which UIKit calls again if the theme or the dynamic type size
    /// changes:
    ///
    /// ```swift
    /// override func layoutSubviews() {
    ///     super.layoutSubviews()
    ///     label.font = .themeFont(for: \.body, compatibleWith: traitCollection)
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - keyPath: The font to be used, a text style or a font that is declared in an extension of ``ThemeFonts``.
    ///   - traitCollection: The trait collection containing the theme and the dynamic type size.
    /// - Returns: The font of the theme. Returns the default font of the token if there is no active theme.
    public static func themeFont(
        for keyPath: KeyPath<ThemeFonts, Font>,
        compatibleWith traitCollection: UITraitCollection
    ) -> UIFont {
        let font = traitCollection.theme?.fonts[keyPath: keyPath] ?? ThemeFonts.token(keyPath)?.defaultValue ?? .body
        return font.uiFont(compatibleWith: traitCollection)
    }
}

extension Font {
    /// Let SwiftUI convert the font to a `UIFont`.
    ///
    /// - Parameters:
    ///   - traitCollection: The trait collection containing the dynamic type size and whether bold text is enabled.
    func uiFont(compatibleWith traitCollection: UITraitCollection) -> UIFont {
        var environment = EnvironmentValues()
        if let dynamicTypeSize = DynamicTypeSize(traitCollection.preferredContentSizeCategory) {
            environment.dynamicTypeSize = dynamicTypeSize
        }
        environment.legibilityWeight = LegibilityWeight(traitCollection.legibilityWeight)
        return resolve(in: environment.fontResolutionContext).ctFont as UIFont
    }
}
#endif
