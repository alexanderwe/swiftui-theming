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
            #expect(isSame(.themeFont(for: \.body, in: view), .preferredFont(forTextStyle: .body)))
            view.theme = .red

            // Then
            #expect(NSFont.themeFont(for: \.body, in: view).familyName == "Courier")
            #expect(NSFont.themeFont(for: \.body, in: view).pointSize == 8)
            #expect(isSame(.themeFont(for: \.price, in: view), .preferredFont(forTextStyle: .title1)))
            #expect(isSame(.themeFont(for: \.price, in: NSView()), .preferredFont(forTextStyle: .title1)))
        }

        @Test("Calculated fonts are available as NSFont")
        func calculatedFont() {
            // Given
            let view = NSView()
            #expect(isSame(.themeFont(for: \.calculated, in: view), .preferredFont(forTextStyle: .body)))
            view.theme = .red

            // Then
            #expect(NSFont.themeFont(for: \.calculated, in: view).pointSize == 42)
        }

        // MARK: - Conversion
        @Test(
            "Text styles are the same fonts as in AppKit",
            arguments: [
                (Font.system(.largeTitle), NSFont.TextStyle.largeTitle),
                (.system(.headline), .headline),
                (.system(.body), .body),
                (.system(.caption2), .caption2),
            ]
        )
        func textStyle(swiftUI: Font, appKit: NSFont.TextStyle) {
            #expect(isSame(swiftUI.nsFont, .preferredFont(forTextStyle: appKit)))
        }

        @Test("The design and width of a font are kept", arguments: [NSFont.TextStyle.body, .caption2])
        func designAndWidth(textStyle: NSFont.TextStyle) throws {
            // Given
            let descriptor = NSFont.preferredFont(forTextStyle: textStyle).fontDescriptor
            let serifDescriptor = try #require(descriptor.withDesign(.serif))
            let serif = try #require(NSFont(descriptor: serifDescriptor, size: 0))
            let width: [NSFontDescriptor.TraitKey: Any] = [.width: Font.Width.condensed.value]
            let condensed = try #require(NSFont(descriptor: descriptor.addingAttributes([.traits: width]), size: 0))

            // Then
            let style: Font.TextStyle = textStyle == .body ? .body : .caption2
            #expect(isSame(Font.system(style, design: .serif).nsFont, serif))
            #expect(isSame(Font.system(style).width(.condensed).nsFont, condensed))
        }

        // MARK: - Helpers
        /// A font that SwiftUI converts is never equal to one of AppKit, even if they look the same.
        private func isSame(_ font: NSFont, _ other: NSFont) -> Bool {
            font.fontName == other.fontName && font.pointSize == other.pointSize
        }
    }
}
#endif
