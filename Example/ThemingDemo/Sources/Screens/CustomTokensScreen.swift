//
//  CustomTokensScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Changes the custom tokens which are defined in `ThemeTokens.swift`.
struct CustomTokensScreen: View {
    enum Shadow: String, CaseIterable {
        case theme = "Theme"
        case none = "None"
        case hard = "Hard"
    }

    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    @State private var spacing: CGFloat?
    @State private var cornerRadius: CGFloat?
    @State private var shadow: Shadow = .theme

    // MARK: - Body
    var body: some View {
        ThemedForm(title: "Custom Tokens") {
            Section {
                SampleCard(title: "Card", subtitle: "Spacing, corner radius and shadow are part of the theme")
                    .environment(\.theme, customizedTheme)
                    .listRowBackground(Color.clear)
            }

            Section("Change the tokens") {
                TokenSlider(
                    name: "spacing.medium",
                    value: $spacing,
                    defaultValue: theme.spacing.medium,
                    range: 4 ... 40
                )
                TokenSlider(
                    name: "cornerRadius.card",
                    value: $cornerRadius,
                    defaultValue: theme.cornerRadius.card,
                    range: 0 ... 40
                )
                Picker("shadow.card", selection: $shadow.animation()) {
                    ForEach(Shadow.allCases, id: \.self) { shadow in
                        Text(shadow.rawValue)
                    }
                }
                Button("Reset") {
                    withAnimation {
                        spacing = nil
                        cornerRadius = nil
                        shadow = .theme
                    }
                }
                #if !os(tvOS)
                .foregroundStyle(theme.colors.accent)
                #endif
            }

            Section("Usage") {
                CodeExample(code: ".padding(theme.spacing.medium)") {
                    Text("Works with the modifiers of SwiftUI")
                }
            }
        }
    }

    // MARK: - Theme
    private var customizedTheme: Theme {
        theme.adding {
            if let spacing {
                ThemeSpacing([\.medium: spacing])
            }
            if let cornerRadius {
                ThemeCornerRadius([\.card: cornerRadius])
            }
            switch shadow {
            case .theme: ThemeShadow([:])
            case .none: ThemeShadow([\.card: .drop(color: .clear, radius: 0)])
            case .hard: ThemeShadow([\.card: .drop(color: .black.opacity(0.4), radius: 0, y: 6)])
            }
        }
    }
}

#Preview(traits: .withTheme(.classic)) {
    CustomTokensScreen()
}
