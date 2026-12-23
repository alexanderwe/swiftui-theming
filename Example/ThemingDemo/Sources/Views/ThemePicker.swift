//
//  ThemePicker.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Changes the theme of the whole app.
///
/// All views that use the theme update automatically if `selectedTheme` of the ``ThemeManager`` changes.
struct ThemePicker: View {
    // MARK: - Environment Properties
    /// Is available in every scene and view that uses `withThemeManager(themeManager:)`.
    @Environment(ThemeManager.self) private var themeManager

    // MARK: - Body
    var body: some View {
        // The environment provides no bindings, `@Bindable` creates the one for the picker.
        @Bindable var themeManager = themeManager

        // The animation blends the old theme into the new one.
        Picker("Theme", selection: $themeManager.selectedTheme.animation()) {
            ForEach(Theme.all) { theme in
                Text(theme.name).tag(theme)
            }
        }
        .pickerStyle(.menu)
    }
}
