//
//  AppKitFontTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import SwiftUI
import Testing
@testable import Theming

extension AppKitTests {
    @MainActor
    struct Fonts {
        @Test("Fonts of the theme are available as NSFont")
        func platformFont() {
            // Given
            let view = NSView()
            #expect(NSFont.themeFont(for: \.body, in: view) == .preferredFont(forTextStyle: .body))
            view.theme = .red

            // Then
            #expect(NSFont.themeFont(for: \.body, in: view).familyName == "Courier")
            #expect(NSFont.themeFont(for: \.body, in: view).pointSize == 8)
            #expect(NSFont.themeFont(for: \.price, in: view) == .preferredFont(forTextStyle: .title1))
            #expect(NSFont.themeFont(for: \.price, in: NSView()) == .preferredFont(forTextStyle: .title1))
            #expect(ThemeFont.system(.largeTitle).nsFont(for: .body) == .preferredFont(forTextStyle: .largeTitle))
        }

        @available(macOS 26, *)
        @Test("Calculated fonts are available as NSFont")
        func calculatedFont() {
            // Given
            let view = NSView()
            #expect(NSFont.themeFont(for: \.calculated, in: view) == .preferredFont(forTextStyle: .body))
            view.theme = .red

            // Then
            #expect(NSFont.themeFont(for: \.calculated, in: view).pointSize == 42)
        }
    }
}
#endif
