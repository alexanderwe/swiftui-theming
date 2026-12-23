//
//  ThemedForm.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Applies the theme to a native form. All screens of the app use it.
///
/// Font and text color are set on the form and passed on to its content. Views only have to set them if they need others.
struct ThemedForm<Content: View>: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    /// The title in the navigation bar, or of the window on the Mac.
    let title: String

    /// The sections of the form.
    @ViewBuilder let content: Content

    // MARK: - Body
    var body: some View {
        Form {
            #if os(tvOS) || os(visionOS)
            // tvOS/visionOS highlights the focused row with its own background and text color.
            content
            #else
            content
                .listRowBackground(Color(theme.colors.cardBackground))
            #endif
        }
        .formStyle(.grouped)
        #if !os(tvOS)
        .foregroundStyle(theme.colors.primaryLabel)
        // The form has its own background, which would cover the one of the theme.
        .scrollContentBackground(.hidden)
        #endif
        .background(theme.colors.background)
        .font(theme.fonts.body)
        .navigationTitle(title)
        #if os(iOS) || os(visionOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}
