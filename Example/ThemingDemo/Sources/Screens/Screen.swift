//
//  Screen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI

/// The screens of the app. Each one shows one feature of the library.
///
/// The raw value is the title in the sidebar.
enum Screen: String, CaseIterable, Identifiable {
    case colors = "Colors"
    case fonts = "Fonts"
    case customTokens = "Custom Tokens"
    case runtimeTokens = "Runtime Tokens"
    case nestedThemes = "Nested Themes"
    #if os(macOS)
    /// Uses the theme in an AppKit view.
    case platformViews = "AppKit"
    #else
    /// Uses the theme in a UIKit view.
    case platformViews = "UIKit"
    #endif

    var id: Self { self }

    /// The name of the SF Symbol in the sidebar.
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

    /// The view of the screen.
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
