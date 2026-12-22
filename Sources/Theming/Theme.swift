//
//  Theme.swift
//  Theming
//
//  Created by Weiß, Alexander on 28.12.24.
//

public import SwiftUI

/// Base type for the theming system describing a single theme.
///
/// A theme consists of ``ThemeColors``, ``ThemeFonts`` and your own ``ThemeTokenGroup``s:
///
/// ```swift
/// extension Theme {
///     static let `default`: Theme = Theme(name: "Default") {
///         ThemeColors([
///             \.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white),
///             \.primaryGroupedBackground: ThemeColor(lightColor: .gray, darkColor: .black),
///         ])
///
///         ThemeFonts([
///             .largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
///         ])
///
///         ThemeSpacing([\.small: 6, \.medium: 12])
///     }
/// }
/// ```
///
/// Access the values of the active theme in your views:
///
/// ```swift
/// struct CardView: View {
///     @Environment(\.theme) private var theme
///
///     var body: some View {
///         Text("Hello World")
///             .font(theme.fonts.largeTitle)
///             .foregroundStyle(theme.colors.primaryLabel)
///             .padding(theme.spacing.medium)
///     }
/// }
/// ```
///
/// Pay attention to the different platforms that you support, since not all color variations are available on all platforms. For
/// example, a ``ThemeColor`` has no light mode variants on watchOS.
///
/// - Remark: While a theme can be used to set custom fonts within the app, the general recommendation is to stick to the Apple
/// default provided fonts. They offer predictable, tested and best UI looking results. Text styles without a font in the theme
/// use Apple's default font.
public struct Theme: Sendable, Identifiable {
    // MARK: - Public Properties
    /// ID to uniquely identify this theme.
    ///
    /// The value is derived from ``name``
    public var id: String {
        name
    }

    /// The name of the theme.
    public let name: String

    // MARK: - Internal Properties

    /// Stands in for the theme if there is none in the environment. Accessing any of its values is a programmer error.
    static let missing: Theme = Theme(name: "", content: ThemeContent(), isMissing: true)

    /// Whether this is ``missing``.
    let isMissing: Bool

    // MARK: - Private Properties

    /// All values set in this theme.
    private let content: ThemeContent

    // MARK: - Initilizer

    /// Create a new theme.
    ///
    /// - Parameters:
    ///   - name: The name of the themes.
    ///   - content: The ``ThemeColors``, ``ThemeFonts`` and ``ThemeTokenGroup``s of the theme. If a value is set more than once,
    ///   the last one is used.
    public init(name: String, @ThemeBuilder content: () -> ThemeContent) {
        self.init(name: name, content: content(), isMissing: false)
    }

    private init(name: String, content: ThemeContent, isMissing: Bool) {
        self.name = name
        self.content = content
        self.isMissing = isMissing
    }

    // MARK: - Accessing values

    /// The colors of the theme.
    public var colors: ColorValues {
        ColorValues(theme: self)
    }

    /// The fonts of the theme.
    public var fonts: FontValues {
        FontValues(theme: self)
    }

    /// The values of a custom token group.
    ///
    /// Add a property for each of your groups:
    ///
    /// ```swift
    /// extension Theme {
    ///     var spacing: GroupValues<ThemeSpacing> { self[ThemeSpacing.self] }
    /// }
    /// ```
    public subscript<Group: ThemeTokenGroup>(_: Group.Type) -> GroupValues<Group> {
        GroupValues(theme: self)
    }

    // MARK: - Changing values

    /// Create a copy of the theme with additional or changed values.
    ///
    /// Use it to add tokens at runtime, for example after downloading them:
    ///
    /// ```swift
    /// let spacings = try JSONDecoder().decode([String: CGFloat].self, from: data)
    ///
    /// themeManager.selectedTheme = themeManager.selectedTheme.adding {
    ///     ThemeSpacing(named: spacings)
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - content: The values to add. They replace existing values, all others stay the same.
    /// - Returns: A theme with the same name and the combined values.
    public func adding(@ThemeBuilder _ content: () -> ThemeContent) -> Theme {
        Theme(name: name, content: self.content.merging(content()), isMissing: isMissing)
    }

    /// Create a copy of the theme without the values of some tokens.
    ///
    /// ```swift
    /// theme.removing([\.small], from: ThemeSpacing.self)
    /// ```
    ///
    /// - Parameters:
    ///   - tokens: The tokens to remove. Tokens with a default value use it again.
    ///   - group: The group the tokens belong to.
    /// - Returns: A theme with the same name and the remaining values.
    public func removing<Group: ThemeTokenGroup>(
        _ tokens: Set<KeyPath<Group, ThemeToken<Group>>>,
        from _: Group.Type
    ) -> Theme {
        Theme(name: name, content: content.removing(Set(tokens.map(Group.token))), isMissing: isMissing)
    }

    /// Create a copy of the theme without the values of some tokens that are only known at runtime.
    ///
    /// ```swift
    /// theme.removing(named: ["hero"], from: ThemeSpacing.self)
    /// ```
    ///
    /// - Parameters:
    ///   - names: The names of the tokens to remove.
    ///   - group: The group the tokens belong to.
    /// - Returns: A theme with the same name and the remaining values.
    public func removing<Group: ThemeTokenGroup>(named names: Set<String>, from _: Group.Type) -> Theme {
        Theme(name: name, content: content.removing(Set(names.map { ThemeToken<Group>($0) })), isMissing: isMissing)
    }

    // MARK: - Internal Methods

    /// Get the value of a token. Returns nil if neither the theme nor the token define a value.
    func value<Group: ThemeTokenGroup>(for token: ThemeToken<Group>) -> Group.Value? {
        failIfMissing()
        return (content.groups[ObjectIdentifier(Group.self)] as? Group)?.values[token] ?? token.defaultValue
    }

    /// Get the color for a style. Returns nil if no matching color is found.
    func color(for style: ThemeColorStyle) -> ThemeColor? {
        failIfMissing()
        return content.colors[style]
    }

    /// Get the font for a text style.
    func font(for style: Font.TextStyle) -> Font {
        themeFont(for: style).font
    }

    /// Get a font for a text style that can be converted to platform fonts.
    func themeFont(for style: Font.TextStyle) -> ThemeFont {
        failIfMissing()
        return content.fonts[style] ?? FontMap.appleDefault[style] ?? .system(style)
    }

    private func failIfMissing() {
        guard isMissing else { return }
        fatalError(
            "No theme was attached to the environment but one of its values was requested.\nUse `withThemeManager(themeManager:)` on your scene or view. This is a programmer error."
        )
    }
}

// MARK: - Typealias
extension Theme {
    /// A mapping from ``ThemeColorStyle`` to ``ThemeColor``
    public typealias ColorMap = [ThemeColorStyle: ThemeColor]

    /// A mapping from ``/SwiftUI/Font/TextStyle`` to ``ThemeFont``
    public typealias FontMap = [Font.TextStyle: ThemeFont]
}

// MARK: - Hashable
extension Theme: Hashable {
    /// Two themes are equal if they have the same name and define the same values.
    public static func == (lhs: Theme, rhs: Theme) -> Bool {
        return lhs.id == rhs.id && lhs.content == rhs.content && lhs.isMissing == rhs.isMissing
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
