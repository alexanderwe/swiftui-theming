//
//  ThemeFonts.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

public import SwiftUI

// MARK: - ThemeFonts

/// The fonts of a ``Theme``.
///
/// There is a token for each of Apple's text styles. The ones you leave out use Apple's default font:
///
/// ```swift
/// Theme(name: "Default") {
///     ThemeFonts([
///         \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
///     ])
/// }
/// ```
///
/// Declare additional fonts in an extension:
///
/// ```swift
/// extension ThemeFonts {
///     var price: Token { Token("price", default: .system(.title)) }
/// }
/// ```
///
/// A theme stores each font as ``ThemeFont``, so that it can be used in UIKit and AppKit, and returns it as `Font`.
public struct ThemeFonts: ThemeTokenGroup {
    public let values: [ThemeToken<ThemeFonts>: ThemeFont]

    public init(values: [ThemeToken<ThemeFonts>: ThemeFont]) {
        self.values = values
    }

    public static func output(for value: ThemeFont) -> Font {
        value.font
    }
}

// MARK: - Text styles
extension ThemeFonts {
    public var largeTitle: Token { Token("largeTitle", default: .system(.largeTitle)) }
    public var title: Token { Token("title", default: .system(.title)) }
    public var title2: Token { Token("title2", default: .system(.title2)) }
    public var title3: Token { Token("title3", default: .system(.title3)) }
    public var headline: Token { Token("headline", default: .system(.headline)) }
    public var subheadline: Token { Token("subheadline", default: .system(.subheadline)) }
    public var body: Token { Token("body", default: .system(.body)) }
    public var callout: Token { Token("callout", default: .system(.callout)) }
    public var footnote: Token { Token("footnote", default: .system(.footnote)) }
    public var caption: Token { Token("caption", default: .system(.caption)) }
    public var caption2: Token { Token("caption2", default: .system(.caption2)) }

    #if os(visionOS)
    public var extraLargeTitle: Token { Token("extraLargeTitle", default: .system(.extraLargeTitle)) }
    public var extraLargeTitle2: Token { Token("extraLargeTitle2", default: .system(.extraLargeTitle2)) }
    #endif
}

extension ThemeToken where Group == ThemeFonts {
    /// The text style of the default font, or `body` if there is none.
    ///
    /// UIKit and AppKit use its system font if there is no theme or if the font of the theme cannot be converted.
    var textStyle: Font.TextStyle {
        defaultValue?.textStyle ?? .body
    }
}
