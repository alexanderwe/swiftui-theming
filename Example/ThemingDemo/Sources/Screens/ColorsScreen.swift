//
//  ColorsScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows the colors of the theme and how to use them.
///
/// A ``ThemeColor`` is a shape style. It works with every modifier that accepts one and adapts to light and dark mode.
struct ColorsScreen: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        ThemedForm(title: "Colors") {
            Section("Usage") {
                CodeExample(code: ".foregroundStyle(theme.colors.accent)") {
                    Label("Foreground", systemImage: "paintbrush")
                        .foregroundStyle(theme.colors.accent)
                }
                CodeExample(code: ".background(theme.colors.accent, in: .capsule)") {
                    Text("Background")
                        .foregroundStyle(theme.colors.onAccent)
                        .padding(.horizontal, theme.spacing.medium)
                        .padding(.vertical, theme.spacing.small)
                        .background(theme.colors.accent, in: .capsule)
                }
                CodeExample(code: ".tint(theme.colors.accent)") {
                    ProgressView(value: 0.6)
                        .tint(theme.colors.accent)
                }
                CodeExample(code: ".foregroundStyle(.themeColor(for: \\.accent))") {
                    Label("Without reading the theme", systemImage: "text.cursor")
                        .foregroundStyle(.themeColor(for: \.accent))
                }
            }

            Section {
                // The header of the table. The symbols are in the same order as the colors of a `ColorRow`.
                LabeledContent("Token") {
                    HStack {
                        ForEach(["sun.max", "sun.max.fill", "moon", "moon.fill"], id: \.self) { image in
                            Image(systemName: image)
                                .frame(width: 24)
                        }
                    }
                }
                .accessibilityHidden(true)

                ColorRow(name: "background", color: theme.colors.background)
                ColorRow(name: "cardBackground", color: theme.colors.cardBackground)
                ColorRow(name: "primaryLabel", color: theme.colors.primaryLabel)
                ColorRow(name: "secondaryLabel", color: theme.colors.secondaryLabel)
                ColorRow(name: "accent", color: theme.colors.accent)
                ColorRow(name: "onAccent", color: theme.colors.onAccent)
            } header: {
                Text("Light and dark mode")
            } footer: {
                FooterText("The filled symbols show the colors for the system setting Increase Contrast. They are optional.")
            }
        }
    }
}

// MARK: - ColorRow
/// Shows the variations of a color for light and dark mode, each with standard and increased contrast.
///
/// This is only needed to show them side by side. SwiftUI selects the matching one if the color is used in a view.
private struct ColorRow: View {
    /// The name of the token.
    let name: String

    /// The color of the current theme.
    let color: ThemeColor

    var body: some View {
        LabeledContent(name) {
            HStack {
                // The colors for increased contrast are optional. Without them, the library uses the standard ones as well.
                swatch(color.lightColor)
                swatch(color.lightHighContrast ?? color.lightColor)
                swatch(color.darkColor)
                swatch(color.darkHighContrast ?? color.darkColor)
            }
        }
        #if os(tvOS)
        .focusable() // Is required to scroll to the view.
        #endif
    }

    /// A circle with a single variation. The border keeps it visible if it has the same color as the background.
    private func swatch(_ color: Color) -> some View {
        Circle()
            .fill(color)
            .strokeBorder(.gray.opacity(0.5))
            .frame(width: 24, height: 24)
    }
}

// MARK: - Previews
#Preview(traits: .withTheme(.classic)) {
    ColorsScreen()
}
