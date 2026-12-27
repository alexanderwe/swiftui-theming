import AppKit
import Theming

final class CardNSView: NSStackView {
    // MARK: - Properties
    private let titleLabel: NSTextField = NSTextField(labelWithString: "Hello World")
    private let subtitleLabel: NSTextField = NSTextField(labelWithString: "This card uses AppKit")

    // MARK: - Initializer
    init() {
        super.init(frame: .zero)

        orientation = .vertical
        alignment = .leading
        setHuggingPriority(.required, for: .horizontal)
        addArrangedSubview(titleLabel)
        addArrangedSubview(subtitleLabel)

        titleLabel.textColor = .themeColor(for: \.primaryLabel, in: self)
        subtitleLabel.textColor = .themeColor(for: \.primaryLabel, in: self)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout
    override func layout() {
        super.layout()
        guard let theme = effectiveTheme else { return }

        titleLabel.font = .themeFont(for: \.headline, in: self)
        subtitleLabel.font = .themeFont(for: \.body, in: self)

        spacing = theme.spacing.small
        edgeInsets = NSEdgeInsets(
            top: theme.spacing.medium,
            left: theme.spacing.large,
            bottom: theme.spacing.medium,
            right: theme.spacing.large
        )
    }

    // MARK: - Drawing
    override var wantsUpdateLayer: Bool { true }

    override func updateLayer() {
        layer?.backgroundColor = NSColor.themeColor(for: \.primaryGroupedBackground, in: self).cgColor
        layer?.cornerRadius = effectiveTheme?.cornerRadius.card ?? 0
    }
}
