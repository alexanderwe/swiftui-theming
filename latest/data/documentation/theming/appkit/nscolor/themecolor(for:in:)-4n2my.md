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
  "identifier" : "/documentation/Theming/AppKit/NSColor/themeColor(for:in:)-4n2my",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "AppKit"
    ],
    "preciseIdentifier" : "s:So7NSColorC7ThemingE10themeColor3for2inAbC10ThemeTokenVyAC0G6ColorsVG_So6NSViewCtFZ"
  },
  "title" : "themeColor(for:in:)"
}
-->

# themeColor(for:in:)

A dynamic theme color that adapts to the theme of a view, light and dark mode and contrast.

```
@MainActor static func themeColor(for token: ThemeColors.Token, in view: NSView) -> NSColor
```

## Parameters

`token`

The token of the color to be used.

`view`

The view that shows the color, or one of its superviews. AppKit does not tell a color where it is used.

## Return Value

A dynamic color. It is clear as long as the view has no theme.

## Discussion

Set it once, it updates automatically:

```swift
label.textColor = .themeColor(for: \.primaryLabel, in: label)
```

> Important: Like every dynamic color, it does not update after it was converted to a `CGColor`. Set the `backgroundColor`
> of a layer in `updateLayer()`, which is called again if the theme changes.