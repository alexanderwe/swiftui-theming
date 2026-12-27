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
  "identifier" : "/documentation/Theming/ThemeEntry()",
  "metadataVersion" : "0.1.0",
  "role" : "Macro",
  "symbol" : {
    "kind" : "Macro",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeEntryyycfm"
  },
  "title" : "ThemeEntry()"
}
-->

# ThemeEntry()

Adds a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) to all themes.

```
@attached(accessor) macro ThemeEntry()
```

## Overview

```swift
extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
```

Use the property to access the values of a theme, for example `theme.spacing.small`.