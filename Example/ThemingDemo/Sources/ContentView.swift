//
//  ContentView.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - State Properties
    #if os(macOS)
    @State private var selectedScreen: Screen? = .colors
    #else
    @State private var selectedScreen: Screen?
    #endif

    // MARK: - Body
    var body: some View {
        NavigationSplitView {
            sidebar
        } detail: {
            NavigationStack {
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
