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
            let courier = ThemeFont.custom("Courier", size: 20, relativeTo: .title)
            let themedTraits = traits.modifyingTraits { $0.theme = .red.adding { ThemeFonts([\.price: courier]) } }

            // Then
            #expect(
                UIFont.themeFont(for: \.price, compatibleWith: traits)
                    == .preferredFont(forTextStyle: .title1, compatibleWith: traits)
            )
            #expect(UIFont.themeFont(for: \.price, compatibleWith: themedTraits).familyName == "Courier")
        }

        @available(iOS 26, tvOS 26, visionOS 26, *)
        @Test(
            "UIKit uses the same font as SwiftUI",
            arguments: [
                ThemeFont.system(.largeTitle),
                .system(.body),
                .custom("Courier", size: 17, relativeTo: .body),
                ThemeFont(.system(size: 21, weight: .bold)),
            ],
            [(DynamicTypeSize.large, UIContentSizeCategory.large), (.accessibility3, .accessibilityExtraLarge)]
        )
        func platformFont(themeFont: ThemeFont, size: (swiftUI: DynamicTypeSize, uiKit: UIContentSizeCategory)) {
            // Given
            var environment = EnvironmentValues()
            environment.dynamicTypeSize = size.swiftUI
            let expected = themeFont.font.resolve(in: environment.fontResolutionContext).ctFont as UIFont

            // When
            let font = themeFont.uiFont(
                for: .body,
                compatibleWith: UITraitCollection(preferredContentSizeCategory: size.uiKit)
            )

            // Then
            #expect(font.pointSize == expected.pointSize)
            #expect(font.fontName == expected.fontName)
        }
    }
}
#endif
