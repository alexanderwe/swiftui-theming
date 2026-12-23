//
//  Theme+Midnight.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

extension Theme {
    /// Compact and high in contrast with a condensed font, small spacings and no shadows.
    static func createMidnightTheme() -> Theme {
        Theme(name: "Midnight") {
            ThemeColors([
                \.background: ThemeColor(
                    lightColor: Color(hex: 0xECE8FA),
                    lightHighContrast: Color(hex: 0xE3DDF8),
                    darkColor: Color(hex: 0x130E2B),
                    darkHighContrast: Color(hex: 0x06031A)
                ),
                \.cardBackground: ThemeColor(
                    lightColor: Color(hex: 0xFBFAFF),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x221A48),
                    darkHighContrast: Color(hex: 0x1E1741)
                ),
                \.primaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x1B1440),
                    lightHighContrast: Color(hex: 0x0B0626),
                    darkColor: Color(hex: 0xF2EEFF),
                    darkHighContrast: Color(hex: 0xFFFFFF)
                ),
                \.secondaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x594F80),
                    lightHighContrast: Color(hex: 0x382E5E),
                    darkColor: Color(hex: 0xB4AADD),
                    darkHighContrast: Color(hex: 0xDCD5F7)
                ),
                \.accent: ThemeColor(
                    lightColor: Color(hex: 0x5B2FD6),
                    lightHighContrast: Color(hex: 0x3E16A8),
                    darkColor: Color(hex: 0xC8FF5A),
                    darkHighContrast: Color(hex: 0xE2FFA6)
                ),
                \.onAccent: ThemeColor(
                    lightColor: Color(hex: 0xFFFFFF),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x1A2408),
                    darkHighContrast: Color(hex: 0x000000)
                ),
            ])

            ThemeFonts { .system($0).width(.condensed) }

            ThemeSpacing([\.small: 4, \.medium: 12])

            ThemeCornerRadius([\.card: 12])

            // There is no style for "no shadow", an invisible one has the same effect.
            ThemeShadow([\.card: .drop(color: .clear, radius: 0)])
        }
    }
}
