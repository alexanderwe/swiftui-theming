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
