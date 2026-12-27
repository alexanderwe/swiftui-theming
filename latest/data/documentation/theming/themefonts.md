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
  "identifier" : "/documentation/Theming/ThemeFonts",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeFontsV"
  },
  "title" : "ThemeFonts"
}
-->

# ThemeFonts

The fonts of a [`Theme`](/documentation/Theming/Theme).

```
struct ThemeFonts
```

## Overview

There is a token for each of Apple’s text styles. The ones you leave out use Apple’s default font:

```swift
Theme(name: "Default") {
    ThemeFonts([
        \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
    ])
}
```

Declare additional fonts in an extension:

```swift
extension ThemeFonts {
    @ThemeToken var price: Font = .system(.title)
}
```

The fonts are available in UIKit and AppKit, too. SwiftUI converts them to a `UIFont` or `NSFont`.