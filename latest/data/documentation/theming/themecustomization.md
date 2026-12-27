<!--
{
  "availability" : [
    "iOS: 18.0 -",
    "iPadOS: 18.0 -",
    "macCatalyst: 18.0 -",
    "macOS: 15.0.0 -",
    "tvOS: 18.0 -",
    "visionOS: 2.0 -",
    "watchOS: 11.0 -"
  ],
  "documentType" : "symbol",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/Theming/ThemeCustomization",
  "metadataVersion" : "0.1.0",
  "role" : "Protocol",
  "symbol" : {
    "kind" : "Protocol",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming18ThemeCustomizationP"
  },
  "title" : "ThemeCustomization"
}
-->

# ThemeCustomization

An object that can have its own theme and passes it on to everything it contains.

```
@MainActor protocol ThemeCustomization : NSAppearanceCustomization
```

## Overview

AppKit has no equivalent to UIKit’s trait collection. Themes therefore follow the way AppKit passes on the appearance: what
`appearance` and `effectiveAppearance` are for `NSAppearanceCustomization`, [`theme`](/documentation/Theming/ThemeCustomization/theme) and [`effectiveTheme`](/documentation/Theming/ThemeCustomization/effectiveTheme) are for themes.

```swift
themeManager.observe(NSApplication.shared) { app, theme in
    app.theme = theme
}
```