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
  "identifier" : "/documentation/Theming/AppKit/NSApplication/theme",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming18ThemeCustomizationPAAE5themeAA0B0VSgvp::SYNTHESIZED::c:objc(cs)NSApplication"
  },
  "title" : "theme"
}
-->

# theme

The theme that is set on this object. It is `nil` by default, which means that the theme is inherited.

```
@MainActor var theme: Theme? { get set }
```

## Discussion

Set it on the app, or on a window or view that needs a different theme. All views that use the theme are updated.

If you embed an AppKit view in SwiftUI, pass on the theme:

```swift
func updateNSView(_ nsView: MyView, context: Context) {
    nsView.theme = context.environment.theme
}
```