<!--
{
  "documentType" : "article",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/SwiftUITheming/UIKitAndAppKit",
  "metadataVersion" : "0.1.0",
  "role" : "article",
  "title" : "UIKit and AppKit"
}
-->

# UIKit and AppKit

Use your themes outside of SwiftUI.

## UIKit

Connect the theme manager to your window once. Colors that are set once follow the theme automatically:

```swift
themeManager.observe(window) { window, theme in
    window.traitOverrides.theme = theme
}

label.textColor = .themeColor(for: \.primaryLabel)
```

The theme is also available in SwiftUI views inside of a `UIHostingController`.

> Important: Connect the theme manager before you show the window. A SwiftUI view that uses the theme crashes if it is rendered or measured before there is one. If you need its size before it is part of the window, use `withThemeManager(themeManager:)` on the view.

If you embed a UIKit view in SwiftUI, pass on the theme:

```swift
func updateUIView(_ uiView: MyView, context: Context) {
    uiView.traitOverrides.theme = context.environment.theme
}
```

If the size of the view depends on the theme, implement `sizeThatFits(_:uiView:context:)` and call `invalidateIntrinsicContentSize()` at the end of `layoutSubviews()`. See [02-04-PassThemesToPlatformViews](/tutorials/SwiftUITheming/02-04-PassThemesToPlatformViews) for an example.

### Fonts and custom tokens

UIKit calls `layoutSubviews()` again if the theme changes. See <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/CustomTokens> for how to define tokens like `spacing`:

```swift
override func layoutSubviews() {
    super.layoutSubviews()
    label.font = .themeFont(for: \.body, compatibleWith: traitCollection)
    stackView.spacing = traitCollection.theme?.spacing.small ?? 0
}
```

## AppKit

AppKit has no trait collection. Themes follow the way AppKit passes on the appearance instead: wherever you can set `appearance`, you can set `theme`, and what `effectiveAppearance` is for the appearance, `effectiveTheme` is for the theme.

|UIKit                        |AppKit                                   |
|-----------------------------|-----------------------------------------|
|`window.traitOverrides.theme`|`app.theme`, `window.theme`, `view.theme`|
|`traitCollection.theme`      |`effectiveTheme`                         |

Connect the theme manager to your app once:

```swift
func applicationDidFinishLaunching(_ notification: Notification) {
    themeManager.observe(NSApplication.shared) { app, theme in
        app.theme = theme
    }
}
```

Views inherit the theme from their superview, their window and finally the app. Sheets, popovers and child windows inherit it from the window they belong to. Set the theme of a window or view if it needs a different one.

Colors that are set once follow the theme automatically. AppKit does not tell a color where it is used, therefore pass the view that shows it or one of its superviews:

```swift
label.textColor = .themeColor(for: \.primaryLabel, in: label)
```

> Important: A `CGColor` never updates. Set the background color of a layer in `updateLayer()`, which is called again if the theme changes.

If you embed an AppKit view in SwiftUI, pass on the theme:

```swift
func updateNSView(_ nsView: MyView, context: Context) {
    nsView.theme = context.environment.theme
}
```

### Fonts and custom tokens

`layout()`, `updateConstraints()`, `updateLayer()` and `draw(_:)` are called again if the theme changes:

```swift
override func layout() {
    super.layout()
    label.font = .themeFont(for: \.body, in: self)
    stackView.spacing = effectiveTheme?.spacing.small ?? 0
}
```

In a view controller, use `view.effectiveTheme` in `viewDidLayout()`.

> Note: To update all colors, views that use the theme receive `viewDidChangeEffectiveAppearance()` after a theme change, just like after switching between light and dark mode.

## Host SwiftUI views

Views in a `UIHostingController` or `NSHostingView` have no scene. Use `withThemeManager(themeManager:)` on the view instead:

```swift
NSHostingView(rootView: ContentView().withThemeManager(themeManager: themeManager))
```