//
//  ThemePicker.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Changes the theme of the whole app.
struct ThemePicker: View {
    // MARK: - Environment Properties
    @Environment(ThemeManager.self) private var themeManager

    // MARK: - Body
    var body: some View {
        @Bindable var themeManager = themeManager

        Picker("Theme", selection: $themeManager.selectedTheme.animation()) {
            ForEach(Theme.all) { theme in
                Text(theme.name).tag(theme)
            }
        }
        .pickerStyle(.menu)
    }
}
