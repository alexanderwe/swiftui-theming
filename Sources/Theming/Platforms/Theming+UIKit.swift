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
    /// - Returns: The font of the theme. Returns the system font if there is no active theme.
    public static func themeFont(
        for token: ThemeFonts.Token,
        compatibleWith traitCollection: UITraitCollection
    ) -> UIFont {
        let themeFont = traitCollection.theme?.fonts.value(for: token) ?? token.defaultValue ?? .system(token.textStyle)
        return themeFont.uiFont(for: token.textStyle, compatibleWith: traitCollection)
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
    /// - Returns: The font of the theme. Returns the system font if there is no active theme.
    public static func themeFont(
        for keyPath: KeyPath<ThemeFonts, Font>,
        compatibleWith traitCollection: UITraitCollection
    ) -> UIFont {
        if let token = ThemeFonts.token(keyPath) {
            return themeFont(for: token, compatibleWith: traitCollection)
        }

        let themeFont = traitCollection.theme.map { ThemeFont($0.fonts[keyPath: keyPath]) } ?? .system(.body)
        return themeFont.uiFont(for: .body, compatibleWith: traitCollection)
    }
}

extension ThemeFont {
    /// Convert the font to a `UIFont`.
    ///
    /// - Parameters:
    ///   - style: The text style this font is used for. Determines the system font that is used if a conversion is not possible.
    ///   - traitCollection: The trait collection containing the dynamic type size.
    func uiFont(for style: Font.TextStyle, compatibleWith traitCollection: UITraitCollection) -> UIFont {
        switch storage {
        case let .system(style):
            #if os(tvOS)
            // UIKit has no large title on tvOS, but SwiftUI does.
            if style == .largeTitle, let font = resolvedFont(compatibleWith: traitCollection) {
                return font
            }
            #endif
            return .preferredFont(forTextStyle: UIFont.TextStyle(style), compatibleWith: traitCollection)

        case let .custom(name, size, textStyle):
            let font = UIFont(name: name, size: size) ?? .systemFont(ofSize: size)
            return UIFontMetrics(forTextStyle: UIFont.TextStyle(textStyle)).scaledFont(for: font, compatibleWith: traitCollection)

        case .font:
            return resolvedFont(compatibleWith: traitCollection)
                ?? .preferredFont(forTextStyle: UIFont.TextStyle(style), compatibleWith: traitCollection)
        }
    }

    /// Let SwiftUI resolve the font. Returns nil if this is not supported by the operating system.
    private func resolvedFont(compatibleWith traitCollection: UITraitCollection) -> UIFont? {
        guard #available(iOS 26, tvOS 26, visionOS 26, *) else { return nil }

        var environment = EnvironmentValues()
        if let dynamicTypeSize = DynamicTypeSize(traitCollection.preferredContentSizeCategory) {
            environment.dynamicTypeSize = dynamicTypeSize
        }
        environment.legibilityWeight = LegibilityWeight(traitCollection.legibilityWeight)
        return font.resolve(in: environment.fontResolutionContext).ctFont as UIFont
    }
}

extension UIFont.TextStyle {
    init(_ style: Font.TextStyle) {
        self = switch style {
        #if os(tvOS)
        case .largeTitle: .title1
        #else
        case .largeTitle: .largeTitle
        #endif
        case .title: .title1
        case .title2: .title2
        case .title3: .title3
        case .headline: .headline
        case .subheadline: .subheadline
        case .callout: .callout
        case .footnote: .footnote
        case .caption: .caption1
        case .caption2: .caption2
        default: .body
        }
    }
}
#endif
