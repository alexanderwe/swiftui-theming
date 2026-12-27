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
  "identifier" : "/documentation/Theming/ThemeTokenGroup()",
  "metadataVersion" : "0.1.0",
  "role" : "Macro",
  "symbol" : {
    "kind" : "Macro",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming15ThemeTokenGroupyycfm"
  },
  "title" : "ThemeTokenGroup()"
}
-->

# ThemeTokenGroup()

Turns a struct into a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup), a group of design tokens of the same kind.

```
@attached(member, names: named(values), named(init(values:))) @attached(extension, conformances: ThemeTokenGroup) macro ThemeTokenGroup()
```

## Overview

```swift
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
}
```

All tokens of a group have the same type. Use [`ThemeEntry()`](/documentation/Theming/ThemeEntry()) to add the group to your themes.

> Note: If the group is part of a separate package or framework, add the protocol to the struct as well:
> `public struct ThemeSpacing: ThemeTokenGroup`. Otherwise, Xcode does not suggest its tokens in your app.