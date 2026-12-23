//
//  ThemeToken.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

// MARK: - ThemeToken

/// A single design token, for example a small spacing.
///
/// The macro ``ThemeToken()`` creates it for a property of a ``ThemeTokenGroup``. Create it yourself if a token is not declared
/// as
/// a property, but should have a default value:
///
/// ```swift
/// let hero = ThemeSpacing.Token("hero", default: 40)
///
/// theme.spacing[hero]
/// ```
///
/// - Important: Two tokens with the same name in the same group are the same token.
public struct ThemeToken<Group: ThemeTokenGroup>: Sendable {
    /// The name that identifies the token in its group.
    public let name: String

    /// The value used by themes that do not define a value for this token.
    public let defaultValue: Group.Value?

    // MARK: - Initializer

    /// Create a new token.
    ///
    /// - Parameters:
    ///   - name: The name that identifies the token in its group.
    ///   - defaultValue: The value used by themes that do not define a value for this token. Without a default value, every theme
    ///   has to define one.
    public init(_ name: String, default defaultValue: Group.Value? = nil) {
        self.name = name
        self.defaultValue = defaultValue
    }
}

// MARK: - Hashable
extension ThemeToken: Hashable {
    public static func == (lhs: ThemeToken, rhs: ThemeToken) -> Bool {
        lhs.name == rhs.name
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(name)
    }
}
