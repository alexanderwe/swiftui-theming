//
//  Theme+Classic.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

extension Theme {
    /// Clean and neutral.
    ///
    /// Only sets the colors, because they have no default values. Fonts, spacings, corner radii and the shadow use theirs.
    static func createClassicTheme() -> Theme {
        Theme(name: "Classic") {
            ThemeColors([
                \.background: ThemeColor(
                    lightColor: Color(hex: 0xF2F3F5),
                    lightHighContrast: Color(hex: 0xE4E7EC),
                    darkColor: Color(hex: 0x0D0E11),
                    darkHighContrast: Color(hex: 0x000000)
                ),
                \.cardBackground: ThemeColor(
                    lightColor: Color(hex: 0xFFFFFF),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x1B1D22),
                    darkHighContrast: Color(hex: 0x17191D)
                ),
                \.primaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x15171C),
                    lightHighContrast: Color(hex: 0x000000),
                    darkColor: Color(hex: 0xF3F4F6),
                    darkHighContrast: Color(hex: 0xFFFFFF)
                ),
                \.secondaryLabel: ThemeColor(
                    lightColor: Color(hex: 0x5A5F6A),
                    lightHighContrast: Color(hex: 0x2E323A),
                    darkColor: Color(hex: 0xA5AAB5),
                    darkHighContrast: Color(hex: 0xD8DBE2)
                ),
                \.accent: ThemeColor(
                    lightColor: Color(hex: 0x0B5CD6),
                    lightHighContrast: Color(hex: 0x003C94),
                    darkColor: Color(hex: 0x73AAFF),
                    darkHighContrast: Color(hex: 0xB5D2FF)
                ),
                \.onAccent: ThemeColor(
                    lightColor: Color(hex: 0xFFFFFF),
                    lightHighContrast: Color(hex: 0xFFFFFF),
                    darkColor: Color(hex: 0x0A1526),
                    darkHighContrast: Color(hex: 0x000000)
                ),
            ])
        }
    }
}
