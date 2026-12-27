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
  "identifier" : "/documentation/Theming/ThemeTokenGroup",
  "metadataVersion" : "0.1.0",
  "role" : "Protocol",
  "symbol" : {
    "kind" : "Protocol",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming15ThemeTokenGroupP"
  },
  "title" : "ThemeTokenGroup"
}
-->

# ThemeTokenGroup

A group of design tokens of the same kind, for example all spacings.

```
protocol ThemeTokenGroup : Sendable
```

## Overview

Colors and fonts are the groups [`ThemeColors`](/documentation/Theming/ThemeColors) and [`ThemeFonts`](/documentation/Theming/ThemeFonts). Create your own groups to theme anything else:

```swift
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
}

extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
```

Set the values when you create a theme:

```swift
Theme(name: "Default") {
    ThemeSpacing([\.small: 6, \.medium: 12])
}
```

And use them in your views:

```swift
@Environment(\.theme) private var theme

var body: some View {
    Text("Hello World")
        .padding(theme.spacing.medium)
}
```

The macro [`ThemeTokenGroup()`](/documentation/Theming/ThemeTokenGroup()) adds everything this protocol requires.