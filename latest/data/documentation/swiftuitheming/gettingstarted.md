<!--
{
  "documentType" : "article",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/SwiftUITheming/GettingStarted",
  "metadataVersion" : "0.1.0",
  "role" : "article",
  "title" : "Getting Started"
}
-->

# Getting Started

Learn how to integrate SwiftUI Theming into your project.

## Adding swiftui-theming as a dependency

```swift
let package = Package(
  dependencies: [
    .package(
      url: "https://github.com/alexanderwe/swiftui-theming",
      from: "0.1.1"
    ),
  ],
  targets: [
    .target(
      name: "<target-name>",
      dependencies: [
        .product(
          name: "Theming",
          package: "swiftui-theming"
        )
      ]
    )
  ]
)
```

The library requires iOS 26, macOS 26, tvOS 26, watchOS 26 or visionOS 26, and Xcode 26 to build it.

The library contains macros. Xcode asks you to allow them the first time you build your app: click the error message and select **Trust & Enable**. If you build your app with `xcodebuild`, for example on a CI, add `-skipMacroValidation`.

## Create your first theme

> Note: Be sure to checkout <doc://dev.alexanderweiss.swiftui_theming/tutorials/MeetSwiftUITheming> for an interactive tutorial.

This guide uses colors and fonts, which are built into the library. You can add everything else, such as spacings, with <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/CustomTokens>.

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

With your colors defined, create a theme. It has a name and consists of [`ThemeColors`](/documentation/Theming/ThemeColors), [`ThemeFonts`](/documentation/Theming/ThemeFonts) and your own token groups. Depending on your needs you may need different colors on different platforms, since not all [`ThemeColor`](/documentation/Theming/ThemeColor) variants are available on all platforms. You can use `#if os(…)` directly inside of the theme.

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

## Make App themeable

To enable theming in your app, inject a [`ThemeManager`](/documentation/Theming/ThemeManager) instance into your app’s scenes.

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

There is a font for each of Apple’s text styles. Declare your own ones like colors. If they have a default font, themes do not have to set them:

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

## Next steps

- Theme spacings, corner radii and more with <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/CustomTokens>.
- Use your themes outside of SwiftUI with <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/UIKitAndAppKit>.

## SwiftUI previews

In order to test your themes in SwiftUI previews, you can either inject a [`ThemeManager`](/documentation/Theming/ThemeManager) or a [`Theme`](/documentation/Theming/Theme)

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