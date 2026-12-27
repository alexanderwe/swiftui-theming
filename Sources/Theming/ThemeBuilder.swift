//
//  ThemeBuilder.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

// MARK: - ThemeContent

/// The values of a ``Theme``.
///
/// To share content between multiple themes, move it into a property or function annotated with ``ThemeBuilder``:
///
/// ```swift
/// extension Theme {
///     @ThemeBuilder
///     private static var brand: ThemeContent {
///         ThemeColors([\.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white)])
///         ThemeSpacing([\.small: 6])
///     }
///
///     static let compact: Theme = Theme(name: "Compact") {
///         brand
///         ThemeSpacing([\.medium: 6])
///     }
/// }
/// ```
public struct ThemeContent: Sendable {
    /// The colors, fonts and all custom groups, keyed by their type.
    var groups: [ObjectIdentifier: any ThemeTokenGroup] = [:]

    /// Combine two instances. If both define the same value, the one of `other` is used.
    func merging(_ other: ThemeContent) -> ThemeContent {
        ThemeContent(groups: groups.merging(other.groups) { current, new in current.merging(new) })
    }

    /// Get the group of a type. Returns nil if none of its values are set.
    func group<Group: ThemeTokenGroup>(_: Group.Type) -> Group? {
        groups[ObjectIdentifier(Group.self)] as? Group
    }

    /// Remove the values of the tokens with the given names.
    func removing<Group: ThemeTokenGroup>(_ names: Set<String>, from group: Group.Type) -> ThemeContent {
        guard let values = self.group(group)?.values.valuesByName.filter({ !names.contains($0.key) }) else { return self }

        var result = self
        result.groups[ObjectIdentifier(group)] = values.isEmpty ? nil : Group(named: values)
        return result
    }
}

// MARK: - Equatable
extension ThemeContent: Equatable {
    public static func == (lhs: ThemeContent, rhs: ThemeContent) -> Bool {
        lhs.groups.count == rhs.groups.count
            && lhs.groups.allSatisfy { key, group in rhs.groups[key].map(group.hasSameValues(as:)) ?? false }
    }
}

// MARK: - ThemeBuilder

/// Collects the ``ThemeColors``, ``ThemeFonts`` and custom ``ThemeTokenGroup``s of a ``Theme``.
///
/// Every kind can be used multiple times. If a value is set more than once, the last one is used.
@resultBuilder
public enum ThemeBuilder {
    public static func buildExpression<Group: ThemeTokenGroup>(_ group: Group) -> ThemeContent {
        ThemeContent(groups: [ObjectIdentifier(Group.self): group])
    }

    public static func buildExpression(_ content: ThemeContent) -> ThemeContent {
        content
    }

    public static func buildBlock(_ components: ThemeContent...) -> ThemeContent {
        components.reduce(ThemeContent()) { $0.merging($1) }
    }

    public static func buildOptional(_ component: ThemeContent?) -> ThemeContent {
        component ?? ThemeContent()
    }

    public static func buildEither(first component: ThemeContent) -> ThemeContent {
        component
    }

    public static func buildEither(second component: ThemeContent) -> ThemeContent {
        component
    }
}
