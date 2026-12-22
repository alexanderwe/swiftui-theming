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
/// Text styles you leave out use Apple's default font.
///
/// ```swift
/// Theme(name: "Default") {
///     ThemeFonts([
///         .largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
///     ])
/// }
/// ```
public struct ThemeFonts: Sendable {
    let values: Theme.FontMap

    /// - Parameters:
    ///   - values: The font of each text style.
    public init(_ values: Theme.FontMap) {
        self.values = values
    }
}

// MARK: - FontValues

/// The fonts of a specific ``Theme``, for example `theme.fonts.body`.
public struct FontValues {
    let theme: Theme

    /// Get the font of a text style.
    public subscript(_ style: Font.TextStyle) -> Font {
        theme.font(for: style)
    }

    public var largeTitle: Font { self[.largeTitle] }
    public var title: Font { self[.title] }
    public var title2: Font { self[.title2] }
    public var title3: Font { self[.title3] }
    public var headline: Font { self[.headline] }
    public var subheadline: Font { self[.subheadline] }
    public var body: Font { self[.body] }
    public var callout: Font { self[.callout] }
    public var footnote: Font { self[.footnote] }
    public var caption: Font { self[.caption] }
    public var caption2: Font { self[.caption2] }

    #if os(visionOS)
    public var extraLargeTitle: Font { self[.extraLargeTitle] }
    public var extraLargeTitle2: Font { self[.extraLargeTitle2] }
    #endif
}
