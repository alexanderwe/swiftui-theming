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
  "identifier" : "/documentation/Theming/ThemeFontReference/themeFont(for:)-4jytd",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming18ThemeFontReferenceV05themeC03forACs8Sendable_s7KeyPathCyAA0B5FontsV7SwiftUI0C0VGXc_tFZ"
  },
  "title" : "themeFont(for:)"
}
-->

# themeFont(for:)

The font the active theme uses for a text style or a font that is declared in an extension of [`ThemeFonts`](/documentation/Theming/ThemeFonts).

```
static func themeFont(for keyPath: any KeyPath<ThemeFonts, Font> & Sendable) -> ThemeFontReference
```

## Parameters

`keyPath`

The font to be used, for example `\.body`.