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
  "identifier" : "/documentation/Theming/UIKit/UIColor/themeColor(for:)-2or0x",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:So7UIColorC7ThemingE10themeColor3forAbC10ThemeTokenVyAC0F6ColorsVG_tFZ"
  },
  "title" : "themeColor(for:)"
}
-->

# themeColor(for:)

A dynamic theme color that adapts to the active theme, light and dark mode, contrast and interface level.

```
static func themeColor(for token: ThemeColors.Token) -> UIColor
```

## Parameters

`token`

The token of the color to be used.

## Return Value

A dynamic color.

## Discussion

Set it once, UIKit updates it automatically. The color is clear as long as there is no active theme, since UIKit already
resolves colors before a view is added to a window.