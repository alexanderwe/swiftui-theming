//
//  NestedThemesScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Uses different themes at the same time.
///
/// The theme is part of the environment. Set a different one on a view to change the theme of everything inside of it.
struct NestedThemesScreen: View {
    // MARK: - State Properties
    /// The theme that is used by the sheet only.
    @State private var sheetTheme: Theme = .midnight

    /// Whether the sheet is open.
    @State private var isSheetPresented: Bool = false

    // MARK: - Body
    var body: some View {
        ThemedForm(title: "Nested Themes") {
            Section("Views") {
                ForEach(Theme.all) { theme in
                    SampleCard(title: theme.name, subtitle: "Has its own theme")
                        .environment(\.theme, theme)
                        // The background of a row is a view, so the theme color has to be converted to a `Color`.
                        .listRowBackground(Color(theme.colors.background))
                }
            }

            Section {
                Picker("Theme of the sheet", selection: $sheetTheme) {
                    ForEach(Theme.all) { theme in
                        Text(theme.name).tag(theme)
                    }
                }
                Button("Open sheet") { isSheetPresented = true }
                    #if !os(tvOS)
                    .foregroundStyle(.themeColor(for: \.accent))
                    #endif
            } header: {
                Text("Sheet")
            } footer: {
                FooterText("A sheet uses the theme of the view that opens it, unless it gets its own.")
            }
        }
        .sheet(isPresented: $isSheetPresented) {
            SheetScreen()
                .environment(\.theme, sheetTheme)
        }
    }
}

// MARK: - SheetScreen
/// The content of the sheet.
///
/// It is a separate view, because a view cannot read an environment value that it sets on its own content.
private struct SheetScreen: View {
    // MARK: - Environment Properties
    /// The theme of the sheet, not the one of the app.
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    // MARK: - Body
    var body: some View {
        NavigationStack {
            ThemedForm(title: theme.name) {
                Text("This sheet has its own theme.")
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
        }
        #if !os(tvOS) // Focused controls always have a white background on tvOS.
        .tint(theme.colors.accent)
        #endif
        #if os(macOS)
        .frame(width: 360, height: 240)
        #endif
    }
}

#Preview(traits: .withTheme(.classic)) {
    NestedThemesScreen()
}
