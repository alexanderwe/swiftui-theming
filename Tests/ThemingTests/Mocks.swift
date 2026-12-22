//
//  Mocks.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 03.01.25.
//

import SwiftUI
import Theming

// MARK: - Mocked Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
    static let custom: Theme = .createCustomTheme()
}

// MARK: - Theme creation
extension Theme {
    private static func createDefaultTheme() -> Theme {
        Theme(name: "Default") {
            #if os(watchOS)
            ThemeColors([\.primaryGroupedBackground: ThemeColor(darkColor: .black, darkHighContrast: .black)])
            #else
            ThemeColors([\.primaryGroupedBackground: ThemeColor(lightColor: .gray, darkColor: .black)])
            #endif
        }
    }

    private static func createCustomTheme() -> Theme {
        Theme(name: "Custom") {
            #if os(watchOS)
            ThemeColors([\.primaryGroupedBackground: ThemeColor(darkColor: .blue, darkHighContrast: .purple)])
            #else
            ThemeColors([\.primaryGroupedBackground: ThemeColor(lightColor: .red, darkColor: .blue)])
            #endif
        }
    }
}
