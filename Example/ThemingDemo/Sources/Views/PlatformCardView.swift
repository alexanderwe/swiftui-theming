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
/// A UIKit view that uses the theme of the surrounding SwiftUI view.
struct PlatformCardView: UIViewRepresentable {
    static let frameworkName: String = "UIKit"

    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    func updateUIView(_ uiView: CardUIView, context: Context) {
        uiView.traitOverrides.theme = context.environment.theme
    }
}

final class CardUIView: UIView {
    private let label: UILabel = UILabel()

    init() {
        super.init(frame: .zero)

        // Colors are set once and follow the theme.
        backgroundColor = .themeColor(for: \.primaryGroupedBackground)
        label.textColor = .themeColor(for: \.primaryLabel)
        label.text = "UILabel"
        addSubview(label)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        // UIKit lays out the view again if the theme changes.
        label.font = .themeFont(for: .largeTitle, compatibleWith: traitCollection)
        label.frame = bounds.insetBy(dx: traitCollection.theme?.spacing.large ?? 0, dy: 0)
        layer.cornerRadius = traitCollection.theme?.cornerRadius.card ?? 0
    }
}

#elseif canImport(AppKit)
import AppKit

// MARK: - AppKit
/// An AppKit view that uses the theme of the surrounding SwiftUI view.
struct PlatformCardView: NSViewRepresentable {
    static let frameworkName: String = "AppKit"

    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}

final class CardNSView: NSView {
    private let label: NSTextField = NSTextField(labelWithString: "NSTextField")

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)

        // Colors are set once and follow the theme.
        label.textColor = .themeColor(for: \.primaryLabel, in: self)
        addSubview(label)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// Layout and drawing run again if the theme changes.
    override func layout() {
        super.layout()

        label.font = .themeFont(for: .largeTitle, in: self)
        let height = label.intrinsicContentSize.height
        label.frame = bounds
            .insetBy(dx: effectiveTheme?.spacing.large ?? 0, dy: (bounds.height - height) / 2)
    }

    override var wantsUpdateLayer: Bool {
        true
    }

    override func updateLayer() {
        layer?.backgroundColor = NSColor.themeColor(for: \.primaryGroupedBackground, in: self).cgColor
        layer?.cornerRadius = effectiveTheme?.cornerRadius.card ?? 0
    }
}
#endif
