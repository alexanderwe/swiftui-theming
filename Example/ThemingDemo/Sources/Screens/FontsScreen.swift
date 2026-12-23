//
//  FontsScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows the fonts of the theme for all text styles.
struct FontsScreen: View {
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
                FontRow(name: "largeTitle", font: fonts.largeTitle)
                FontRow(name: "title", font: fonts.title)
                FontRow(name: "title2", font: fonts.title2)
                FontRow(name: "title3", font: fonts.title3)
                FontRow(name: "headline", font: fonts.headline)
                FontRow(name: "subheadline", font: fonts.subheadline)
                FontRow(name: "body", font: fonts.body)
                FontRow(name: "callout", font: fonts.callout)
                FontRow(name: "footnote", font: fonts.footnote)
                FontRow(name: "caption", font: fonts.caption)
                FontRow(name: "caption2", font: fonts.caption2)
            }
        }
    }

    // MARK: - Fonts
    private var fonts: ThemeFonts {
        usesFontFile ? theme.adding { ThemeFonts.fuzzyBubbles }.fonts : theme.fonts
    }
}

// MARK: - FontRow
private struct FontRow: View {
    let name: String
    let font: Font

    var body: some View {
        Text(name)
            .font(font)
            #if os(tvOS)
            .focusable() // Is required to scroll to the view.
            #endif
    }
}

// MARK: - Font File
extension ThemeFonts {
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
    FontsScreen()
}
