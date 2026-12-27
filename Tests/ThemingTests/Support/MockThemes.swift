//
//  MockThemes.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// MARK: - Mocked Themes
extension Color {
    static let mockRed: Color = Color(red: 1, green: 0, blue: 0)
    static let mockBlue: Color = Color(red: 0, green: 0, blue: 1)
}

extension ThemeColor {
    /// A theme color that can be created on every platform. There is no light mode on watchOS.
    static func mock(light: Color, dark: Color) -> ThemeColor {
        #if os(watchOS)
        ThemeColor(darkColor: dark, darkHighContrast: dark)
        #else
        ThemeColor(lightColor: light, darkColor: dark)
        #endif
    }
}

extension Theme {
    static let red: Theme = .mock(name: "Red", color: .mockRed, spacing: 4)
    static let blue: Theme = .mock(name: "Blue", color: .mockBlue, spacing: 10)

    static func mock(name: String, color: Color, spacing: CGFloat) -> Theme {
        Theme(name: name) {
            ThemeColors([\.primaryGroupedBackground: .mock(light: color, dark: color)])
            ThemeFonts([\.body: .custom("Courier", size: spacing * 2, relativeTo: .body)])
            ThemeSpacing([\.small: spacing, \.medium: spacing * 2])
        }
    }
}
