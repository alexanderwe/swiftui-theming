//
//  ThemeTokenMacro.swift
//  ThemingMacros
//
//  Created by Weiß, Alexander on 23.12.26.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

/// Turns a property of a token group into a token.
///
/// ```swift
/// @ThemeToken var small: CGFloat = 4
///
/// // Expands to
/// var small: CGFloat {
///     get { self[ThemeToken("small", default: 4)] }
///     set { self[ThemeToken("small", default: 4)] = newValue }
/// }
/// ```
///
/// The setter is used to find the token that belongs to a key path.
struct ThemeTokenMacro: AccessorMacro {
    static func expansion(
        of node: AttributeSyntax,
        providingAccessorsOf declaration: some DeclSyntaxProtocol,
        in _: some MacroExpansionContext
    ) throws -> [AccessorDeclSyntax] {
        let property = try MacroProperty(declaration, macro: "ThemeToken")

        let arguments = node.arguments?.as(LabeledExprListSyntax.self)
        let nameArgument = arguments?.first { $0.label == nil }?.expression.trimmed
        let defaultArgument = arguments?.first { $0.label?.text == "default" }?.expression.trimmed

        guard property.defaultValue == nil || defaultArgument == nil else {
            throw MacroExpansionErrorMessage("'@ThemeToken' has two default values. Remove one of them")
        }

        let name = nameArgument ?? ExprSyntax(literal: property.name)
        let defaultValue = (property.defaultValue ?? defaultArgument).map { ", default: \($0)" } ?? ""
        let token = "ThemeToken(\(name)\(defaultValue))"

        return [
            "get { self[\(raw: token)] }",
            "set { self[\(raw: token)] = newValue }",
        ]
    }
}
