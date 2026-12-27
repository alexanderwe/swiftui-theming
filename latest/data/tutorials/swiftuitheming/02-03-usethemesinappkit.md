<!--
{
  "documentType" : "tutorial",
  "framework" : "SwiftUITheming",
  "identifier" : "/tutorials/SwiftUITheming/02-03-UseThemesInAppKit",
  "metadataVersion" : "0.1.0",
  "title" : "Use themes in AppKit"
}
-->

# Use themes in AppKit

Learn how to use your themes in an application that is built with AppKit.

## Section 1: Connect the theme manager

AppKit has no traits like UIKit. Themes are passed on like the appearance of an app instead: you set the `theme` where you can set the `appearance`, and views read the `effectiveTheme` like the `effectiveAppearance`.

This tutorial uses the themes and tokens from [01-01-CreatingThemes](/tutorials/SwiftUITheming/01-01-CreatingThemes) and [01-04-CreatingCustomTokens](/tutorials/SwiftUITheming/01-04-CreatingCustomTokens).

### Step 1

Start with an app delegate that creates the window of your app.

### Step 2

Add a property that holds the `ThemeManager` instance. This instance is responsible for managing the currently selected theme.
            
            >     Note: The `ThemeManager` has to be used on the main actor. Mark your app delegate with `@MainActor`, since AppKit does not do this for you.

### Step 3

Use the `observe(_:apply:)` method to set the selected theme on your app. The closure is called immediately and after every theme change.
            
            >     Tip: Windows and views inherit the theme of the app. If one of them needs a different theme, set its own `theme` property.

*AppDelegate.swift*

```
import AppKit
import Theming

@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    // MARK: - Properties
    private var window: NSWindow?
    private let themeManager: ThemeManager = ThemeManager(initialTheme: .default)

    // MARK: - NSApplicationDelegate
    func applicationDidFinishLaunching(_: Notification) {
        themeManager.observe(NSApplication.shared) { app, theme in
            app.theme = theme
        }

        let window = NSWindow(contentViewController: ViewController())
        window.title = "Theming"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }
}
```

## Section 2: Use the theme in a view

Every view in your app can now use the theme.

### Step 1

Create a file named `CardNSView.swift` and add a simple card with two labels.

With the required hugging priority, the stack view respects its edge insets on both sides. You set them in a later step.

### Step 2

Set the text colors with `themeColor(for:in:)`. These are dynamic colors. You set them once and they update if the theme changes or if the user switches to dark mode.

AppKit does not tell a color where it is used. Therefore, pass the view that shows the color or one of its superviews.

### Step 3

Fonts and tokens are not dynamic. Set them in `layout()` and read the theme from `effectiveTheme`. This method is called again if the theme changes.

### Step 4

Set the background color and the corner radius of the layer in `updateLayer()`, which is called again as well.
            
            >     Important: A `CGColor` never updates. Do not set it in the initializer.

*CardNSView.swift*

```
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
```

### Step 5

Add the card to your view controller. It does not have to know anything about the theme.

*ViewController.swift*

```
import AppKit

final class ViewController: NSViewController {
    // MARK: - Properties
    private let cardView: CardNSView = CardNSView()

    // MARK: - Lifecycle
    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 480, height: 300))
    }

    override func viewDidLoad() {
        super.viewDidLoad()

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

Select a different theme and all windows of your app follow.

### Step 1

Pass the `ThemeManager` instance to the view controller. This is only necessary for views that change the theme.

*AppDelegate.swift*

```
import AppKit
import Theming

@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    // MARK: - Properties
    private var window: NSWindow?
    private let themeManager: ThemeManager = ThemeManager(initialTheme: .default)

    // MARK: - NSApplicationDelegate
    func applicationDidFinishLaunching(_: Notification) {
        themeManager.observe(NSApplication.shared) { app, theme in
            app.theme = theme
        }

        let window = NSWindow(contentViewController: ViewController(themeManager: themeManager))
        window.title = "Theming"
        window.center()
        window.makeKeyAndOrderFront(nil)
        self.window = window
    }
}
```

### Step 2

Add a button that changes the `selectedTheme`. The colors, fonts, spacings and the corner radius of the card update without any changes to `CardNSView`.

*ViewController.swift*

```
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
```

### Step 3

That’s it! Your AppKit application is themed. If you want to use AppKit views in a SwiftUI application, continue with [02-04-PassThemesToPlatformViews](/tutorials/SwiftUITheming/02-04-PassThemesToPlatformViews).