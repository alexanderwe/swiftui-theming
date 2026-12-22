//
//  FooterText.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Explains a section of a form.
struct FooterText: View {
    // MARK: - Properties
    let text: String

    // MARK: - Initializer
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
