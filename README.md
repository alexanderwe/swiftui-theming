# SwiftUI Theming

[![Test](https://github.com/alexanderwe/swiftui-theming/actions/workflows/test.yml/badge.svg)](https://github.com/alexanderwe/swiftui-theming/actions/workflows/test.yml)
[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Falexanderwe%2Fswiftui-theming%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/alexanderwe/swiftui-theming)
[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Falexanderwe%2Fswiftui-theming%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/alexanderwe/swiftui-theming)

**SwiftUI Theming** is a library that enables seamless theming in SwiftUI across all Apple platforms, including iOS, macOS, tvOS, watchOS, and visionOS. Themes can also be used in UIKit and AppKit.

Colors and fonts are built in, because almost every app needs them. Everything else is up to you: theme spacings, corner radii or shadows with your own [custom tokens](#custom-tokens).

## Table of Contents

1. [Installation](#installation)
2. [Basic Usage](#basic-usage)
3. [Make Your App Themeable](#make-your-app-themeable)
4. [Custom Tokens](#custom-tokens)
5. [UIKit and AppKit](#uikit-and-appkit)
6. [Upgrading from 0.2](#upgrading-from-02)
7. [Documentation](#documentation)
8. [License](#license)

## Installation

You can integrate **swiftui-theming** into your Xcode project as a Swift Package:

### Xcode GUI

1. Go to **File > Add Package Dependency...**.
2. Enter the repository URL:
   `https://github.com/alexanderwe/swiftui-theming`
3. Choose the library and add it to your desired target.

### Using `Package.swift`

To add **swiftui-theming** via a `Package.swift` file, include the following dependency:

```swift
.package(url: "https://github.com/alexanderwe/swiftui-theming", from: "0.1.0")
```

Then, add it to your target dependencies:

```swift
.product(name: "Theming", package: "swiftui-theming")
```

### Allow the Macros

The library contains macros. Xcode asks you to allow them the first time you build your app: click the error message and select **Trust & Enable**. If you build your app with `xcodebuild`, for example on a CI, add `-skipMacroValidation`.

---

## Basic Usage

### Step 1: Define Colors

Before creating a new theme, define the colors available in your app:

```swift
import Theming

extension ThemeColors {
    /// The color of primary labels
    @ThemeToken var primaryLabel: ThemeColor
    // Define additional colors as needed
}
```

### Step 2: Create a Theme

With your colors defined, create a theme:

```swift
import Theming

extension Theme {
    static let `default`: Theme = Theme(name: "Default") {
        ThemeColors([
            \.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white),
        ])

        // Optional, text styles you leave out use Apple's default font
        ThemeFonts([
            \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
        ])
    }
}
```

## Make Your App Themeable

To enable theming in your app, inject a `ThemeManager` instance into your app's scenes.

### Step 1: Initialize `ThemeManager`

Declare a `@State` property to hold the `ThemeManager` in your app definition:

```swift
import SwiftUI
import Theming

@main
struct MyApp: App {
    @State var myThemeManager: ThemeManager = ThemeManager(initialTheme: .default)

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .withThemeManager(themeManager: myThemeManager)
    }
}
```

### Step 2: Use the Theme in Views

Read the active theme from the environment:

```swift
struct ContentView: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Text("Hello World")
            .font(theme.fonts.largeTitle)
            .foregroundStyle(theme.colors.primaryLabel)
    }
}
```

Views that only need a color or a font can also use them without reading the theme:

```swift
Text("Hello World")
    .font(.themeFont(for: \.largeTitle))
    .foregroundStyle(.themeColor(for: \.primaryLabel))
```

There is a font for each of Apple's text styles. Declare your own ones like colors. If they have a default font, themes do not have to set them:

```swift
extension ThemeFonts {
    @ThemeToken var price: Font = .system(.title)
}

Text("4,50 €")
    .font(theme.fonts.price)
```

Theme colors are shape styles. Convert them if a `Color` is required, for example in gradients and shadows:

```swift
.shadow(color: Color(theme.colors.primaryLabel), radius: 4)
```

### Step 3: Test your Theme in Previews

Use the `withThemeManager`or `withTheme` preview traits to inject your themes into SwiftUI previews.

```swift
#Preview(
    traits: .withThemeManager(ThemeManager(initialTheme: .default))
) {
    Text("Hello, world!")
            .foregroundStyle(.themeColor(for: \.primaryLabel))
}
```

```swift
#Preview(
    traits: .withTheme(.default)
) {
    Text("Hello, world!")
            .foregroundStyle(.themeColor(for: \.primaryLabel))
}
```

## Custom Tokens

The library comes with the two most common kinds of tokens:

- **Colors:** `ThemeColors` contains the colors you declare. Each one is a `ThemeColor` with variants, for example for light and dark mode.
- **Fonts:** `ThemeFonts` contains a font for each of Apple's text styles, and you can add your own. Themes set them as a `ThemeFont`.

Everything else is up to you. Define your own token groups, for example for spacings or corner radii:

```swift
import SwiftUI
import Theming

@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
}

extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
```

Set the values in your themes. Tokens you leave out use their default value:

```swift
Theme(name: "Default") {
    ThemeColors([\.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white)])
    ThemeSpacing([\.small: 6, \.medium: 12])
}
```

The values work with every SwiftUI modifier:

```swift
struct CardView: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: theme.spacing.small) {
            Text("Hello World")
        }
        .padding(.horizontal, theme.spacing.medium)
    }
}
```

### Tokens at Runtime

Themes can be changed at runtime, for example with tokens from a server:

```swift
let spacings = try JSONDecoder().decode([String: CGFloat].self, from: data)

themeManager.selectedTheme = themeManager.selectedTheme.adding {
    ThemeSpacing(named: spacings)
}
```

Access tokens that are not declared in code with their name. The result is optional:

```swift
theme.spacing["hero"] ?? theme.spacing.medium
```

## UIKit and AppKit

### UIKit

Connect the theme manager to your window once. Colors that are set once follow the theme automatically:

```swift
themeManager.observe(window) { window, theme in
    window.traitOverrides.theme = theme
}

label.textColor = .themeColor(for: \.primaryLabel)
```

The theme is also available in SwiftUI views inside of a `UIHostingController`.

If you embed a UIKit view in SwiftUI, pass on the theme:

```swift
func updateUIView(_ uiView: MyView, context: Context) {
    uiView.traitOverrides.theme = context.environment.theme
}
```

### AppKit

AppKit has no trait collection. Themes are passed on like the appearance instead: set `theme` on the app, a window or a view, and read the inherited `effectiveTheme`. Colors that are set once follow the theme automatically:

```swift
themeManager.observe(NSApplication.shared) { app, theme in
    app.theme = theme
}

label.textColor = .themeColor(for: \.primaryLabel, in: label)

override func layout() {
    super.layout()
    stackView.spacing = effectiveTheme?.spacing.small ?? 0
}
```

If you embed an AppKit view in SwiftUI, pass on the theme:

```swift
func updateNSView(_ nsView: MyView, context: Context) {
    nsView.theme = context.environment.theme
}
```

## Upgrading from 0.2

**Themes are created with a builder.** Colors and fonts move into `ThemeColors` and `ThemeFonts`:

```swift
// Before
Theme(name: "Default", colors: [.primaryLabel: color], fonts: [.body: font])

// After
Theme(name: "Default") {
    ThemeColors([\.primaryLabel: color])
    ThemeFonts([\.body: ThemeFont(font)])
}
```

**Colors are declared as properties of `ThemeColors`**, which makes them available as `theme.colors.primaryLabel`. `ThemeColorStyle` is removed. Colors are tokens now, like your own spacings:

```swift
// Before
extension ThemeColorStyle {
    static let primaryLabel: Self = Self(name: "primaryLabel")
}

// After
extension ThemeColors {
    @ThemeToken var primaryLabel: ThemeColor
}
```

**Fonts are set as `ThemeFont` instead of `Font`**, so that they can be used in UIKit and AppKit. Like colors, they need a backslash. `Theme.FontMap` is removed. Text styles you leave out now use Apple's default font:

```swift
ThemeFonts([
    \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle), // before: Font.custom(…)
    \.headline: .system(.headline),                                              // before: Font.headline
    \.body: ThemeFont(.system(size: 17, design: .serif)),                        // any other Font
])
```

**Replaced and changed:**

| Before | After |
|---|---|
| `.themeFont(.body)` | `.font(theme.fonts.body)` or `.font(.themeFont(for: \.body))` |
| `.themeColor(for: .primaryLabel)` | `.themeColor(for: \.primaryLabel)` |
| `Color.themeColor(for: .primaryLabel)` | `theme.colors.primaryLabel` or `.themeColor(for: \.primaryLabel)` |
| `@Environment(\.theme)` is optional | It is not optional. Using its values without setting a theme is a programmer error. |
| `title2` uses Apple's `title` font by default | `title2` uses Apple's `title2` font by default |
| Themes are equal if their names are equal | Themes are equal if their names and values are equal |

## Documentation

Comprehensive documentation is available [here](https://alexanderwe.github.io/swiftui-theming/documentation/overview).

## License

This library is released under the MIT License. See the [LICENSE](LICENSE) file for details.
