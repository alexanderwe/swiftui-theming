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
  "identifier" : "/documentation/Theming/UIKit/UIFont/themeFont(for:compatibleWith:)-9nf96",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:So6UIFontC7ThemingE9themeFont3for14compatibleWithABs7KeyPathCyAC10ThemeFontsV7SwiftUI0D0VG_So17UITraitCollectionCtFZ"
  },
  "title" : "themeFont(for:compatibleWith:)"
}
-->

# themeFont(for:compatibleWith:)

Get a font of the active theme.

```
static func themeFont(for keyPath: KeyPath<ThemeFonts, Font>, compatibleWith traitCollection: UITraitCollection) -> UIFont
```

## Parameters

`keyPath`

The font to be used, a text style or a font that is declared in an extension of [`ThemeFonts`](/documentation/Theming/ThemeFonts).

`traitCollection`

The trait collection containing the theme and the dynamic type size.

## Return Value

The font of the theme. Returns the default font of the token if there is no active theme.

## Discussion

Fonts are not dynamic. Set them in `layoutSubviews()`, which UIKit calls again if the theme or the dynamic type size
changes:

```swift
override func layoutSubviews() {
    super.layoutSubviews()
    label.font = .themeFont(for: \.body, compatibleWith: traitCollection)
}
```