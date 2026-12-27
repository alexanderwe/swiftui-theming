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
  "identifier" : "/documentation/Theming/ThemeToken(_:default:)",
  "metadataVersion" : "0.1.0",
  "role" : "Macro",
  "symbol" : {
    "kind" : "Macro",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeToken_7defaultySSSg_xtclufm"
  },
  "title" : "ThemeToken(_:default:)"
}
-->

# ThemeToken(_:default:)

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) that stores a different type than the one of its tokens.

```
@attached(accessor) macro ThemeToken<Value>(_ name: String? = nil, default defaultValue: Value)
```

## Parameters

`name`

The name that identifies the token in its group. It is the name of the property by default.

`defaultValue`

The value used by themes that do not set the token.

## Overview

Only use it if the group implements [`output(for:)`](/documentation/Theming/ThemeTokenGroup/output(for:)). The default value has the type the group stores, in this
case a `Double`. Swift does not allow it as the value of an `Animation` property:

```swift
extension ThemeAnimation {
    @ThemeToken(default: 0.2) var short: Animation
}
```