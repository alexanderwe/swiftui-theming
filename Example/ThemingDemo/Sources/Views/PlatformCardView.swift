//
//  PlatformCardView.swift
//  ThemingDemo
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

#if canImport(UIKit)
import UIKit

// MARK: - UIKit
/// Passes the theme of SwiftUI on to a UIKit view.
struct PlatformCardView: UIViewRepresentable {
    /// Creates the view without a theme, SwiftUI calls `updateUIView(_:context:)` right after it.
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    /// SwiftUI calls this method again if the theme changes, because it reads the theme from the environment.
    ///
    /// The theme is a trait. It is passed on to all subviews, like light and dark mode.
    func updateUIView(_ uiView: CardUIView, context: Context) {
        uiView.traitOverrides.theme = context.environment.theme
    }

    /// A stack view does not tell SwiftUI how large it is, without this method it would have no height.
    func sizeThatFits(_ proposal: ProposedViewSize, uiView: CardUIView, context _: Context) -> CGSize? {
        uiView.systemLayoutSizeFitting(
            CGSize(width: proposal.replacingUnspecifiedDimensions().width, height: 0),
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
    }
}

/// The same card as ``SampleCard``, built with UIKit.
///
/// It reads the theme from its trait collection and does not know that it is part of a SwiftUI view.
final class CardUIView: UIStackView {
    private let titleLabel: UILabel = UILabel()
    private let subtitleLabel: UILabel = UILabel()

    init() {
        super.init(frame: .zero)

        axis = .vertical
        isLayoutMarginsRelativeArrangement = true

        titleLabel.text = "UIKit"
        subtitleLabel.text = "A UIStackView, drawn with the same theme"
        subtitleLabel.numberOfLines = 0
        addArrangedSubview(titleLabel)
        addArrangedSubview(subtitleLabel)

        // Colors are set once and follow the theme.
        backgroundColor = .themeColor(for: \.cardBackground)
        titleLabel.textColor = .themeColor(for: \.accent)
        subtitleLabel.textColor = .themeColor(for: \.primaryLabel)
    }

    @available(*, unavailable)
    required init(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Sets everything that does not follow the theme on its own: fonts, spacings and the corner radius.
    ///
    /// UIKit lays out the view again if the theme changes, because this method reads it from the trait collection.
    override func layoutSubviews() {
        super.layoutSubviews()
        // There can be no theme yet, for example because the view is not part of a window.
        guard let theme = traitCollection.theme else { return }

        titleLabel.font = .themeFont(for: \.headline, compatibleWith: traitCollection)
        subtitleLabel.font = .themeFont(for: \.body, compatibleWith: traitCollection)

        spacing = theme.spacing.small
        directionalLayoutMargins = NSDirectionalEdgeInsets(
            top: theme.spacing.medium,
            leading: theme.spacing.medium,
            bottom: theme.spacing.medium,
            trailing: theme.spacing.medium
        )
        layer.cornerRadius = theme.cornerRadius.card
        layer.cornerCurve = .continuous

        // The height depends on the theme, this tells SwiftUI to measure the view again.
        invalidateIntrinsicContentSize()
    }
}

#elseif canImport(AppKit)
import AppKit

// MARK: - AppKit
/// Passes the theme of SwiftUI on to an AppKit view.
struct PlatformCardView: NSViewRepresentable {
    /// Creates the view without a theme, SwiftUI calls `updateNSView(_:context:)` right after it.
    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    /// SwiftUI calls this method again if the theme changes, because it reads the theme from the environment.
    ///
    /// AppKit has no traits. The library adds the property `theme` to every view, which passes it on to all subviews.
    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}

/// The same card as ``SampleCard``, built with AppKit.
///
/// It reads the theme from its `effectiveTheme` and does not know that it is part of a SwiftUI view.
final class CardNSView: NSStackView {
    private let titleLabel: NSTextField = NSTextField(labelWithString: "AppKit")
    private let subtitleLabel: NSTextField = NSTextField(labelWithString: "An NSStackView, drawn with the same theme")

    init() {
        super.init(frame: .zero)

        orientation = .vertical
        alignment = .leading
        setHuggingPriority(.required, for: .horizontal)
        addArrangedSubview(titleLabel)
        addArrangedSubview(subtitleLabel)

        // Colors are set once and follow the theme. They need the view, because AppKit does not tell a color where it is used.
        titleLabel.textColor = .themeColor(for: \.accent, in: self)
        subtitleLabel.textColor = .themeColor(for: \.primaryLabel, in: self)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Sets the fonts and spacings, which do not follow the theme on their own.
    ///
    /// Layout and drawing run again if the theme changes, because both methods use the theme.
    override func layout() {
        super.layout()
        // The theme of this view or the inherited one. There can be none yet, for example before SwiftUI passes it on.
        guard let theme = effectiveTheme else { return }

        titleLabel.font = .themeFont(for: \.headline, in: self)
        subtitleLabel.font = .themeFont(for: \.body, in: self)

        spacing = theme.spacing.small
        edgeInsets = NSEdgeInsets(
            top: theme.spacing.medium,
            left: theme.spacing.medium,
            bottom: theme.spacing.medium,
            right: theme.spacing.medium
        )
    }

    /// Tells AppKit to call `updateLayer()` instead of `draw(_:)`.
    override var wantsUpdateLayer: Bool {
        true
    }

    /// Draws the background of the card.
    ///
    /// A `CGColor` does not follow the theme or dark mode, so it has to be set again each time.
    override func updateLayer() {
        layer?.backgroundColor = NSColor.themeColor(for: \.cardBackground, in: self).cgColor
        layer?.cornerRadius = effectiveTheme?.cornerRadius.card ?? 0
        layer?.cornerCurve = .continuous
    }
}
#endif
