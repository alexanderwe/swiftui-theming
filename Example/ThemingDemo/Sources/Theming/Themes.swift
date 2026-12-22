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
    static let `default`: Theme = .createDefaultTheme()
    static let custom: Theme = .createCustomTheme()
}

// MARK: - Theme creation
extension Theme {
    private static func createDefaultTheme() -> Theme {
        Theme(name: "Default") {
            #if os(watchOS)
            ThemeColors([
                \.primaryLabel: ThemeColor(darkColor: .white, darkHighContrast: .white),
                \.primaryGroupedBackground: ThemeColor(darkColor: .black, darkHighContrast: .black),
            ])
            #else
            ThemeColors([
                \.primaryLabel: ThemeColor(lightColor: .primary, darkColor: .primary),
                \.primaryGroupedBackground: ThemeColor(lightColor: .gray, darkColor: .black),
            ])
            #endif

            // Fonts and spacings use their default values.
        }
    }

    private static func createCustomTheme() -> Theme {
        return Theme(name: "Custom") {
            #if os(watchOS)
            ThemeColors([
                \.primaryLabel: ThemeColor(darkColor: .red, darkHighContrast: .red),
                \.primaryGroupedBackground: ThemeColor(darkColor: .blue, darkHighContrast: .purple),
            ])
            #else
            ThemeColors([
                \.primaryLabel: ThemeColor(lightColor: .blue, darkColor: .red),
                \.primaryGroupedBackground: ThemeColor(lightColor: .red, darkColor: .blue),
            ])
            #endif

            ThemeFonts([
                .largeTitle: .custom("FuzzyBubbles-Regular", size: 34, relativeTo: .largeTitle),
                .body: .custom("FuzzyBubbles-Regular", size: 17, relativeTo: .body),
            ])

            ThemeSpacing([\.small: 8, \.medium: 16, \.large: 32])

            ThemeCornerRadius([\.card: 24])
        }
    }
}
