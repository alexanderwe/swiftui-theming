<!--
{
  "availability" : [
    "iOS: 18.0 -",
    "iPadOS: 18.0 -",
    "macCatalyst: 18.0 -",
    "macOS: 15.0 -",
    "tvOS: 18.0 -",
    "visionOS: 2.0 -",
    "watchOS: 11.0 -"
  ],
  "documentType" : "symbol",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/Theming/SwiftUICore/EnvironmentValues/theme",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming",
      "SwiftUICore"
    ],
    "preciseIdentifier" : "s:7SwiftUI17EnvironmentValuesV7ThemingE5themeAD5ThemeVvp"
  },
  "title" : "theme"
}
-->

# theme

The currently active theme in this environment.

```
var theme: Theme { get set }
```

## Discussion

Use [`withThemeManager(themeManager:)`](/documentation/Theming/SwiftUI/Scene/withThemeManager(themeManager:)) to set it. SwiftUI views inside of UIKit views use the theme of the
surrounding trait collection by default.

```swift
struct CardView: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Text("Hello World")
            .foregroundStyle(theme.colors.primaryLabel)
    }
}
```

> Important: Accessing a value of the theme without setting a theme first is a programmer error.