//
//  Theme+Midnight.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

extension Theme {
    /// Compact and high in contrast.
    static func createMidnightTheme() -> Theme {
        Theme(name: "Midnight") {
            ThemeColors([
                \.background: ThemeColor(lightColor: Color(hex: 0xECE8FA), darkColor: Color(hex: 0x130E2B)),
                \.cardBackground: ThemeColor(lightColor: Color(hex: 0xFBFAFF), darkColor: Color(hex: 0x221A48)),
                \.primaryLabel: ThemeColor(lightColor: Color(hex: 0x1B1440), darkColor: Color(hex: 0xF2EEFF)),
                \.secondaryLabel: ThemeColor(lightColor: Color(hex: 0x594F80), darkColor: Color(hex: 0xB4AADD)),
                \.accent: ThemeColor(lightColor: Color(hex: 0x5B2FD6), darkColor: Color(hex: 0xC8FF5A)),
                \.onAccent: ThemeColor(lightColor: Color(hex: 0xFFFFFF), darkColor: Color(hex: 0x1A2408)),
            ])

            ThemeFonts { .system($0).width(.condensed) }

            ThemeSpacing([\.small: 4, \.medium: 12])
            ThemeCornerRadius([\.card: 12])
            ThemeShadow([\.card: .drop(color: .clear, radius: 0)])
        }
    }
}
