//
//  Theme+Forest.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

extension Theme {
    /// Calm and airy with a serif font, crisp corners and no shadows.
    ///
    /// Sets values for all groups, the built-in ones and the ones of the app.
    static func createForestTheme() -> Theme {
        Theme(name: "Forest") {
            ThemeColors([
                \.background: ThemeColor(
                    lightColor: Color(hex: 0xE6ECD8),
                    lightHighContrast: Color(hex: 0xD5DEC2),
                    darkColor: Color(hex: 0x101812),
                    darkHighContrast: Color(hex: 0x050A06)
                ),
                \.cardBackground: ThemeColor(
                    lightColor: Color(hex: 0xF9FAF0),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x1C271F),
                    darkHighContrast: Color(hex: 0x18221B)
                ),
                \.primaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x1B2A1F),
                    lightHighContrast: Color(hex: 0x0A140D),
                    darkColor: Color(hex: 0xE9F0E0),
                    darkHighContrast: Color(hex: 0xFFFFFF)
                ),
                \.secondaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x4F5E4D),
                    lightHighContrast: Color(hex: 0x2C3A2B),
                    darkColor: Color(hex: 0xA7B7A3),
                    darkHighContrast: Color(hex: 0xD3E0CF)
                ),
                \.accent: ThemeColor(
                    lightColor: Color(hex: 0x2C6239),
                    lightHighContrast: Color(hex: 0x14401F),
                    darkColor: Color(hex: 0x8FCB8D),
                    darkHighContrast: Color(hex: 0xBCEBBA)
                ),
                \.onAccent: ThemeColor(
                    lightColor: Color(hex: 0xF6FAEC),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x0F2012),
                    darkHighContrast: Color(hex: 0x000000)
                ),
            ])

            ThemeFonts { .system($0, design: .serif) }

            ThemeSpacing([\.small: 8, \.medium: 18])
            ThemeCornerRadius([\.card: 4])

            // There is no style for "no shadow", an invisible one has the same effect.
            ThemeShadow([\.card: .drop(color: .clear, radius: 0)])
        }
    }
}
