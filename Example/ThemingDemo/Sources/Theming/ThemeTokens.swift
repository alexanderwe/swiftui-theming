//
//  ThemeTokens.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming



// MARK: - Colors
extension ThemeColors {
    var primaryLabel: ThemeColorStyle { ThemeColorStyle(name: "primaryLabel") }
    var primaryGroupedBackground: ThemeColorStyle { ThemeColorStyle(name: "primaryGroupedBackground") }
}

// MARK: - Spacing
struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 4) }
    var medium: Token { Token("medium", default: 8) }
    var large: Token { Token("large", default: 16) }
}

// MARK: - Corner Radius
struct ThemeCornerRadius: ThemeTokenGroup {
    var values: [ThemeToken<ThemeCornerRadius>: CGFloat]

    var card: Token { Token("card", default: 8) }
}

// MARK: - Theme
extension Theme {
    var spacing: GroupValues<ThemeSpacing> { self[ThemeSpacing.self] }
    var cornerRadius: GroupValues<ThemeCornerRadius> { self[ThemeCornerRadius.self] }
}
