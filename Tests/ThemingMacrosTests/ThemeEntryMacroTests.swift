//
//  ThemeEntryMacroTests.swift
//  ThemingMacrosTests
//
//  Created by Weiß, Alexander on 23.12.26.
//

#if os(macOS)
import SwiftSyntaxMacrosGenericTestSupport
import Testing

struct ThemeEntryMacroTests {
    @Test("The property returns the group of the theme")
    func entry() {
        expectExpansion(
            "@ThemeEntry public var spacing: ThemeSpacing",
            expandsTo: """
            public var spacing: ThemeSpacing {
                get {
                    self[ThemeSpacing.self]
                }
            }
            """
        )
    }

    @Test("A default value is not possible")
    func defaultValue() {
        expectExpansion(
            "@ThemeEntry var spacing: ThemeSpacing = ThemeSpacing([:])",
            expandsTo: "var spacing: ThemeSpacing = ThemeSpacing([:])",
            error: DiagnosticSpec(
                message: "'@ThemeEntry' does not support a default value. Add default values to the tokens of the group instead",
                line: 1,
                column: 1
            )
        )
    }
}
#endif
