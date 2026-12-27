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
  "identifier" : "/documentation/Theming/AppKit/NSApplication/effectiveTheme",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming18ThemeCustomizationPAAE09effectiveB0AA0B0VSgvp::SYNTHESIZED::c:objc(cs)NSApplication"
  },
  "title" : "effectiveTheme"
}
-->

# effectiveTheme

The theme that is used by this object, either its own or the inherited one.

```
@MainActor var effectiveTheme: Theme? { get }
```

## Discussion

Views inherit the theme from their superview, then from their window and finally from the app. Sheets, popovers and child
windows inherit it from the window they belong to.

Use it in `layout()`, `updateConstraints()`, `updateLayer()` or `draw(_:)` of a view. They are called again if the theme
changes:

```swift
override func layout() {
    super.layout()
    stackView.spacing = effectiveTheme?.spacing.small ?? 0
}
```