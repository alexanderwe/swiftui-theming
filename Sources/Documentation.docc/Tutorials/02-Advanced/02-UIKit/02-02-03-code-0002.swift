import Theming
import UIKit

final class ViewController: UIViewController {
    // MARK: - Properties
    private let themeManager: ThemeManager
    private let cardView: CardUIView = CardUIView()

    // MARK: - Initializer
    init(themeManager: ThemeManager) {
        self.themeManager = themeManager
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let button = UIButton(
            configuration: .plain(),
            primaryAction: UIAction(title: "Change theme") { [themeManager] _ in
                themeManager.selectedTheme = themeManager.selectedTheme == .default ? .custom : .default
            }
        )

        view.addSubview(cardView)
        view.addSubview(button)
        cardView.translatesAutoresizingMaskIntoConstraints = false
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            cardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.topAnchor.constraint(equalTo: cardView.bottomAnchor, constant: 16),
        ])
    }
}
