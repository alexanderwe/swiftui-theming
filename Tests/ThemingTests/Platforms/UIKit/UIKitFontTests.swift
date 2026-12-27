//
//  UIKitFontTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import SwiftUI
import Testing
import UIKit
@testable import Theming

extension UIKitTests {
    @MainActor
    struct Fonts {
        @Test("Fonts that are not a text style are available as UIFont")
        func additionalFont() {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: .large)
            let courier = Font.custom("Courier", size: 20, relativeTo: .title)
            let themedTraits = traits.modifyingTraits { $0.theme = .red.adding { ThemeFonts([\.price: courier]) } }

            // Then
            let defaultFont = UIFont.themeFont(for: \.price, compatibleWith: traits)
            #expect(isSame(defaultFont, .preferredFont(forTextStyle: .title1, compatibleWith: traits)))
            #expect(UIFont.themeFont(for: \.price, compatibleWith: themedTraits).familyName == "Courier")
        }

        @Test("Colors can be resolved with traits that only contain some values")
        func incompleteTraits() {
            // Given
            let color = ThemeColor(lightColor: .mockRed, darkColor: .mockBlue)
            let theme = Theme(name: "Incomplete") { ThemeColors([\.primaryGroupedBackground: color]) }
            let traits = UITraitCollection { $0.theme = theme }
            let darkTraits = UITraitCollection {
                $0.theme = theme
                $0.userInterfaceStyle = .dark
            }

            // Then
            let themeColor = UIColor.themeColor(for: \.primaryGroupedBackground)
            #expect(themeColor.resolvedColor(with: traits) == UIColor(Color.mockRed))
            #expect(themeColor.resolvedColor(with: darkTraits) == UIColor(Color.mockBlue))
        }

        @Test("Calculated fonts and colors are available in UIKit")
        func calculatedProperties() {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: .large).modifyingTraits { $0.theme = .red }

            // Then
            #expect(UIFont.themeFont(for: \.calculated, compatibleWith: traits).pointSize == 42)
            #expect(UIColor.themeColor(for: \.calculated).resolvedColor(with: traits) == UIColor(Color.mockRed))
        }

        // MARK: - Conversion
        @Test(
            "Text styles are the same fonts as in UIKit",
            arguments: [
                (Font.system(.title), UIFont.TextStyle.title1),
                (.system(.headline), .headline),
                (.system(.body), .body),
                (.system(.caption2), .caption2),
            ],
            [UIContentSizeCategory.extraSmall, .large, .accessibilityExtraLarge]
        )
        func textStyle(style: (swiftUI: Font, uiKit: UIFont.TextStyle), size: UIContentSizeCategory) {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: size)
            let expected = UIFont.preferredFont(forTextStyle: style.uiKit, compatibleWith: traits)

            // Then
            #expect(isSame(style.swiftUI.uiFont(compatibleWith: traits), expected))
        }

        @Test(
            "Custom fonts scale with dynamic type",
            arguments: [UIContentSizeCategory.extraSmall, .large, .accessibilityExtraLarge]
        )
        func customFont(size: UIContentSizeCategory) throws {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: size)
            let courier = try #require(UIFont(name: "Courier", size: 17))
            let expected = UIFontMetrics(forTextStyle: .body).scaledFont(for: courier, compatibleWith: traits)

            // Then
            let font = Font.custom("Courier", size: 17, relativeTo: .body)
            #expect(isSame(font.uiFont(compatibleWith: traits), expected))
        }

        @Test("The design and width of a font are kept", arguments: [UIFont.TextStyle.body, .caption2])
        func designAndWidth(textStyle: UIFont.TextStyle) throws {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: .large)
            let descriptor = UIFont.preferredFont(forTextStyle: textStyle, compatibleWith: traits).fontDescriptor
            let serifDescriptor = try #require(descriptor.withDesign(.serif))
            let serif = UIFont(descriptor: serifDescriptor, size: 0)
            let width: [UIFontDescriptor.TraitKey: Any] = [.width: Font.Width.condensed.value]
            let condensed = UIFont(descriptor: descriptor.addingAttributes([.traits: width]), size: 0)

            // Then
            let style: Font.TextStyle = textStyle == .body ? .body : .caption2
            #expect(isSame(Font.system(style, design: .serif).uiFont(compatibleWith: traits), serif))
            #expect(isSame(Font.system(style).width(.condensed).uiFont(compatibleWith: traits), condensed))
        }

        @Test("Fonts are bolder if bold text is enabled")
        func boldText() {
            // Given
            let traits = UITraitCollection(preferredContentSizeCategory: .large)
            let boldTraits = traits.modifyingTraits { $0.legibilityWeight = .bold }

            // Then
            let font = Font.system(.body)
            #expect(textWidth(font.uiFont(compatibleWith: boldTraits)) > textWidth(font.uiFont(compatibleWith: traits)))
        }

        // MARK: - Helpers
        /// A font that SwiftUI converts is never equal to one of UIKit, even if they look the same.
        private func isSame(_ font: UIFont, _ other: UIFont) -> Bool {
            font.fontName == other.fontName && font.pointSize == other.pointSize
        }

        /// Bolder text is wider. The weight of the font itself does not contain the effect of bold text.
        private func textWidth(_ font: UIFont) -> CGFloat {
            NSAttributedString(string: "Hello World", attributes: [.font: font]).size().width
        }
    }
}
#endif
