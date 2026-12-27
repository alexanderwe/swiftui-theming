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
  "identifier" : "/documentation/Theming/Theme/colors",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV6colorsAA0B6ColorsVvp"
  },
  "title" : "colors"
}
-->

# colors

The colors of the theme.

```
var colors: ThemeColors { get }
```

## Discussion

Each [`ThemeColor`](/documentation/Theming/ThemeColor) is a shape style that adapts to light and dark mode, contrast and interface level where it is used:

```swift
Text("Hello World")
    .foregroundStyle(theme.colors.primaryLabel)
```