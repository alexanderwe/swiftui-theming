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
    /// - Note: Before version 26 of the operating systems, UIKit and AppKit use the system font instead, because they cannot
    /// convert a `Font`. Use `.custom(_:size:relativeTo:)` or `.system(_:)` of ``ThemeFont`` if this matters to you.
    ///
    /// - Parameters:
    ///   - font: Returns the font for a text style.
    init(_ font: (Font.TextStyle) -> Font) {
        self.init([
            \.largeTitle: ThemeFont(font(.largeTitle)),
            \.title: ThemeFont(font(.title)),
            \.title2: ThemeFont(font(.title2)),
            \.title3: ThemeFont(font(.title3)),
            \.headline: ThemeFont(font(.headline)),
            \.subheadline: ThemeFont(font(.subheadline)),
            \.body: ThemeFont(font(.body)),
            \.callout: ThemeFont(font(.callout)),
            \.footnote: ThemeFont(font(.footnote)),
            \.caption: ThemeFont(font(.caption)),
            \.caption2: ThemeFont(font(.caption2)),
        ])
    }
}
