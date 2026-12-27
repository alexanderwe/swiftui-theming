<!--
{
  "availability" : [
    "iOS: 18.0.0 -",
    "iPadOS: 18.0.0 -",
    "macCatalyst: 18.0.0 -",
    "macOS: 15.0.0 -",
    "tvOS: 18.0.0 -",
    "visionOS: 2.0.0 -",
    "watchOS: 11.0.0 -"
  ],
  "documentType" : "symbol",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/Theming/ThemeColors",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming11ThemeColorsV"
  },
  "title" : "ThemeColors"
}
-->

# ThemeColors

The colors of a [`Theme`](/documentation/Theming/Theme).

```
struct ThemeColors
```

## Overview

Declare the colors of your app in an extension:

```swift
extension ThemeColors {
    @ThemeToken var primaryLabel: ThemeColor
}
```

Set them when you create a theme:

```swift
Theme(name: "Default") {
    ThemeColors([
        \.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white),
    ])
}
```

Like in every other [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup), a color can have a default value. Without one, every theme has to define it.