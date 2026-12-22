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
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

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

    /// UIKit lays out the view again if the theme changes.
    override func layoutSubviews() {
        super.layoutSubviews()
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
    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}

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

        // Colors are set once and follow the theme.
        titleLabel.textColor = .themeColor(for: \.accent, in: self)
        subtitleLabel.textColor = .themeColor(for: \.primaryLabel, in: self)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Layout and drawing run again if the theme changes.
    override func layout() {
        super.layout()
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

    override var wantsUpdateLayer: Bool {
        true
    }

    override func updateLayer() {
        layer?.backgroundColor = NSColor.themeColor(for: \.cardBackground, in: self).cgColor
        layer?.cornerRadius = effectiveTheme?.cornerRadius.card ?? 0
        layer?.cornerCurve = .continuous
    }
}
#endif
