//
//  ThemeTokenGroupMacro.swift
//  ThemingMacros
//
//  Created by Weiß, Alexander on 23.12.26.
//

import SwiftDiagnostics
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

/// Turns a struct into a token group.
///
/// ```swift
/// @ThemeTokenGroup
/// struct ThemeSpacing {
///     @ThemeToken var small: CGFloat = 4
///
///     // Adds
///     let values: ThemeValues<CGFloat>
///
///     init(values: ThemeValues<CGFloat>) {
///         self.values = values
///     }
/// }
///
/// // Adds
/// extension ThemeSpacing: ThemeTokenGroup {}
/// ```
///
/// The type of the values is the type of the tokens, unless the struct declares `values` itself.
struct ThemeTokenGroupMacro {}

// MARK: - Members
extension ThemeTokenGroupMacro: MemberMacro {
    static func expansion(
        of _: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo _: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        guard declaration.is(StructDeclSyntax.self) else {
            throw MacroExpansionErrorMessage("'@ThemeTokenGroup' can only be attached to a struct")
        }

        let variables = declaration.memberBlock.members.compactMap { $0.decl.as(VariableDeclSyntax.self) }
        let access = declaration.modifiers.first { ["public", "package"].contains($0.name.text) }.map { "\($0.name.text) " } ?? ""
        let declaredType = variables.first { $0.name == "values" }?.type?.trimmed

        guard let type = declaredType ?? valuesType(of: variables.filter(\.isToken), in: context) else {
            throw MacroExpansionErrorMessage("'@ThemeTokenGroup' needs at least one '@ThemeToken' with an explicit type")
        }

        var members: [DeclSyntax] = []
        if declaredType == nil {
            members.append("\(raw: access)let values: \(type)")
        }
        if !declaration.hasValuesInitializer {
            members.append(
                """
                \(raw: access)init(values: \(type)) {
                    self.values = values
                }
                """
            )
        }
        return members
    }

    /// Get the type of `values` from the tokens. Reports an error for every token with a different type.
    private static func valuesType(
        of tokens: [VariableDeclSyntax],
        in context: some MacroExpansionContext
    ) -> TypeSyntax? {
        guard let type = tokens.lazy.compactMap(\.type?.trimmed).first else { return nil }

        for token in tokens {
            guard let other = token.type, other.trimmedDescription != type.description else { continue }
            context.diagnose(
                Diagnostic(
                    node: other,
                    message: MacroExpansionErrorMessage(
                        "All tokens of a group need the same type, expected '\(type)'. Use a separate group for '\(other.trimmed)'"
                    )
                )
            )
        }
        return "ThemeValues<\(type)>"
    }
}

// MARK: - Conformance
extension ThemeTokenGroupMacro: ExtensionMacro {
    static func expansion(
        of _: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingExtensionsOf type: some TypeSyntaxProtocol,
        conformingTo protocols: [TypeSyntax],
        in _: some MacroExpansionContext
    ) throws -> [ExtensionDeclSyntax] {
        // The list is empty if the struct already conforms to the protocol.
        guard declaration.is(StructDeclSyntax.self), !protocols.isEmpty else { return [] }

        return try [ExtensionDeclSyntax("extension \(type.trimmed): ThemeTokenGroup {}")]
    }
}

// MARK: - Syntax Helper
extension VariableDeclSyntax {
    fileprivate var name: String? {
        bindings.first?.pattern.as(IdentifierPatternSyntax.self)?.identifier.text
    }

    fileprivate var type: TypeSyntax? {
        bindings.first?.typeAnnotation?.type
    }

    fileprivate var isToken: Bool {
        attributes.contains { attribute in
            let name = attribute.as(AttributeSyntax.self)?.attributeName.trimmedDescription
            return name == "ThemeToken" || name == "Theming.ThemeToken"
        }
    }
}

extension DeclGroupSyntax {
    fileprivate var hasValuesInitializer: Bool {
        memberBlock.members.contains { member in
            let parameters = member.decl.as(InitializerDeclSyntax.self)?.signature.parameterClause.parameters
            return parameters?.map(\.firstName.text) == ["values"]
        }
    }
}
