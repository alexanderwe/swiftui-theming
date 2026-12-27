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
  "identifier" : "/documentation/Theming/AppKit/NSColor/themeColor(for:in:)-3r8hy",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "AppKit"
    ],
    "preciseIdentifier" : "s:So7NSColorC7ThemingE10themeColor3for2inABs8Sendable_s7KeyPathCyAC11ThemeColorsVAC0jD0VGXc_So6NSViewCtFZ"
  },
  "title" : "themeColor(for:in:)"
}
-->

# themeColor(for:in:)

A dynamic theme color that adapts to the theme of a view, light and dark mode and contrast.

```
@MainActor static func themeColor(for keyPath: any KeyPath<ThemeColors, ThemeColor> & Sendable, in view: NSView) -> NSColor
```

## Parameters

`keyPath`

The color to be used, declared in an extension of [`ThemeColors`](/documentation/Theming/ThemeColors).

`view`

The view that shows the color, or one of its superviews. AppKit does not tell a color where it is used.

## Return Value

A dynamic color. It is clear as long as the view has no theme.