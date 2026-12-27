//
//  ThemeEntryMacro.swift
//  ThemingMacros
//
//  Created by Weiß, Alexander on 23.12.26.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

/// Makes a token group available as a property of a theme.
///
/// ```swift
/// @ThemeEntry var spacing: ThemeSpacing
///
/// // Expands to
/// var spacing: ThemeSpacing {
///     get { self[ThemeSpacing.self] }
/// }
/// ```
struct ThemeEntryMacro: AccessorMacro {
    static func expansion(
        of _: AttributeSyntax,
        providingAccessorsOf declaration: some DeclSyntaxProtocol,
        in _: some MacroExpansionContext
    ) throws -> [AccessorDeclSyntax] {
        let property = try MacroProperty(declaration, macro: "ThemeEntry")

        guard property.defaultValue == nil else {
            throw MacroExpansionErrorMessage(
                "'@ThemeEntry' does not support a default value. Add default values to the tokens of the group instead"
            )
        }

        return ["get { self[\(property.type).self] }"]
    }
}
