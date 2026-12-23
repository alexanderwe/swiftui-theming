//
//  ThemeFont.swift
//  Theming
//
//  Created by Weiß, Alexander on 03.01.25.
//

public import SwiftUI

// MARK: - ThemeFont

/// A font of a theme that can be used in SwiftUI, UIKit and AppKit.
///
/// ```swift
/// ThemeFonts([
///     \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
///     \.body: .system(.callout),
/// ])
/// ```
public struct ThemeFont: Hashable, Sendable {
    enum Storage: Hashable, Sendable {
        case system(Font.TextStyle)
        case custom(name: String, size: CGFloat, textStyle: Font.TextStyle)
        case font(Font)
    }

    let storage: Storage

    /// Wrap any SwiftUI font.
    ///
    /// - Important: Before iOS 26, tvOS 26, visionOS 26 and macOS 26 it is not possible to convert a `Font` to a `UIFont` or
    /// `NSFont`. UIKit and AppKit use the system font on those versions. Prefer ``custom(_:size:relativeTo:)`` and ``system(_:)``
    /// if you use the theme outside of SwiftUI.
    public init(_ font: Font) {
        self.storage = .font(font)
    }

    private init(storage: Storage) {
        self.storage = storage
    }

    /// The system font for a text style.
    public static func system(_ style: Font.TextStyle) -> Self {
        Self(storage: .system(style))
    }

    /// A custom font that scales with dynamic type.
    ///
    /// - Parameters:
    ///   - name: The PostScript name of the font.
    ///   - size: The size of the font at the default dynamic type size.
    ///   - textStyle: The text style that determines how the font scales.
    public static func custom(_ name: String, size: CGFloat, relativeTo textStyle: Font.TextStyle) -> Self {
        Self(storage: .custom(name: name, size: size, textStyle: textStyle))
    }

    /// The font to be used in SwiftUI.
    public var font: Font {
        switch storage {
        case let .system(style):
            .system(style)
        case let .custom(name, size, textStyle):
            .custom(name, size: size, relativeTo: textStyle)
        case let .font(font):
            font
        }
    }

    /// The text style the font is based on. Returns nil if it is unknown.
    var textStyle: Font.TextStyle? {
        switch storage {
        case let .system(style), let .custom(_, _, style):
            style
        case .font:
            nil
        }
    }
}

// MARK: - ThemeFontReference

/// A reference to a font of the active theme.
///
/// Use `themeFont(for:)` to create it:
///
/// ```swift
/// Text("Hello World")
///     .font(.themeFont(for: \.body))
/// ```
public struct ThemeFontReference: Sendable {
    let font: @Sendable (ThemeFonts) -> Font

    /// The font the active theme uses for a token.
    ///
    /// - Parameters:
    ///   - token: The token of the font to be used.
    public static func themeFont(for token: ThemeFonts.Token) -> Self {
        Self { $0[token] }
    }

    /// The font the active theme uses for a text style or a font that is declared in an extension of ``ThemeFonts``.
    ///
    /// - Parameters:
    ///   - keyPath: The font to be used, for example `\.body`.
    public static func themeFont(for keyPath: any KeyPath<ThemeFonts, Font> & Sendable) -> Self {
        Self { $0[keyPath: keyPath] }
    }
}

// MARK: - View Extension
extension View {
    /// Sets the default font for text in the view to a font of the active theme.
    ///
    /// The theme must be available in the environment.
    ///
    /// ```swift
    /// Text("Hello World")
    ///     .font(.themeFont(for: \.body))
    /// ```
    ///
    /// - Parameters:
    ///   - reference: The theme font to use in this view.
    /// - Returns: A view with the default font set to the font of the theme.
    public func font(_ reference: ThemeFontReference) -> some View {
        modifier(ThemeFontModifier(reference: reference))
    }
}

// MARK: - Theme Font Modifier
/// A view modifier used to resolve the correct font
struct ThemeFontModifier: ViewModifier {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    let reference: ThemeFontReference

    // MARK: - Body
    func body(content: Content) -> some View {
        content.font(reference.font(theme.fonts))
    }
}
