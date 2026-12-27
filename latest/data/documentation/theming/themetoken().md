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
  "identifier" : "/documentation/Theming/ThemeToken()",
  "metadataVersion" : "0.1.0",
  "role" : "Macro",
  "symbol" : {
    "kind" : "Macro",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeTokenyycfm"
  },
  "title" : "ThemeToken()"
}
-->

# ThemeToken()

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup), for example a small spacing.

```
@attached(accessor) macro ThemeToken()
```

## Overview

```swift
extension ThemeSpacing {
    @ThemeToken var large: CGFloat = 16
}
```

The value of the property is used by themes that do not set the token. Without it, every theme has to set the token.

The token has the name of the property. If you use names to load a theme, for example from JSON, renaming the property changes
the name as well. Use [`ThemeToken(_:)`](/documentation/Theming/ThemeToken(_:)) to keep it.