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
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    #endif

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
            #if os(iOS)
            .foregroundStyle(screen == selectedScreen ? theme.colors.onAccent : theme.colors.primaryLabel)
            .listRowBackground(horizontalSizeClass == .compact ? Color(theme.colors.cardBackground) : nil)
            #endif
        }
        #if os(iOS)
        .scrollContentBackground(.hidden)
        .background(theme.colors.background)
        #endif
        .navigationTitle("Theming")
        .navigationSplitViewColumnWidth(min: 200, ideal: 240)
    }
}

#Preview(traits: .withThemeManager(ThemeManager(initialTheme: .classic))) {
    ContentView()
}
