//
//  ContentView.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

/// Shows the list of all screens and the selected one.
///
/// The theme picker is part of the toolbar, so that the theme can be changed on every screen.
struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    #if os(macOS)
    /// The screen that is selected in the sidebar.
    @State private var selectedScreen: Screen? = .colors
    #else
    /// The screen that is selected in the sidebar.
    ///
    /// Nothing is selected at first. Otherwise, an iPhone would open the screen instead of the list.
    @State private var selectedScreen: Screen?
    #endif

    // MARK: - Body
    var body: some View {
        NavigationSplitView {
            sidebar
        } detail: {
            NavigationStack {
                // Larger devices like an iPad show the detail next to the list, even if nothing is selected yet.
                (selectedScreen ?? .colors).content
                    .toolbar {
                        ToolbarItem(placement: .primaryAction) {
                            ThemePicker()
                        }
                    }
            }
        }
        #if !os(tvOS) // Focused controls always have a white background on tvOS.
        .tint(theme.colors.accent)
        #endif
    }

    // MARK: - Sidebar
    private var sidebar: some View {
        List(Screen.allCases, selection: $selectedScreen) { screen in
            NavigationLink(value: screen) {
                Label(screen.rawValue, systemImage: screen.systemImage)
            }
        }
        .navigationTitle("Theming")
    }
}

#Preview(traits: .withThemeManager(ThemeManager(initialTheme: .classic))) {
    ContentView()
}
