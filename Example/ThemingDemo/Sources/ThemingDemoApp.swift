//
//  ThemingDemoApp.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

/// A sample app that shows every feature of the library on its own screen.
///
/// A good place to start reading:
/// - `ThemeTokens.swift` declares the colors, fonts and custom tokens of the app.
/// - `Themes.swift` lists the themes that set their values.
/// - ``Screen`` lists the screens that use them.
@main
struct ThemingDemoApp: App {
    // MARK: - State Properties
    /// Holds the selected theme. There is one instance for the whole app, so that all windows show the same theme.
    @State private var themeManager: ThemeManager

    /// Remembers the selected theme for the next launch. The name is sufficient, because the themes are part of the app.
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
        // Makes the theme and the theme manager available in the environment of all views.
        .withThemeManager(themeManager: themeManager)
        .onChange(of: themeManager.selectedTheme) { _, theme in
            selectedThemeName = theme.name
        }

        #if os(macOS)
        // Scenes do not share their environment, each one needs the theme manager.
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
