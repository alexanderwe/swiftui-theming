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
/// The fonts are available in UIKit and AppKit, too. SwiftUI converts them to a `UIFont` or `NSFont`.
@ThemeTokenGroup
public struct ThemeFonts: ThemeTokenGroup {
    /// The protocol is declared here, because Xcode does not suggest tokens in other modules if only the macro adds it.
    public let values: ThemeValues<Font>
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
        token(keyPath, settingItTo: .body)
    }
}
