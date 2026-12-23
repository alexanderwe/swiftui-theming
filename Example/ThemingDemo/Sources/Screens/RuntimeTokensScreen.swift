//
//  RuntimeTokensScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Adds and removes tokens while the app is running, for example because they come from a server.
///
/// Only the examples on this screen use the changed theme. To change the whole app, set `selectedTheme` of the ``ThemeManager``.
struct RuntimeTokensScreen: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    /// Whether the theme contains the color "promotion".
    @State private var isColorAdded: Bool = false

    /// Whether the theme does not contain the medium spacing.
    @State private var isSpacingRemoved: Bool = false

    /// The value of the color "promotion".
    @State private var color: Color = .orange

    // MARK: - Body
    var body: some View {
        ThemedForm(title: "Runtime Tokens") {
            Section {
                Toggle("Add the color \"promotion\"", isOn: $isColorAdded.animation())
                #if !os(tvOS)
                ColorPicker("Color", selection: $color)
                    .disabled(!isColorAdded)
                #endif
                CodeExample(code: "theme.colors[\"promotion\"]") {
                    // The app does not know if the color exists.
                    if let promotion = runtimeTheme.colors["promotion"] {
                        Label("Promotion", systemImage: "tag.fill")
                            .foregroundStyle(promotion)
                    } else {
                        Text("nil")
                    }
                }
            } header: {
                Text("Add")
            } footer: {
                FooterText("The app does not know this color, it is accessed by its name.")
            }

            Section {
                Toggle("Remove \"spacing.medium\"", isOn: $isSpacingRemoved.animation())
                CodeExample(code: "theme.spacing.medium") {
                    Text(runtimeTheme.spacing.medium, format: .number)
                }
            } header: {
                Text("Remove")
            } footer: {
                FooterText("The default value is used without the token. Classic always uses the default values.")
            }
        }
    }

    // MARK: - Theme
    /// The selected theme with the added and without the removed tokens.
    ///
    /// A theme is a value type. `adding` and `removing` return a changed copy.
    private var runtimeTheme: Theme {
        var theme = theme
        if isColorAdded {
            theme = theme.adding {
                // There is no property for this color, so it is identified by its name.
                ThemeColors(named: ["promotion": ThemeColor(lightColor: color, darkColor: color)])
            }
        }
        if isSpacingRemoved {
            theme = theme.removing([\.medium], from: ThemeSpacing.self)
        }
        return theme
    }
}

#Preview(traits: .withTheme(.forest)) {
    RuntimeTokensScreen()
}
