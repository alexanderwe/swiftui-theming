//
//  Theming+AppKit.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
public import AppKit
public import SwiftUI

// MARK: - ThemeCustomization
/// An object that can have its own theme and passes it on to everything it contains.
///
/// AppKit has no equivalent to UIKit's trait collection. Themes therefore follow the way AppKit passes on the appearance: what
/// `appearance` and `effectiveAppearance` are for `NSAppearanceCustomization`, ``theme`` and ``effectiveTheme`` are for themes.
///
/// ```swift
/// themeManager.observe(NSApplication.shared) { app, theme in
///     app.theme = theme
/// }
/// ```
@MainActor
public protocol ThemeCustomization: NSAppearanceCustomization {}

extension NSApplication: ThemeCustomization {}
extension NSWindow: ThemeCustomization {}
extension NSView: ThemeCustomization {}

extension ThemeCustomization {
    /// The theme that is set on this object. It is `nil` by default, which means that the theme is inherited.
    ///
    /// Set it on the app, or on a window or view that needs a different theme. All views that use the theme are updated.
    ///
    /// If you embed an AppKit view in SwiftUI, pass on the theme:
    ///
    /// ```swift
    /// func updateNSView(_ nsView: MyView, context: Context) {
    ///     nsView.theme = context.environment.theme
    /// }
    /// ```
    public var theme: Theme? {
        get { ThemeStorage.theme(of: self) }
        set { ThemeStorage.setTheme(newValue, of: self) }
    }

    /// The theme that is used by this object, either its own or the inherited one.
    ///
    /// Views inherit the theme from their superview, then from their window and finally from the app. Sheets, popovers and child
    /// windows inherit it from the window they belong to.
    ///
    /// Use it in `layout()`, `updateConstraints()`, `updateLayer()` or `draw(_:)` of a view. They are called again if the theme
    /// changes:
    ///
    /// ```swift
    /// override func layout() {
    ///     super.layout()
    ///     stackView.spacing = effectiveTheme?.spacing.small ?? 0
    /// }
    /// ```
    public var effectiveTheme: Theme? {
        if let view = self as? NSView {
            ThemeObserver.observe(view)
        }
        return ThemeStorage.effectiveTheme(of: self)
    }
}

// MARK: - NSColor
@MainActor
extension NSColor {
    /// A dynamic theme color that adapts to the theme of a view, light and dark mode and contrast.
    ///
    /// Set it once, it updates automatically:
    ///
    /// ```swift
    /// label.textColor = .themeColor(for: \.primaryLabel, in: label)
    /// ```
    ///
    /// - Important: Like every dynamic color, it does not update after it was converted to a `CGColor`. Set the `backgroundColor`
    /// of a layer in `updateLayer()`, which is called again if the theme changes.
    ///
    /// - Parameters:
    ///   - token: The token of the color to be used.
    ///   - view: The view that shows the color, or one of its superviews. AppKit does not tell a color where it is used.
    /// - Returns: A dynamic color. It is clear as long as the view has no theme.
    public static func themeColor(for token: ThemeColors.Token, in view: NSView) -> NSColor {
        themeColor(in: view) { $0[token] }
    }

    /// A dynamic theme color that adapts to the theme of a view, light and dark mode and contrast.
    ///
    /// - Parameters:
    ///   - keyPath: The color to be used, declared in an extension of ``ThemeColors``.
    ///   - view: The view that shows the color, or one of its superviews. AppKit does not tell a color where it is used.
    /// - Returns: A dynamic color. It is clear as long as the view has no theme.
    public static func themeColor(
        for keyPath: any KeyPath<ThemeColors, ThemeColor> & Sendable,
        in view: NSView
    ) -> NSColor {
        themeColor(in: view) { $0[keyPath: keyPath] }
    }

    private static func themeColor(in view: NSView, color: @escaping @Sendable (ThemeColors) -> ThemeColor) -> NSColor {
        let theme = ThemeObserver.observe(view).currentTheme

        return NSColor(name: nil) { @Sendable appearance in
            theme.value.map { NSColor(color($0.colors).resolve(with: appearance.themeTraits)) } ?? .clear
        }
    }
}

// MARK: - NSFont
@MainActor
extension NSFont {
    /// Get a font of a view's theme.
    ///
    /// Fonts are not dynamic. Set them in `layout()`, which is called again if the theme changes:
    ///
    /// ```swift
    /// override func layout() {
    ///     super.layout()
    ///     label.font = .themeFont(for: \.body, in: self)
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - keyPath: The font to be used, a text style or a font that is declared in an extension of ``ThemeFonts``.
    ///   - view: The view providing the theme.
    /// - Returns: The font of the theme or the system font if the view has no theme.
    public static func themeFont(for keyPath: KeyPath<ThemeFonts, Font>, in view: NSView) -> NSFont {
        if let token = ThemeFonts.token(keyPath) {
            return themeFont(for: token, in: view)
        }

        let themeFont = view.effectiveTheme.map { ThemeFont($0.fonts[keyPath: keyPath]) } ?? .system(.body)
        return themeFont.nsFont(for: .body)
    }

    /// Get a font of a view's theme.
    ///
    /// - Parameters:
    ///   - token: The token of the font to be used.
    ///   - view: The view providing the theme.
    /// - Returns: The font of the theme or the system font if the view has no theme.
    public static func themeFont(for token: ThemeFonts.Token, in view: NSView) -> NSFont {
        let themeFont = view.effectiveTheme?.fonts.value(for: token) ?? token.defaultValue ?? .system(token.textStyle)
        return themeFont.nsFont(for: token.textStyle)
    }
}

extension ThemeFont {
    /// Convert the font to a `NSFont`.
    ///
    /// - Parameters:
    ///   - style: The text style this font is used for. Determines the system font that is used if a conversion is not possible.
    func nsFont(for style: Font.TextStyle) -> NSFont {
        switch storage {
        case let .system(style):
            return .preferredFont(forTextStyle: NSFont.TextStyle(style))

        case let .custom(name, size, _):
            return NSFont(name: name, size: size) ?? .systemFont(ofSize: size)

        case let .font(font):
            guard #available(macOS 26, *) else {
                return .preferredFont(forTextStyle: NSFont.TextStyle(style))
            }
            return font.resolve(in: EnvironmentValues().fontResolutionContext).ctFont as NSFont
        }
    }
}

extension NSFont.TextStyle {
    init(_ style: Font.TextStyle) {
        self = switch style {
        case .largeTitle: .largeTitle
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

// MARK: - NSAppearance
extension NSAppearance {
    /// The traits important for themes.
    var themeTraits: ThemeTraits {
        Self.themeTraits(
            for: bestMatch(from: [
                .aqua,
                .darkAqua,
                .accessibilityHighContrastAqua,
                .accessibilityHighContrastDarkAqua,
            ])
        )
    }

    static func themeTraits(for name: NSAppearance.Name?) -> ThemeTraits {
        switch name {
        case .darkAqua:
            ThemeTraits(colorScheme: .dark, colorSchemeContrast: .standard)
        case .accessibilityHighContrastAqua:
            ThemeTraits(colorScheme: .light, colorSchemeContrast: .increased)
        case .accessibilityHighContrastDarkAqua:
            ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased)
        default:
            ThemeTraits(colorScheme: .light, colorSchemeContrast: .standard)
        }
    }
}
#endif
