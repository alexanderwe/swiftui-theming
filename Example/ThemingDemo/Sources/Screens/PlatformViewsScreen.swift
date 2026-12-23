//
//  PlatformViewsScreen.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows the same card in SwiftUI and in UIKit or AppKit.
///
/// The interesting part is in `PlatformCardView.swift`, which passes the theme on.
struct PlatformViewsScreen: View {
    // MARK: - Body
    var body: some View {
        ThemedForm(title: Screen.platformViews.rawValue) {
            Section {
                SampleCard(title: "SwiftUI", subtitle: "A VStack, drawn with the modifiers of SwiftUI")
                PlatformCardView()
            } footer: {
                FooterText("Select a different theme, both cards change.")
            }
            .listRowBackground(Color.clear)

            Section("Usage") {
                #if os(macOS)
                CodeExample(code: "nsView.theme = context.environment.theme") {
                    Text("Pass the theme to a view")
                }
                CodeExample(code: "NSColor.themeColor(for: \\.accent, in: view)") {
                    Text("Use a color")
                }
                CodeExample(code: "NSFont.themeFont(for: \\.headline, in: view)") {
                    Text("Use a font")
                }
                #else
                CodeExample(code: "uiView.traitOverrides.theme = context.environment.theme") {
                    Text("Pass the theme to a view")
                }
                CodeExample(code: "UIColor.themeColor(for: \\.accent)") {
                    Text("Use a color")
                }
                CodeExample(code: "UIFont.themeFont(for: \\.headline)") {
                    Text("Use a font")
                }
                #endif
            }
        }
    }
}

#Preview(traits: .withTheme(.midnight)) {
    PlatformViewsScreen()
}
