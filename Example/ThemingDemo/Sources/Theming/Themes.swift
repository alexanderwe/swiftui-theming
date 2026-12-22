//
//  Themes.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 28.12.24.
//

import SwiftUI
import Theming

// MARK: - Available Themes
extension Theme {
    static let classic: Theme = .createClassicTheme()
    static let forest: Theme = .createForestTheme()
    static let midnight: Theme = .createMidnightTheme()

    static let all: [Theme] = [.classic, .forest, .midnight]
}

// MARK: - Helper
extension ThemeFonts {
    /// Creates a font for every text style of Apple.
    init(_ font: (Font.TextStyle) -> Font) {
        self.init(Dictionary(uniqueKeysWithValues: Font.TextStyle.allCases.map { ($0, ThemeFont(font($0))) }))
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
