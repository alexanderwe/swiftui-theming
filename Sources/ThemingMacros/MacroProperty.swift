//
//  MacroProperty.swift
//  ThemingMacros
//
//  Created by Weiß, Alexander on 23.12.26.
//

import SwiftDiagnostics
import SwiftSyntax
import SwiftSyntaxMacros

/// The property a macro is attached to.
struct MacroProperty {
    let name: String
    let type: TypeSyntax
    let defaultValue: ExprSyntax?

    /// - Parameters:
    ///   - declaration: The declaration the macro is attached to.
    ///   - macro: The name of the macro, used in error messages.
    init(_ declaration: some DeclSyntaxProtocol, macro: String) throws {
        guard let variable = declaration.as(VariableDeclSyntax.self),
              variable.bindingSpecifier.tokenKind == .keyword(.var),
              !variable.modifiers.contains(where: { ["static", "class", "lazy"].contains($0.name.text) }),
              let binding = variable.bindings.first,
              binding.accessorBlock == nil,
              let identifier = binding.pattern.as(IdentifierPatternSyntax.self)?.identifier
        else {
            throw MacroExpansionErrorMessage("'@\(macro)' can only be attached to a 'var' without a getter")
        }

        guard let type = binding.typeAnnotation?.type else {
            throw MacroExpansionErrorMessage("'@\(macro)' needs a property with an explicit type")
        }

        self.name = identifier.text.filter { $0 != "`" }
        self.type = type.trimmed
        self.defaultValue = binding.initializer?.value.trimmed
    }
}
