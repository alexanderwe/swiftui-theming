//
//  Screen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI

/// Every screen shows one feature of the library.
enum Screen: String, CaseIterable, Identifiable {
    case colors = "Colors"
    case fonts = "Fonts"
    case customTokens = "Custom Tokens"
    case runtimeTokens = "Runtime Tokens"
    case nestedThemes = "Nested Themes"
    #if os(macOS)
    case platformViews = "AppKit"
    #else
    case platformViews = "UIKit"
    #endif

    var id: Self { self }

    var systemImage: String {
        switch self {
        case .colors: "paintpalette"
        case .fonts: "textformat"
        case .customTokens: "ruler"
        case .runtimeTokens: "plus.circle"
        case .nestedThemes: "square.on.square"
        case .platformViews: "macwindow"
        }
    }

    @MainActor @ViewBuilder var content: some View {
        switch self {
        case .colors: ColorsScreen()
        case .fonts: FontsScreen()
        case .customTokens: CustomTokensScreen()
        case .runtimeTokens: RuntimeTokensScreen()
        case .nestedThemes: NestedThemesScreen()
        case .platformViews: PlatformViewsScreen()
        }
    }
}
