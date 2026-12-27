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
  "identifier" : "/documentation/Theming/ThemeToken",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeTokenV"
  },
  "title" : "ThemeToken"
}
-->

# ThemeToken

A single design token, for example a small spacing.

```
struct ThemeToken<Group> where Group : ThemeTokenGroup
```

## Overview

The macro [`ThemeToken()`](/documentation/Theming/ThemeToken()) creates it for a property of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup). Create it yourself if a token is not declared
as
a property, but should have a default value:

```swift
let hero = ThemeSpacing.Token("hero", default: 40)

theme.spacing[hero]
```

> Important: Two tokens with the same name in the same group are the same token.