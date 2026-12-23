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
///     @ThemeToken var price: Font = .system(.title)
/// }
/// ```
///
/// A theme stores each font as ``ThemeFont``, so that it can be used in UIKit and AppKit, and returns it as `Font`.
@ThemeTokenGroup
public struct ThemeFonts: ThemeTokenGroup {
    /// The protocol is declared here, because Xcode does not suggest tokens in other modules if only the macro adds it.
    public let values: ThemeValues<ThemeFont>

    public static func output(for value: ThemeFont) -> Font {
        value.font
    }
}

// MARK: - Text styles
extension ThemeFonts {
    @ThemeToken public var largeTitle: Font = .system(.largeTitle)
    @ThemeToken public var title: Font = .system(.title)
    @ThemeToken public var title2: Font = .system(.title2)
    @ThemeToken public var title3: Font = .system(.title3)
    @ThemeToken public var headline: Font = .system(.headline)
    @ThemeToken public var subheadline: Font = .system(.subheadline)
    @ThemeToken public var body: Font = .system(.body)
    @ThemeToken public var callout: Font = .system(.callout)
    @ThemeToken public var footnote: Font = .system(.footnote)
    @ThemeToken public var caption: Font = .system(.caption)
    @ThemeToken public var caption2: Font = .system(.caption2)

    #if os(visionOS)
    @ThemeToken public var extraLargeTitle: Font = .system(.extraLargeTitle)
    @ThemeToken public var extraLargeTitle2: Font = .system(.extraLargeTitle2)
    #endif
}

extension ThemeFonts {
    /// Get the token that is declared by a property. Returns nil for calculated properties.
    static func token(_ keyPath: KeyPath<ThemeFonts, Font>) -> Token? {
        token(keyPath, settingItTo: .system(.body))
    }
}

extension ThemeToken where Group == ThemeFonts {
    /// Create a new token with any SwiftUI font as its default value.
    ///
    /// - Parameters:
    ///   - name: The name that identifies the token in its group.
    ///   - defaultValue: The font used by themes that do not define a font for this token.
    @_disfavoredOverload
    public init(_ name: String, default defaultValue: Font) {
        self.init(name, default: ThemeFont(defaultValue))
    }

    /// The text style of the default font, or `body` if there is none.
    ///
    /// UIKit and AppKit use its system font if there is no theme or if the font of the theme cannot be converted.
    var textStyle: Font.TextStyle {
        defaultValue?.textStyle ?? .body
    }
}
