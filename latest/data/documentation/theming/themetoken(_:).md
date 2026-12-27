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
  "identifier" : "/documentation/Theming/ThemeToken(_:)",
  "metadataVersion" : "0.1.0",
  "role" : "Macro",
  "symbol" : {
    "kind" : "Macro",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeTokenyySScfm"
  },
  "title" : "ThemeToken(_:)"
}
-->

# ThemeToken(_:)

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) with a different name than the one of the property.

```
@attached(accessor) macro ThemeToken(_ name: String)
```

## Parameters

`name`

The name that identifies the token in its group.

## Overview

```swift
extension ThemeColors {
    @ThemeToken("primary-label") var primaryLabel: ThemeColor
}

ThemeColors(named: ["primary-label": ThemeColor(lightColor: .black, darkColor: .white)])
```