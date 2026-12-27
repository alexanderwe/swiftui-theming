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
  "identifier" : "/documentation/Theming/UIKit/UIColor/themeColor(for:)-62pj5",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:So7UIColorC7ThemingE10themeColor3forABs8Sendable_s7KeyPathCyAC11ThemeColorsVAC0iD0VGXc_tFZ"
  },
  "title" : "themeColor(for:)"
}
-->

# themeColor(for:)

A dynamic theme color that adapts to the active theme, light and dark mode, contrast and interface level.

```
static func themeColor(for keyPath: any KeyPath<ThemeColors, ThemeColor> & Sendable) -> UIColor
```

## Parameters

`keyPath`

The color to be used, declared in an extension of [`ThemeColors`](/documentation/Theming/ThemeColors).

## Return Value

A dynamic color. It is clear as long as there is no active theme.

## Discussion

```swift
label.textColor = .themeColor(for: \.primaryLabel)
```