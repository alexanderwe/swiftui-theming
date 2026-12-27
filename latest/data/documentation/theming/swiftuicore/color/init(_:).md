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
  "identifier" : "/documentation/Theming/SwiftUICore/Color/init(_:)",
  "metadataVersion" : "0.1.0",
  "role" : "Initializer",
  "symbol" : {
    "kind" : "Initializer",
    "modules" : [
      "Theming",
      "SwiftUICore"
    ],
    "preciseIdentifier" : "s:7SwiftUI5ColorV7ThemingEyAcD05ThemeC0Vcfc"
  },
  "title" : "init(_:)"
}
-->

# init(_:)

Create a color from a theme color.

```
init(_ themeColor: ThemeColor)
```

## Discussion

Only use it where a shape style is not accepted, for example in gradients and shadows:

```swift
LinearGradient(colors: [Color(theme.colors.accent), .clear], startPoint: .top, endPoint: .bottom)
```

The color adapts to light and dark mode, contrast and interface level.

> Note: watchOS has no adaptive colors. There, ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeColor/darkColor`` is used even if high contrast is enabled.