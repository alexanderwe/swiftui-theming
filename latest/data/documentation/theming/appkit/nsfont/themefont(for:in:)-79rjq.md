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
  "identifier" : "/documentation/Theming/AppKit/NSFont/themeFont(for:in:)-79rjq",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "AppKit"
    ],
    "preciseIdentifier" : "s:So6NSFontC7ThemingE9themeFont3for2inABs7KeyPathCyAC10ThemeFontsV7SwiftUI0D0VG_So6NSViewCtFZ"
  },
  "title" : "themeFont(for:in:)"
}
-->

# themeFont(for:in:)

Get a font of a view’s theme.

```
@MainActor static func themeFont(for keyPath: KeyPath<ThemeFonts, Font>, in view: NSView) -> NSFont
```

## Parameters

`keyPath`

The font to be used, a text style or a font that is declared in an extension of [`ThemeFonts`](/documentation/Theming/ThemeFonts).

`view`

The view providing the theme.

## Return Value

The font of the theme or the default font of the token if the view has no theme.

## Discussion

Fonts are not dynamic. Set them in `layout()`, which is called again if the theme changes:

```swift
override func layout() {
    super.layout()
    label.font = .themeFont(for: \.body, in: self)
}
```