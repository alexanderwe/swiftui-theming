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
  "identifier" : "/documentation/Theming/Theme",
  "metadataVersion" : "0.1.0",
  "role" : "Structure",
  "symbol" : {
    "kind" : "Structure",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV"
  },
  "title" : "Theme"
}
-->

# Theme

Base type for the theming system describing a single theme.

```
struct Theme
```

## Overview

A theme consists of [`ThemeColors`](/documentation/Theming/ThemeColors), [`ThemeFonts`](/documentation/Theming/ThemeFonts) and your own [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup)s:

```swift
extension Theme {
    static let `default`: Theme = Theme(name: "Default") {
        ThemeColors([
            \.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white),
            \.primaryGroupedBackground: ThemeColor(lightColor: .gray, darkColor: .black),
        ])

        ThemeFonts([
            \.largeTitle: .custom("CustomFont-Bold", size: 34, relativeTo: .largeTitle),
        ])

        ThemeSpacing([\.small: 6, \.medium: 12])
    }
}
```

Access the values of the active theme in your views:

```swift
struct CardView: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Text("Hello World")
            .font(theme.fonts.largeTitle)
            .foregroundStyle(theme.colors.primaryLabel)
            .padding(theme.spacing.medium)
    }
}
```

Pay attention to the different platforms that you support, since not all color variations are available on all platforms. For
example, a [`ThemeColor`](/documentation/Theming/ThemeColor) has no light mode variants on watchOS.

> Remark: While a theme can be used to set custom fonts within the app, the general recommendation is to stick to the Apple
> default provided fonts. They offer predictable, tested and best UI looking results. Text styles without a font in the theme
> use Apple’s default font.