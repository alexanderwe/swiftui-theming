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
  "identifier" : "/documentation/Theming/UIKit/UITraitCollection/theme",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:So17UITraitCollectionC7ThemingE5themeAC5ThemeVSgvp"
  },
  "title" : "theme"
}
-->

# theme

The currently active theme in this trait collection. Nil if there is none, for example because the view is not part of a
window yet.

```
var theme: Theme? { get }
```

## Discussion

If you use it in `layoutSubviews()`, UIKit calls the method again if the theme changes:

```swift
override func layoutSubviews() {
    super.layoutSubviews()
    stackView.spacing = traitCollection.theme?.spacing.small ?? 0
}
```