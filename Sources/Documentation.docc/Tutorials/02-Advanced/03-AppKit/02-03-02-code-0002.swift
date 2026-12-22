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
}
