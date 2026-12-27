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
    }

    @available(*, unavailable)
    required init(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
