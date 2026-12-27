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
  "identifier" : "/documentation/Theming/ThemeValues",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming11ThemeValuesV"
  },
  "title" : "ThemeValues"
}
-->

# ThemeValues

The values a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) stores for its tokens.

```
struct ThemeValues<Value> where Value : Equatable, Value : Sendable
```

## Overview

[`ThemeTokenGroup()`](/documentation/Theming/ThemeTokenGroup()) adds them to your group. You only declare them yourself if a group stores a different type than the one
of its tokens, see [`output(for:)`](/documentation/Theming/ThemeTokenGroup/output(for:)).