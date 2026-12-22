//
//  HomeScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

struct HomeScreen: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    @State private var isSheetPresented: Bool = false
    @State private var usesRuntimeTokens: Bool = false

    // MARK: - Body
    var body: some View {
        NavigationStack {
            List {
                Section("Color Theming") {
                    Text("Hello World")
                        .foregroundStyle(theme.colors.primaryLabel)
                }

                Section("Font Theming") {
                    Text("Hello World")
                        .font(theme.fonts.largeTitle)
                        .fontWeight(.bold)
                }

                Section("Token Theming") {
                    CardView()
                        .environment(\.theme, usesRuntimeTokens ? theme.withRuntimeTokens() : theme)

                    Toggle("Add tokens at runtime", isOn: $usesRuntimeTokens)
                }

                Section("\(PlatformCardView.frameworkName) Theming") {
                    PlatformCardView()
                        .frame(height: 80)
                }

                Section("Sheet theming") {
                    Button {
                        self.isSheetPresented.toggle()
                    } label: {
                        Text("Toggle Sheet to view theming in a sheet")
                    }
                   
                }
            }
            .sheet(isPresented: $isSheetPresented) {
                SheetScreen()
            }
            .navigationTitle("Home")
            #if os(iOS) || os(visionOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }
}

// MARK: - Card
/// Uses spacing and corner radius tokens with SwiftUI's own modifiers.
struct CardView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            Text("Card")
                .font(theme.fonts.largeTitle)
            Text("Spacing and corner radius are tokens")
                .font(theme.fonts.body)
            if let badge = theme.spacing["badge"] {
                Text("This token was added at runtime")
                    .font(theme.fonts.body)
                    .padding(badge)
                    .border(theme.colors.primaryLabel)
            }
        }
        .foregroundStyle(theme.colors.primaryLabel)
        .padding(.horizontal, theme.spacing.large)
        .padding(.vertical, theme.spacing.medium)
        .background(theme.colors.primaryGroupedBackground, in: .rect(cornerRadius: theme.cornerRadius.card))
    }
}

// MARK: - Runtime Tokens
extension Theme {
    /// Overrides a known token and adds a new one. The values could also be downloaded from a server.
    fileprivate func withRuntimeTokens() -> Theme {
        adding {
            ThemeSpacing(named: ["medium": 24, "badge": 12])
        }
    }
}

// MARK: - Sheet
/// Uses theme colors and fonts without reading the theme from the environment.
struct SheetScreen: View {
    var body: some View {
        VStack {
            Text("Sheet")
                .font(.themeFont(for: .largeTitle))
                .fontWeight(.bold)
                .foregroundStyle(.themeColor(for: \.primaryLabel))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .background(.themeColor(for: \.primaryGroupedBackground))
    }
}

#Preview("Default", traits: .withTheme(.default)) {
    HomeScreen()
}

#Preview("Custom", traits: .withTheme(.custom)) {
    HomeScreen()
}
