//
//  CodeExample.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Shows a result together with the code that creates it.
struct CodeExample<Content: View>: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    let code: String
    @ViewBuilder let content: Content

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            content
            Text(verbatim: code)
                .font(.caption.monospaced())
                .foregroundStyle(theme.colors.secondaryLabel)
        }
        #if os(tvOS)
        .focusable() // Is required to scroll to the view.
        #endif
    }
}
