import Theming
import UIKit

final class CardUIView: UIStackView {
    // MARK: - Properties
    private let titleLabel: UILabel = UILabel()
    private let subtitleLabel: UILabel = UILabel()

    // MARK: - Initializer
    init() {
        super.init(frame: .zero)

        axis = .vertical
        isLayoutMarginsRelativeArrangement = true

        titleLabel.text = "Hello World"
        subtitleLabel.text = "This card uses UIKit"
        addArrangedSubview(titleLabel)
        addArrangedSubview(subtitleLabel)

        backgroundColor = .themeColor(for: \.primaryGroupedBackground)
        titleLabel.textColor = .themeColor(for: \.primaryLabel)
        subtitleLabel.textColor = .themeColor(for: \.primaryLabel)
    }

    @available(*, unavailable)
    required init(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout
    override func layoutSubviews() {
        super.layoutSubviews()
        guard let theme = traitCollection.theme else { return }

        titleLabel.font = .themeFont(for: \.headline, compatibleWith: traitCollection)
        subtitleLabel.font = .themeFont(for: \.body, compatibleWith: traitCollection)

        spacing = theme.spacing.small
        directionalLayoutMargins = NSDirectionalEdgeInsets(
            top: theme.spacing.medium,
            leading: theme.spacing.large,
            bottom: theme.spacing.medium,
            trailing: theme.spacing.large
        )
        layer.cornerRadius = theme.cornerRadius.card

        invalidateIntrinsicContentSize()
    }
}
