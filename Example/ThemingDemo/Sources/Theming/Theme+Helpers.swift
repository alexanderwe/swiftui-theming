//
//  Theme+Helpers.swift
//  ThemingDemo
//
//  Created by Alexander Weiß on 23.12.26.
//

import SwiftUI
import Theming

extension ThemeFonts {
    /// Create the fonts for all text styles with a single closure, instead of listing each one of them.
    ///
    /// ```swift
    /// ThemeFonts { .system($0, design: .serif) }
    /// ```
    ///
    /// The extra large titles of visionOS are left out and use Apple's default font.
    ///
    /// - Parameters:
    ///   - font: Returns the font for a text style.
    init(_ font: (Font.TextStyle) -> Font) {
        self.init([
            \.largeTitle: font(.largeTitle),
            \.title: font(.title),
            \.title2: font(.title2),
            \.title3: font(.title3),
            \.headline: font(.headline),
            \.subheadline: font(.subheadline),
            \.body: font(.body),
            \.callout: font(.callout),
            \.footnote: font(.footnote),
            \.caption: font(.caption),
            \.caption2: font(.caption2),
        ])
    }
}
