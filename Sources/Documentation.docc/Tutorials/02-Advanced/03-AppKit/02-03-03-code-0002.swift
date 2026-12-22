import AppKit
import Theming

final class ViewController: NSViewController {
    // MARK: - Properties
    private let themeManager: ThemeManager
    private let cardView: CardNSView = CardNSView()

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
    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 480, height: 300))
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        let button = NSButton(title: "Change theme", target: self, action: #selector(changeTheme))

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

    // MARK: - Actions
    @objc private func changeTheme() {
        themeManager.selectedTheme = themeManager.selectedTheme == .default ? .custom : .default
    }
}
