//
//  FontsPage.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows the fonts of the theme for all text styles.
struct FontsPage: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    @State private var usesFontFile: Bool = false

    // MARK: - Body
    var body: some View {
        ThemedForm(title: "Fonts") {
            Section("Usage") {
                CodeExample(code: ".font(theme.fonts.headline)") {
                    Text("Font of the theme")
                        .font(theme.fonts.headline)
                }
                CodeExample(code: ".font(.themeFont(for: \\.headline))") {
                    Text("Without reading the theme")
                        .font(.themeFont(for: \.headline))
                }
                CodeExample(code: ".font(theme.fonts.code)") {
                    Text("Your own font")
                        .font(theme.fonts.code)
                }
            }

            Section {
                Toggle("Use Fuzzy Bubbles", isOn: $usesFontFile.animation())
            } header: {
                Text("Custom font file")
            } footer: {
                FooterText("Replaces only some of the text styles, the others stay the same.")
            }

            Section("Text styles") {
                ForEach(ThemeFonts([:]).textStyles, id: \.name) { token in
                    Text(token.name)
                        .font(.themeFont(for: token))
                        #if os(tvOS)
                        .focusable() // Is required to scroll to the view.
                        #endif
                }
            }
            .environment(\.theme, usesFontFile ? theme.adding { ThemeFonts.fuzzyBubbles } : theme)
        }
    }
}

// MARK: - Font File
extension ThemeFonts {
    /// The tokens of all text styles of Apple.
    fileprivate var textStyles: [Token] {
        [largeTitle, title, title2, title3, headline, subheadline, body, callout, footnote, caption, caption2]
    }

    fileprivate static var fuzzyBubbles: ThemeFonts {
        ThemeFonts([
            \.largeTitle: .custom("FuzzyBubbles-Bold", size: 34 * scale, relativeTo: .largeTitle),
            \.headline: .custom("FuzzyBubbles-Bold", size: 17 * scale, relativeTo: .headline),
            \.body: .custom("FuzzyBubbles-Regular", size: 17 * scale, relativeTo: .body),
            \.footnote: .custom("FuzzyBubbles-Regular", size: 13 * scale, relativeTo: .footnote),
        ])
    }

    /// Text on a TV is read from further away.
    private static var scale: CGFloat {
        #if os(tvOS)
        1.7
        #else
        1
        #endif
    }
}

#Preview(traits: .withTheme(.forest)) {
    FontsPage()
}
