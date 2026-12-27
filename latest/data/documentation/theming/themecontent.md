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
  "identifier" : "/documentation/Theming/ThemeContent",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming12ThemeContentV"
  },
  "title" : "ThemeContent"
}
-->

# ThemeContent

The values of a [`Theme`](/documentation/Theming/Theme).

```
struct ThemeContent
```

## Overview

To share content between multiple themes, move it into a property or function annotated with [`ThemeBuilder`](/documentation/Theming/ThemeBuilder):

```swift
extension Theme {
    @ThemeBuilder
    private static var brand: ThemeContent {
        ThemeColors([\.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white)])
        ThemeSpacing([\.small: 6])
    }

    static let compact: Theme = Theme(name: "Compact") {
        brand
        ThemeSpacing([\.medium: 6])
    }
}
```