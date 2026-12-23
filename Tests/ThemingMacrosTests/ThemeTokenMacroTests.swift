//
//  ThemeTokenMacroTests.swift
//  ThemingMacrosTests
//
//  Created by Weiß, Alexander on 23.12.26.
//

#if os(macOS)
import SwiftSyntaxMacrosGenericTestSupport
import Testing

struct ThemeTokenMacroTests {
    @Test("The name and the default value are taken from the property")
    func token() {
        expectExpansion(
            "@ThemeToken public var small: CGFloat = 4",
            expandsTo: """
            public var small: CGFloat {
                get {
                    self[ThemeToken("small", default: 4)]
                }
                set {
                    self[ThemeToken("small", default: 4)] = newValue
                }
            }
            """
        )
    }

    @Test("The default value is optional and backticks are not part of the name")
    func requiredToken() {
        expectExpansion(
            "@ThemeToken var `default`: ThemeColor",
            expandsTo: """
            var `default`: ThemeColor {
                get {
                    self[ThemeToken("default")]
                }
                set {
                    self[ThemeToken("default")] = newValue
                }
            }
            """
        )
    }

    @Test("The name and the default value can be arguments")
    func arguments() {
        expectExpansion(
            #"@ThemeToken("short-animation", default: 0.2) var short: Animation"#,
            expandsTo: """
            var short: Animation {
                get {
                    self[ThemeToken("short-animation", default: 0.2)]
                }
                set {
                    self[ThemeToken("short-animation", default: 0.2)] = newValue
                }
            }
            """
        )
    }

    @Test(
        "Mistakes are explained",
        arguments: [
            ("let small: CGFloat = 4", "'@ThemeToken' can only be attached to a 'var' without a getter"),
            ("static var small: CGFloat = 4", "'@ThemeToken' can only be attached to a 'var' without a getter"),
            ("var small = 4", "'@ThemeToken' needs a property with an explicit type"),
        ]
    )
    func mistakes(property: String, message: String) {
        expectExpansion(
            "@ThemeToken \(property)",
            expandsTo: property,
            error: DiagnosticSpec(message: message, line: 1, column: 1)
        )
    }

    @Test("Only one default value is possible")
    func twoDefaultValues() {
        expectExpansion(
            "@ThemeToken(default: 4) var small: CGFloat = 4",
            expandsTo: "var small: CGFloat = 4",
            error: DiagnosticSpec(
                message: "'@ThemeToken' has two default values. Remove one of them",
                line: 1,
                column: 1
            )
        )
    }
}
#endif
