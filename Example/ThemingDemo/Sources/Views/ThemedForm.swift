//
//  ThemedForm.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Applies the theme to a native form. All screens of the app use it.
struct ThemedForm<Content: View>: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    let title: String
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
