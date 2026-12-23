//
//  Macros.swift
//  Theming
//
//  Created by Weiß, Alexander on 23.12.26.
//

// MARK: - ThemeTokenGroup

/// Turns a struct into a ``ThemeTokenGroup``, a group of design tokens of the same kind.
///
/// ```swift
/// @ThemeTokenGroup
/// struct ThemeSpacing {
///     @ThemeToken var small: CGFloat = 4
///     @ThemeToken var medium: CGFloat = 8
/// }
/// ```
///
/// All tokens of a group have the same type. Use ``ThemeEntry()`` to add the group to your themes.
///
/// - Note: If the group is part of a separate package or framework, add the protocol to the struct as well:
/// `public struct ThemeSpacing: ThemeTokenGroup`. Otherwise, Xcode does not suggest its tokens in your app.
@attached(member, names: named(values), named(init(values:)))
@attached(extension, conformances: ThemeTokenGroup)
public macro ThemeTokenGroup() = #externalMacro(module: "ThemingMacros", type: "ThemeTokenGroupMacro")

// MARK: - ThemeToken

/// Declares a token of a ``ThemeTokenGroup``, for example a small spacing.
///
/// ```swift
/// extension ThemeSpacing {
///     @ThemeToken var large: CGFloat = 16
/// }
/// ```
///
/// The value of the property is used by themes that do not set the token. Without it, every theme has to set the token.
///
/// The token has the name of the property. If you use names to load a theme, for example from JSON, renaming the property changes
/// the name as well. Use ``ThemeToken(_:)`` to keep it.
@attached(accessor)
public macro ThemeToken() = #externalMacro(module: "ThemingMacros", type: "ThemeTokenMacro")

/// Declares a token of a ``ThemeTokenGroup`` with a different name than the one of the property.
///
/// ```swift
/// extension ThemeColors {
///     @ThemeToken("primary-label") var primaryLabel: ThemeColor
/// }
///
/// ThemeColors(named: ["primary-label": ThemeColor(lightColor: .black, darkColor: .white)])
/// ```
///
/// - Parameters:
///   - name: The name that identifies the token in its group.
@attached(accessor)
public macro ThemeToken(_ name: String) = #externalMacro(module: "ThemingMacros", type: "ThemeTokenMacro")

/// Declares a token of a ``ThemeTokenGroup`` that stores a different type than the one of its tokens.
///
/// Only use it if the group implements ``ThemeTokenGroup/output(for:)``. The default value has the type the group stores, in this
/// case a `Double`. Swift does not allow it as the value of an `Animation` property:
///
/// ```swift
/// extension ThemeAnimation {
///     @ThemeToken(default: 0.2) var short: Animation
/// }
/// ```
///
/// - Parameters:
///   - name: The name that identifies the token in its group. It is the name of the property by default.
///   - defaultValue: The value used by themes that do not set the token.
@attached(accessor)
public macro ThemeToken<Value>(
    _ name: String? = nil,
    default defaultValue: Value
) = #externalMacro(module: "ThemingMacros", type: "ThemeTokenMacro")

// MARK: - ThemeEntry

/// Adds a ``ThemeTokenGroup`` to all themes.
///
/// ```swift
/// extension Theme {
///     @ThemeEntry var spacing: ThemeSpacing
/// }
/// ```
///
/// Use the property to access the values of a theme, for example `theme.spacing.small`.
@attached(accessor)
public macro ThemeEntry() = #externalMacro(module: "ThemingMacros", type: "ThemeEntryMacro")
