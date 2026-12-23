//
//  ThemeTokenGroup.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

// MARK: - ThemeTokenGroup

/// A group of design tokens of the same kind, for example all spacings.
///
/// Colors and fonts are the groups ``ThemeColors`` and ``ThemeFonts``. Create your own groups to theme anything else:
///
/// ```swift
/// @ThemeTokenGroup
/// struct ThemeSpacing {
///     @ThemeToken var small: CGFloat = 4
///     @ThemeToken var medium: CGFloat = 8
/// }
///
/// extension Theme {
///     @ThemeEntry var spacing: ThemeSpacing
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
/// The macro ``ThemeTokenGroup()`` adds everything this protocol requires.
public protocol ThemeTokenGroup: Sendable {
    /// The type of the values a theme stores for this group.
    associatedtype Value: Equatable & Sendable

    /// The type of the tokens. It is ``Value`` unless you implement ``output(for:)``.
    associatedtype Output = Value

    /// A token of this group.
    typealias Token = ThemeToken<Self>

    /// The values of the tokens.
    var values: ThemeValues<Value> { get }

    /// Create a group with values for its tokens.
    init(values: ThemeValues<Value>)

    /// Convert a value a theme stores to the type of the tokens.
    ///
    /// Only implement it if you want to store a different type than the one you use in your views. For example, a `Double` can be
    /// decoded from JSON, but an `Animation` cannot. The macro cannot know the stored type in this case, so declare ``values``
    /// yourself and pass the default value to ``ThemeToken(_:default:)``:
    ///
    /// ```swift
    /// @ThemeTokenGroup
    /// struct ThemeAnimation {
    ///     // The type the theme stores.
    ///     let values: ThemeValues<Double>
    ///
    ///     // The type your views use. The default value has the stored type.
    ///     @ThemeToken(default: 0.2) var short: Animation
    ///
    ///     // Converts the stored type to the type your views use.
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
    public init(_ values: [WritableKeyPath<Self, Output>: Value]) {
        let group = values.reduce(Self(values: ThemeValues())) { $0.assigning($1.value, to: $1.key) }
        self.init(named: group.values.valuesByName)
    }

    /// Explains why a property cannot be set. It also makes Xcode suggest the tokens.
    @_disfavoredOverload
    @available(*, unavailable, message: "Only properties that are declared with '@ThemeToken' can be set")
    public init(_: [KeyPath<Self, Output>: Value]) {
        fatalError("Unavailable")
    }

    /// Create a group with tokens that are only known at runtime, for example because they are downloaded.
    ///
    /// - Parameters:
    ///   - values: The value for each token name.
    public init(named values: [String: Value]) {
        self.init(values: ThemeValues(valuesByName: values))
    }
}

// MARK: - Accessing values
extension ThemeTokenGroup {
    /// The value of a token.
    ///
    /// It is a programmer error if neither the theme nor the token define a value.
    public subscript(_ token: ThemeToken<Self>) -> Output {
        get {
            Self.output(for: value(for: token))
        }
        set {
            guard let value = newValue as? Value ?? values.assignment?.value else {
                fatalError(
                    "'\(token.name)' of '\(Self.self)' cannot be set to a '\(Output.self)'. Create the group with a '\(Value.self)' instead. This is a programmer error"
                )
            }
            var values = values
            values.valuesByName[token.name] = value
            values.assignment?.token = (token.name, token.defaultValue)
            self = Self(values: values)
        }
    }

    /// The value of a token that is only known at runtime.
    ///
    /// - Parameters:
    ///   - name: The name of the token.
    /// - Returns: The value set in the theme. Returns nil if there is none, even if a token with this name has a default value.
    public subscript(_ name: String) -> Output? {
        failIfThemeIsMissing()
        return values.valuesByName[name].map(Self.output)
    }

    /// The stored value of a token. It is a programmer error if neither the theme nor the token define a value.
    func value(for token: ThemeToken<Self>) -> Value {
        // Swift reads a property before it sets it with a key path.
        if let assignment = values.assignment { return assignment.value }

        failIfThemeIsMissing()

        guard let value = values.valuesByName[token.name] ?? token.defaultValue else {
            let location = if case let .theme(name) = values.source { " found in theme named '\(name)'" } else { "" }
            fatalError(
                "No value for token '\(token.name)' of '\(Self.self)'\(location). Please make sure that all themes cover all available tokens or add a default value to the token. This is a programmer error"
            )
        }
        return value
    }

    private func failIfThemeIsMissing() {
        guard case .missingTheme = values.source else { return }
        fatalError(
            "No theme was attached to the environment but one of its values was requested.\nUse `withThemeManager(themeManager:)` on your scene or view. This is a programmer error."
        )
    }
}

// MARK: - Internal access
extension ThemeTokenGroup {
    /// Get the token that is declared by a property of the group.
    ///
    /// - Parameters:
    ///   - keyPath: The property that declares the token.
    ///   - value: Any value. The token of a key path is only known after setting it.
    /// - Returns: The token. Returns nil if the property is not declared with `@ThemeToken`.
    static func token(_ keyPath: KeyPath<Self, Output>, settingItTo value: Value) -> ThemeToken<Self>? {
        guard let keyPath = keyPath as? WritableKeyPath<Self, Output> else { return nil }

        return Self(values: ThemeValues()).assigning(value, to: keyPath).values.assignment?.token.map {
            ThemeToken($0.name, default: $0.defaultValue)
        }
    }

    /// Set the value of a token.
    private func assigning(_ value: Value, to keyPath: WritableKeyPath<Self, Output>) -> Self {
        var values = values
        values.assignment = ThemeValues.Assignment(value: value)

        var group = Self(values: values)
        group[keyPath: keyPath] = Self.output(for: value)
        return group
    }

    /// Combine two groups of the same type. If both define the same token, the value of `other` is used.
    func merging(_ other: any ThemeTokenGroup) -> any ThemeTokenGroup {
        guard let other = other as? Self else { return self }
        return Self(named: values.valuesByName.merging(other.values.valuesByName) { _, new in new })
    }

    func hasSameValues(as other: any ThemeTokenGroup) -> Bool {
        (other as? Self)?.values == values
    }
}
