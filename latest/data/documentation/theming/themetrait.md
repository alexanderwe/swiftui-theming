<!--
{
  "availability" : [
    "iOS: 18.0.0 -",
    "iPadOS: 18.0.0 -",
    "macCatalyst: 18.0.0 -",
    "macOS: 15.0 -",
    "tvOS: 18.0.0 -",
    "visionOS: 2.0.0 -",
    "watchOS: 11.0 -"
  ],
  "documentType" : "symbol",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/Theming/ThemeTrait",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeTraitV"
  },
  "title" : "ThemeTrait"
}
-->

# ThemeTrait

The trait that passes a [`Theme`](/documentation/Theming/Theme) down the UIKit view hierarchy.

```
struct ThemeTrait
```

## Overview

Set the theme with [`theme`](/documentation/Theming/UIKit/UIMutableTraits/theme). Embedded SwiftUI views use it as well.

Dynamic colors created with `themeColor(for:)` update automatically. UIKit calls `layoutSubviews()` again if
it uses the theme. Use this trait with `registerForTraitChanges(_:handler:)` to observe changes in other places.