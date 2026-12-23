//
//  ThemeValues.swift
//  Theming
//
//  Created by Weiß, Alexander on 23.12.26.
//

// MARK: - ThemeValues

/// The values a ``ThemeTokenGroup`` stores for its tokens.
///
/// ``ThemeTokenGroup()`` adds them to your group. You only declare them yourself if a group stores a different type than the one
/// of its tokens, see ``ThemeTokenGroup/output(for:)``.
public struct ThemeValues<Value: Equatable & Sendable>: Sendable {
    /// Where the values come from. Determines what happens if a value is missing.
    enum Source: Sendable {
        /// The group was created on its own, for example to be added to a theme.
        case group
        case theme(name: String)
        /// There is no theme in the environment.
        case missingTheme
    }

    /// The value that is currently set with a key path. Needed because the setter of a token does not know the stored type.
    struct Assignment: Sendable {
        let value: Value
        /// The token that belongs to the key path. It is nil as long as the setter was not called.
        var token: (name: String, defaultValue: Value?)?
    }

    /// The value for each token name.
    var valuesByName: [String: Value] = [:]
    var source: Source = .group
    var assignment: Assignment?
}

// MARK: - Equatable
extension ThemeValues: Equatable {
    public static func == (lhs: ThemeValues, rhs: ThemeValues) -> Bool {
        lhs.valuesByName == rhs.valuesByName
    }
}
