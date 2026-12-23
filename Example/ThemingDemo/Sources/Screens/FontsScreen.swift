//
//  FontsScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows the fonts of the theme for all text styles and how to use them.
///
/// It also shows how to use a font file. The files are part of `Resources/Fonts` and are registered in the `Info.plist`.
struct FontsScreen: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    /// Whether the list of text styles uses the font file.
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
                FooterText("A font file has no text styles, so the theme sets a font and size for each one.")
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
    /// The fonts for the list of text styles.
    ///
    /// `adding` returns a copy, the theme of the app stays the same.
    private var fonts: ThemeFonts {
        usesFontFile ? theme.adding { ThemeFonts.fuzzyBubbles }.fonts : theme.fonts
    }
}

// MARK: - FontRow
/// Shows the name of a text style in its own font.
private struct FontRow: View {
    /// The name of the text style.
    let name: String

    /// The font of the text style.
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
    /// The fonts of the font file for all text styles. The sizes are the default ones of Apple's text styles on iOS.
    ///
    /// Each name is the PostScript name of the font, which can be different from the name of the file. The fonts scale with
    /// dynamic type like the text style they are relative to.
    fileprivate static var fuzzyBubbles: ThemeFonts {
        ThemeFonts([
            \.largeTitle: .custom("FuzzyBubbles-Bold", size: 34 * scale, relativeTo: .largeTitle),
            \.title: .custom("FuzzyBubbles-Bold", size: 28 * scale, relativeTo: .title),
            \.title2: .custom("FuzzyBubbles-Bold", size: 22 * scale, relativeTo: .title2),
            \.title3: .custom("FuzzyBubbles-Bold", size: 20 * scale, relativeTo: .title3),
            \.headline: .custom("FuzzyBubbles-Bold", size: 17 * scale, relativeTo: .headline),
            \.subheadline: .custom("FuzzyBubbles-Regular", size: 15 * scale, relativeTo: .subheadline),
            \.body: .custom("FuzzyBubbles-Regular", size: 17 * scale, relativeTo: .body),
            \.callout: .custom("FuzzyBubbles-Regular", size: 16 * scale, relativeTo: .callout),
            \.footnote: .custom("FuzzyBubbles-Regular", size: 13 * scale, relativeTo: .footnote),
            \.caption: .custom("FuzzyBubbles-Regular", size: 12 * scale, relativeTo: .caption),
            \.caption2: .custom("FuzzyBubbles-Regular", size: 11 * scale, relativeTo: .caption2),
        ])
    }

    /// Increases the size on tvOS, because text on a TV is read from further away. The text styles of Apple do this on their own.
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
