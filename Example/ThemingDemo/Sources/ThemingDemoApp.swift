//
//  ThemingDemoApp.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

@main
struct ThemingDemoApp: App {
    // MARK: - State Properties
    @State private var themeManager: ThemeManager
    @AppStorage("selectedTheme") private var selectedThemeName: String = Theme.classic.name

    // MARK: - Initializer
    init() {
        // Start with the theme that was selected last.
        let name = UserDefaults.standard.string(forKey: "selectedTheme")
        let theme = Theme.all.first { $0.name == name } ?? .classic
        _themeManager = State(initialValue: ThemeManager(initialTheme: theme))
    }

    // MARK: - Body
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .withThemeManager(themeManager: themeManager)
        .onChange(of: themeManager.selectedTheme) { _, theme in
            selectedThemeName = theme.name
        }

        #if os(macOS)
        Settings {
            Form {
                ThemePicker()
            }
            .scenePadding()
            .frame(width: 320)
        }
        .withThemeManager(themeManager: themeManager)
        #endif
    }
}
