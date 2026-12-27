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
  "identifier" : "/documentation/Theming/AppKit/NSFont/themeFont(for:in:)-2rk67",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "AppKit"
    ],
    "preciseIdentifier" : "s:So6NSFontC7ThemingE9themeFont3for2inAbC10ThemeTokenVyAC0G5FontsVG_So6NSViewCtFZ"
  },
  "title" : "themeFont(for:in:)"
}
-->

# themeFont(for:in:)

Get a font of a view’s theme.

```
@MainActor static func themeFont(for token: ThemeFonts.Token, in view: NSView) -> NSFont
```

## Parameters

`token`

The token of the font to be used.

`view`

The view providing the theme.

## Return Value

The font of the theme or the default font of the token if the view has no theme.