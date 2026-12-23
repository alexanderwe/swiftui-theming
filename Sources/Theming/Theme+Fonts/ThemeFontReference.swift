//
//  ThemeFontReference.swift
//  Theming
//
//  Created by Weiß, Alexander on 03.01.25.
//

public import SwiftUI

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
