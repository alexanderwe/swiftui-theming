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
  "identifier" : "/documentation/Theming/ThemeBuilder",
  "metadataVersion" : "0.1.0",
  "role" : "Enumeration",
  "symbol" : {
    "kind" : "Enumeration",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming12ThemeBuilderO"
  },
  "title" : "ThemeBuilder"
}
-->

# ThemeBuilder

Collects the [`ThemeColors`](/documentation/Theming/ThemeColors), [`ThemeFonts`](/documentation/Theming/ThemeFonts) and custom [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup)s of a [`Theme`](/documentation/Theming/Theme).

```
@resultBuilder enum ThemeBuilder
```

## Overview

Every kind can be used multiple times. If a value is set more than once, the last one is used.