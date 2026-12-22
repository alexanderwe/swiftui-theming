//
//  RuntimeTokensPage.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Adds and removes tokens while the app is running, for example because they come from a server.
struct RuntimeTokensPage: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    @State private var isColorAdded: Bool = false
    @State private var isSpacingRemoved: Bool = false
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
    private var runtimeTheme: Theme {
        var theme = theme
        if isColorAdded {
            theme = theme.adding {
                ThemeColors([ThemeColorStyle(name: "promotion"): ThemeColor(lightColor: color, darkColor: color)])
            }
        }
        if isSpacingRemoved {
            theme = theme.removing([\.medium], from: ThemeSpacing.self)
        }
        return theme
    }
}

#Preview(traits: .withTheme(.forest)) {
    RuntimeTokensPage()
}
