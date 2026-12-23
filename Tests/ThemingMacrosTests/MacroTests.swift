//
//  MacroTests.swift
//  ThemingMacrosTests
//
//  Created by Weiß, Alexander on 23.12.26.
//

#if os(macOS)
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacroExpansion
import SwiftSyntaxMacros
import SwiftSyntaxMacrosGenericTestSupport
import Testing
@testable import ThemingMacros

/// Compares the result of a macro with the expected source code and error message.
func expectExpansion(
    _ source: String,
    expandsTo expected: String,
    error: DiagnosticSpec? = nil,
    sourceLocation: Testing.SourceLocation = #_sourceLocation
) {
    assertMacroExpansion(
        source,
        expandedSource: expected,
        diagnostics: error.map { [$0] } ?? [],
        macroSpecs: [
            "ThemeTokenGroup": MacroSpec(type: ThemeTokenGroupMacro.self, conformances: ["ThemeTokenGroup"]),
            "ThemeToken": MacroSpec(type: ThemeTokenMacro.self),
            "ThemeEntry": MacroSpec(type: ThemeEntryMacro.self),
        ],
        failureHandler: { failure in
            Issue.record("\(failure.message)", sourceLocation: sourceLocation)
        }
    )
}
#endif
