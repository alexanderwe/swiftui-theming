//
//  CodeExample.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows a result together with the code that creates it.
///
/// ```swift
/// CodeExample(code: ".font(theme.fonts.headline)") {
///     Text("Font of the theme")
///         .font(theme.fonts.headline)
/// }
/// ```
struct CodeExample<Content: View>: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    /// The code to show. It is only text, so keep it in sync with the content.
    let code: String

    /// The result of the code.
    @ViewBuilder let content: Content

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            content
            Text(verbatim: code)
                .font(theme.fonts.code)
                .foregroundStyle(theme.colors.secondaryLabel)
        }
        #if os(tvOS)
        .focusable() // Is required to scroll to the view.
        #endif
    }
}
