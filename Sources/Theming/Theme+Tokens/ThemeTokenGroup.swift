//
//  ThemeTokenGroup.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

// MARK: - ThemeTokenGroup

/// A group of design tokens of the same kind, for example all spacings.
///
/// Colors and fonts are the groups ``ThemeColors`` and ``ThemeFonts``. Use this protocol to theme anything else:
///
/// ```swift
/// struct ThemeSpacing: ThemeTokenGroup {
///     var values: [ThemeToken<ThemeSpacing>: CGFloat]
///
///     var small: Token { Token("small", default: 4) }
///     var medium: Token { Token("medium", default: 8) }
/// }
///
/// extension Theme {
///     var spacing: GroupValues<ThemeSpacing> { self[ThemeSpacing.self] }
/// }
/// ```
///
/// Set the values when you create a theme:
///
/// ```swift
/// Theme(name: "Default") {
///     ThemeSpacing([\.small: 6, \.medium: 12])
/// }
/// ```
///
/// And use them in your views:
///
/// ```swift
/// @Environment(\.theme) private var theme
///
/// var body: some View {
///     Text("Hello World")
///         .padding(theme.spacing.medium)
/// }
/// ```
///
/// A group can return a different type than the one it stores. Implement ``output(for:)`` to convert the values.
public protocol ThemeTokenGroup: Sendable {
    /// The type of the values in this group.
    associatedtype Value: Equatable & Sendable

    /// The type a theme returns for the tokens of this group. It is ``Value`` unless you implement ``output(for:)``.
    associatedtype Output = Value

    /// The type of the tokens in this group.
    typealias Token = ThemeToken<Self>

    /// The value of each token.
    var values: [ThemeToken<Self>: Value] { get }

    /// Create a group with a value for each token.
    init(values: [ThemeToken<Self>: Value])

    /// Convert a value of this group to the type a theme returns.
    ///
    /// Implement it if you want to store a different type than the one you use in your views. For example, a `Double` can be
    /// decoded from JSON, but an `Animation` cannot:
    ///
    /// ```swift
    /// struct ThemeAnimation: ThemeTokenGroup {
    ///     var values: [ThemeToken<ThemeAnimation>: Double]
    ///
    ///     var short: Token { Token("short", default: 0.2) }
    ///
    ///     static func output(for value: Double) -> Animation {
    ///         .easeInOut(duration: value)
    ///     }
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - value: The value set in the theme or the default value of the token.
    static func output(for value: Value) -> Output
}

// MARK: - Default output
extension ThemeTokenGroup where Output == Value {
    public static func output(for value: Value) -> Value {
        value
    }
}

// MARK: - Initializer
extension ThemeTokenGroup {
    /// Create a group with a value for each token.
    ///
    /// ```swift
    /// ThemeSpacing([\.small: 6, \.medium: 12])
    /// ```
    ///
    /// - Parameters:
    ///   - values: The value of each token. Tokens that are not part of it keep their value or use their default value.
    public init(_ values: [KeyPath<Self, ThemeToken<Self>>: Value]) {
        self.init(values: Dictionary(values.map { (Self.token($0.key), $0.value) }) { _, new in new })
    }

    /// Create a group with tokens that are only known at runtime, for example because they are downloaded.
    ///
    /// - Parameters:
    ///   - values: The value for each token name.
    public init(named values: [String: Value]) {
        self.init(values: Dictionary(uniqueKeysWithValues: values.map { (ThemeToken($0.key), $0.value) }))
    }
}

// MARK: - Internal access
extension ThemeTokenGroup {
    /// Get the token that is declared by a property of the group.
    static func token(_ keyPath: KeyPath<Self, ThemeToken<Self>>) -> ThemeToken<Self> {
        Self(values: [:])[keyPath: keyPath]
    }

    /// Combine two groups of the same type. If both define the same token, the value of `other` is used.
    func merging(_ other: any ThemeTokenGroup) -> any ThemeTokenGroup {
        guard let other = other as? Self else { return self }
        return Self(values: values.merging(other.values) { _, new in new })
    }

    func hasSameValues(as other: any ThemeTokenGroup) -> Bool {
        (other as? Self)?.values == values
    }
}

// MARK: - GroupValues

/// The values of a ``ThemeTokenGroup`` in a specific ``Theme``.
///
/// Tokens that are declared in code are available as properties, for example `theme.spacing.small`. Use a name to access tokens
/// that are only known at runtime, for example `theme.spacing["hero"]`.
@dynamicMemberLookup
public struct GroupValues<Group: ThemeTokenGroup> {
    let theme: Theme

    /// Get the value of a token that is declared as a property of the group.
    ///
    /// It is a programmer error if neither the theme nor the token define a value.
    public subscript(dynamicMember keyPath: KeyPath<Group, ThemeToken<Group>>) -> Group.Output {
        self[Group.token(keyPath)]
    }

    /// Get the value of a token.
    ///
    /// It is a programmer error if neither the theme nor the token define a value.
    public subscript(_ token: ThemeToken<Group>) -> Group.Output {
        Group.output(for: theme.requiredValue(for: token))
    }

    /// Get the value of a token that is only known at runtime.
    ///
    /// - Parameters:
    ///   - name: The name of the token.
    /// - Returns: The value set in the theme. Returns nil if there is none, even if a token with this name has a default value.
    public subscript(_ name: String) -> Group.Output? {
        theme.value(for: ThemeToken<Group>(name)).map(Group.output)
    }
}
