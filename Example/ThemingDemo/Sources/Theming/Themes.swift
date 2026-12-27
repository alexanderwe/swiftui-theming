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
    /// The theme that is used until a different one is selected, see `Theme+Classic.swift`.
    static let classic: Theme = .createClassicTheme()

    /// See `Theme+Forest.swift`.
    static let forest: Theme = .createForestTheme()

    /// See `Theme+Midnight.swift`.
    static let midnight: Theme = .createMidnightTheme()

    /// All themes that can be selected in the app. Add your own theme here to try it out.
    static let all: [Theme] = [.classic, .forest, .midnight]
}
