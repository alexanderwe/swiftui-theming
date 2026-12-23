//
//  ThemeTokenGroupMacroTests.swift
//  ThemingMacrosTests
//
//  Created by Weiß, Alexander on 23.12.26.
//

#if os(macOS)
import SwiftSyntaxMacrosGenericTestSupport
import Testing

struct ThemeTokenGroupMacroTests {
    @Test("The type of the values is the type of the tokens, the access level is the one of the struct")
    func group() {
        expectExpansion(
            """
            @ThemeTokenGroup
            public struct ThemeSpacing {
                @Theming.ThemeToken public var small: CGFloat
                var name: String { "Spacing" }
            }
            """,
            expandsTo: """
            public struct ThemeSpacing {
                @Theming.ThemeToken public var small: CGFloat
                var name: String { "Spacing" }

                public let values: ThemeValues<CGFloat>

                public init(values: ThemeValues<CGFloat>) {
                    self.values = values
                }
            }

            extension ThemeSpacing: ThemeTokenGroup {
            }
            """
        )
    }

    @Test("Values that are already declared are used")
    func declaredValues() {
        expectExpansion(
            """
            @ThemeTokenGroup
            struct ThemeAnimation {
                let values: ThemeValues<Double>
            }
            """,
            expandsTo: """
            struct ThemeAnimation {
                let values: ThemeValues<Double>

                init(values: ThemeValues<Double>) {
                    self.values = values
                }
            }

            extension ThemeAnimation: ThemeTokenGroup {
            }
            """
        )
    }

    @Test("All tokens need the same type")
    func differentTypes() {
        expectExpansion(
            """
            @ThemeTokenGroup
            struct ThemeSpacing {
                @Theming.ThemeToken var small: CGFloat
                @Theming.ThemeToken var accent: ThemeColor
            }
            """,
            expandsTo: """
            struct ThemeSpacing {
                @Theming.ThemeToken var small: CGFloat
                @Theming.ThemeToken var accent: ThemeColor

                let values: ThemeValues<CGFloat>

                init(values: ThemeValues<CGFloat>) {
                    self.values = values
                }
            }

            extension ThemeSpacing: ThemeTokenGroup {
            }
            """,
            error: DiagnosticSpec(
                message: "All tokens of a group need the same type, expected 'CGFloat'. Use a separate group for 'ThemeColor'",
                line: 4,
                column: 37
            )
        )
    }

    @Test("A group needs a token to know its type")
    func noTokens() {
        expectExpansion(
            "@ThemeTokenGroup struct ThemeSpacing {}",
            expandsTo: """
            struct ThemeSpacing {}

            extension ThemeSpacing: ThemeTokenGroup {
            }
            """,
            error: DiagnosticSpec(
                message: "'@ThemeTokenGroup' needs at least one '@ThemeToken' with an explicit type",
                line: 1,
                column: 1
            )
        )
    }

    @Test("Only structs can be groups")
    func otherTypes() {
        expectExpansion(
            "@ThemeTokenGroup final class ThemeSpacing {}",
            expandsTo: "final class ThemeSpacing {}",
            error: DiagnosticSpec(message: "'@ThemeTokenGroup' can only be attached to a struct", line: 1, column: 1)
        )
    }
}
#endif
