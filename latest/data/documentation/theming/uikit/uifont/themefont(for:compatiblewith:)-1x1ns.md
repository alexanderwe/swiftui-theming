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
  "identifier" : "/documentation/Theming/UIKit/UIFont/themeFont(for:compatibleWith:)-1x1ns",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:So6UIFontC7ThemingE9themeFont3for14compatibleWithAbC10ThemeTokenVyAC0H5FontsVG_So17UITraitCollectionCtFZ"
  },
  "title" : "themeFont(for:compatibleWith:)"
}
-->

# themeFont(for:compatibleWith:)

Get a font of the active theme.

```
static func themeFont(for token: ThemeFonts.Token, compatibleWith traitCollection: UITraitCollection) -> UIFont
```

## Parameters

`token`

The token of the font to be used.

`traitCollection`

The trait collection containing the theme and the dynamic type size.

## Return Value

The font of the theme. Returns the default font of the token if there is no active theme.

## Discussion

Fonts are not dynamic. Set them in `layoutSubviews()`, which UIKit calls again if the theme or the dynamic type size
changes.