//
//  SampleCard.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

/// Uses colors, fonts and custom tokens of the theme with the modifiers of SwiftUI.
///
/// The card does not know which theme it uses, it reads the one of its environment. ``PlatformCardView`` is the same card in
/// UIKit and AppKit.
struct SampleCard: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Properties
    /// The headline of the card, shown in the accent color.
    let title: String

    /// The text below the title.
    let subtitle: String

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            Text(title)
                .font(theme.fonts.headline)
                .foregroundStyle(theme.colors.accent)
            Text(subtitle)
                .font(theme.fonts.body)
                .foregroundStyle(theme.colors.primaryLabel)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(theme.spacing.medium)
        .background(
            theme.colors.cardBackground.shadow(theme.shadow.card),
            in: .rect(cornerRadius: theme.cornerRadius.card)
        )
    }
}

#Preview(traits: .withTheme(.forest)) {
    SampleCard(title: "Card", subtitle: "Uses the theme of the environment")
        .padding()
}
