//
//  FooterText.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Explains a section of a form.
///
/// It uses `themeFont(for:)` and `themeColor(for:)`, which do not require to read the theme from the environment.
struct FooterText: View {
    // MARK: - Properties
    /// The explanation to show.
    let text: String

    // MARK: - Initializer
    /// Create a new footer.
    ///
    /// - Parameters:
    ///   - text: The explanation to show.
    init(_ text: String) {
        self.text = text
    }

    // MARK: - Body
    var body: some View {
        Text(text)
            .font(.themeFont(for: \.footnote))
            .foregroundStyle(.themeColor(for: \.secondaryLabel))
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
