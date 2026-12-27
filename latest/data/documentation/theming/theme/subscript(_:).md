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
  "identifier" : "/documentation/Theming/Theme/subscript(_:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Subscript",
  "symbol" : {
    "kind" : "Instance Subscript",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeVyxxmcAA0B10TokenGroupRzluip"
  },
  "title" : "subscript(_:)"
}
-->

# subscript(_:)

A token group with the values of the theme.

```
subscript<Group>(_: Group.Type) -> Group where Group : ThemeTokenGroup { get }
```

## Overview

Use [`ThemeEntry()`](/documentation/Theming/ThemeEntry()) to add a property for each of your groups:

```swift
extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
```