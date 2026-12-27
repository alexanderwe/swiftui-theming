<!--
{
  "documentType" : "tutorial",
  "framework" : "SwiftUITheming",
  "identifier" : "/tutorials/SwiftUITheming/02-04-PassThemesToPlatformViews",
  "metadataVersion" : "0.1.0",
  "title" : "Pass theme from SwiftUI to UIKit or AppKit"
}
-->

# Pass theme from SwiftUI to UIKit or AppKit

Learn how to pass the theme of your SwiftUI application on to embedded UIKit and AppKit views.

## Section 1: Start in SwiftUI

The theme manager lives in your SwiftUI application. SwiftUI views read the theme from the environment.

This tutorial uses the themes and tokens from [01-01-CreatingThemes](/tutorials/SwiftUITheming/01-01-CreatingThemes) and [01-04-CreatingCustomTokens](/tutorials/SwiftUITheming/01-04-CreatingCustomTokens).

### Step 1

Enable theming in your application, as described in [01-02-EnableTheming](/tutorials/SwiftUITheming/01-02-EnableTheming).

*MyApp.swift*

```
import SwiftUI
import Theming

@main
struct MyApp: App {
    @State var themeManager: ThemeManager = ThemeManager(initialTheme: .default)

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .withThemeManager(themeManager: themeManager)
    }
}
```

### Step 2

Create a view that uses the theme and add a button to change it. This view is going to contain the UIKit or AppKit view.

*ContentView.swift*

```
import SwiftUI
import Theming

struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme
    @Environment(ThemeManager.self) private var themeManager

    // MARK: - Body
    var body: some View {
        VStack(spacing: theme.spacing.large) {
            Text("Hello SwiftUI")
                .font(theme.fonts.headline)
                .foregroundStyle(theme.colors.primaryLabel)

            Button("Change theme") {
                themeManager.selectedTheme = themeManager.selectedTheme == .default ? .custom : .default
            }
        }
    }
}
```

## Section 2: Pass the theme to a UIKit view

SwiftUI does not pass its theme to embedded UIKit views automatically, but it only takes a single line to do so.

### Step 1

Start with a UIKit view that uses the theme. This is the card from [02-02-UseThemesInUIKit](/tutorials/SwiftUITheming/02-02-UseThemesInUIKit). It reads the theme from its traits and does not know that it is used in SwiftUI.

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

### Step 2

Create a file named `PlatformCardView.swift` and add a `UIViewRepresentable` for the card. The card has no theme yet, therefore its colors are clear.

### Step 3

In `updateUIView(_:context:)`, set the theme of the environment on the `traitOverrides` of the view. SwiftUI calls this method again after every theme change.
            
            >     Tip: The theme is passed on to all subviews. If you use a `UIViewControllerRepresentable`, set it on the `traitOverrides` of the view controller.

### Step 4

The size of the card depends on the fonts and spacings of the theme. Implement `sizeThatFits(_:uiView:context:)` to tell SwiftUI how much space the card needs.

*PlatformCardView.swift*

```
import SwiftUI
import Theming

struct PlatformCardView: UIViewRepresentable {
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    func updateUIView(_ uiView: CardUIView, context: Context) {
        uiView.traitOverrides.theme = context.environment.theme
    }

    func sizeThatFits(_: ProposedViewSize, uiView: CardUIView, context _: Context) -> CGSize? {
        uiView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
    }
}
```

### Step 5

Go back to the card and call `invalidateIntrinsicContentSize()` at the end of `layoutSubviews()`. This makes SwiftUI measure the card again after the theme changed.
            
            >     Note: Both steps are only necessary if the size of your view depends on the theme and if you do not use a fixed `frame` in SwiftUI.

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

        invalidateIntrinsicContentSize()
    }
}
```

### Step 6

Add the card to your SwiftUI view. Tap the button to change the theme of both.

*ContentView.swift*

```
import SwiftUI
import Theming

struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme
    @Environment(ThemeManager.self) private var themeManager

    // MARK: - Body
    var body: some View {
        VStack(spacing: theme.spacing.large) {
            Text("Hello SwiftUI")
                .font(theme.fonts.headline)
                .foregroundStyle(theme.colors.primaryLabel)

            PlatformCardView()
                .fixedSize()

            Button("Change theme") {
                themeManager.selectedTheme = themeManager.selectedTheme == .default ? .custom : .default
            }
        }
    }
}
```

## Section 3: Pass the theme to an AppKit view

It works the same way for AppKit views in a macOS application. SwiftUI measures them without any additional code.

### Step 1

Start with an AppKit view that uses the theme. This is the card from [02-03-UseThemesInAppKit](/tutorials/SwiftUITheming/02-03-UseThemesInAppKit).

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

### Step 2

Add an `NSViewRepresentable` for the card. In `updateNSView(_:context:)`, set the `theme` of the view to the theme of the environment.

### Step 3

If your application supports both frameworks, define the view for each of them. The `ContentView` stays the same on every platform.
            
            >     Tip: Wrap `CardUIView.swift` and `CardNSView.swift` in the same conditions.

*PlatformCardView.swift*

```
import SwiftUI
import Theming

#if canImport(UIKit)
struct PlatformCardView: UIViewRepresentable {
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    func updateUIView(_ uiView: CardUIView, context: Context) {
        uiView.traitOverrides.theme = context.environment.theme
    }

    func sizeThatFits(_: ProposedViewSize, uiView: CardUIView, context _: Context) -> CGSize? {
        uiView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
    }
}
#elseif canImport(AppKit)
struct PlatformCardView: NSViewRepresentable {
    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}
#endif
```

### Step 4

That’s it! Your SwiftUI, UIKit and AppKit views share the same theme.