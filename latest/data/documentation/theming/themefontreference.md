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
  "identifier" : "/documentation/Theming/ThemeFontReference",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming18ThemeFontReferenceV"
  },
  "title" : "ThemeFontReference"
}
-->

# ThemeFontReference

A reference to a font of the active theme.

```
struct ThemeFontReference
```

## Overview

Use `themeFont(for:)` to create it:

```swift
Text("Hello World")
    .font(.themeFont(for: \.body))
```