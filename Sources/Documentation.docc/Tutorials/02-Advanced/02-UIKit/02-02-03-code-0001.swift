import Theming
import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    // MARK: - Properties
    var window: UIWindow?
    private let themeManager: ThemeManager = ThemeManager(initialTheme: .default)

    // MARK: - UIWindowSceneDelegate
    func scene(
        _ scene: UIScene,
        willConnectTo _: UISceneSession,
        options _: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = ViewController(themeManager: themeManager)

        themeManager.observe(window) { window, theme in
            window.traitOverrides.theme = theme
        }

        window.makeKeyAndVisible()
        self.window = window
    }
}
