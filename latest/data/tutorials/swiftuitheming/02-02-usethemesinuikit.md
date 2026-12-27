<!--
{
  "documentType" : "tutorial",
  "framework" : "SwiftUITheming",
  "identifier" : "/tutorials/SwiftUITheming/02-02-UseThemesInUIKit",
  "metadataVersion" : "0.1.0",
  "title" : "Use themes in UIKit"
}
-->

# Use themes in UIKit

Learn how to use your themes in an application that is built with UIKit.

## Section 1: Connect the theme manager

UIKit passes values such as dark mode down the view hierarchy with traits. SwiftUI Theming adds your theme to them. You only have to set it once per window.

This tutorial uses the themes and tokens from [01-01-CreatingThemes](/tutorials/SwiftUITheming/01-01-CreatingThemes) and [01-04-CreatingCustomTokens](/tutorials/SwiftUITheming/01-04-CreatingCustomTokens).

### Step 1

Start with a scene delegate that creates the window of your app.

### Step 2

Add a property that holds the `ThemeManager` instance. This instance is responsible for managing the currently selected theme.
            
            >     Tip: If your app supports multiple windows that share the same theme, create the instance in your app delegate instead.

### Step 3

Use the `observe(_:apply:)` method to set the selected theme on the `traitOverrides` of the window. The closure is called immediately and after every theme change.
            
            >     Important: Do this before you show the window. SwiftUI views inside of a `UIHostingController` crash if they use the theme before it is set.

*SceneDelegate.swift*

```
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
        window.rootViewController = ViewController()

        themeManager.observe(window) { window, theme in
            window.traitOverrides.theme = theme
        }

        window.makeKeyAndVisible()
        self.window = window
    }
}
```

## Section 2: Use the theme in a view

Every view and view controller in the window can now use the theme.

### Step 1

Create a file named `CardUIView.swift` and add a simple card with two labels.

### Step 2

Set the colors with `themeColor(for:)`. These are dynamic colors. You set them once and UIKit updates them if the theme changes or if the user switches to dark mode.

### Step 3

Fonts and tokens are not dynamic. Set them in `layoutSubviews()` and read the theme from the `traitCollection`. UIKit calls this method again if the theme changes.
            
            >     Note: The theme is `nil` as long as the view is not part of a window.

*CardUIView.swift*

```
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
    }
}
```

### Step 4

Add the card to your view controller. It does not have to know anything about the theme.

*ViewController.swift*

```
import UIKit

final class ViewController: UIViewController {
    // MARK: - Properties
    private let cardView: CardUIView = CardUIView()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        view.addSubview(cardView)
        cardView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            cardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }
}
```

## Section 3: Change the theme at runtime

Select a different theme and all views in the window follow.

### Step 1

Pass the `ThemeManager` instance to the view controller. This is only necessary for views that change the theme.

*SceneDelegate.swift*

```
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
```

### Step 2

Add a button that changes the `selectedTheme`. The colors, fonts, spacings and the corner radius of the card update without any changes to `CardUIView`.

*ViewController.swift*

```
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
```

### Step 3

That’s it! Your UIKit application is themed. If you want to use UIKit views in a SwiftUI application, continue with [02-04-PassThemesToPlatformViews](/tutorials/SwiftUITheming/02-04-PassThemesToPlatformViews).