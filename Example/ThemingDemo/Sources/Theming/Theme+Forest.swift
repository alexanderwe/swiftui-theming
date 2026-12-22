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
    static func createForestTheme() -> Theme {
        Theme(name: "Forest") {
            ThemeColors([
                \.background: ThemeColor(lightColor: Color(hex: 0xE6ECD8), darkColor: Color(hex: 0x101812)),
                \.cardBackground: ThemeColor(lightColor: Color(hex: 0xF9FAF0), darkColor: Color(hex: 0x1C271F)),
                \.primaryLabel: ThemeColor(lightColor: Color(hex: 0x1B2A1F), darkColor: Color(hex: 0xE9F0E0)),
                \.secondaryLabel: ThemeColor(lightColor: Color(hex: 0x4F5E4D), darkColor: Color(hex: 0xA7B7A3)),
                \.accent: ThemeColor(lightColor: Color(hex: 0x2C6239), darkColor: Color(hex: 0x8FCB8D)),
                \.onAccent: ThemeColor(lightColor: Color(hex: 0xF6FAEC), darkColor: Color(hex: 0x0F2012)),
            ])

            ThemeFonts { .system($0, design: .serif) }

            ThemeSpacing([\.small: 8, \.medium: 18])
            ThemeCornerRadius([\.card: 4])
            ThemeShadow([\.card: .drop(color: .clear, radius: 0)])
        }
    }
}
