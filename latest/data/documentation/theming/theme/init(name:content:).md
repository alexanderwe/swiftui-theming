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
  "identifier" : "/documentation/Theming/Theme/init(name:content:)",
  "metadataVersion" : "0.1.0",
  "role" : "Initializer",
  "symbol" : {
    "kind" : "Initializer",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV4name7contentACSS_AA0B7ContentVyXEtcfc"
  },
  "title" : "init(name:content:)"
}
-->

# init(name:content:)

Create a new theme.

```
init(name: String, @ThemeBuilder content: () -> ThemeContent)
```

## Parameters

`name`

The name of the themes.

`content`

The [`ThemeColors`](/documentation/Theming/ThemeColors), [`ThemeFonts`](/documentation/Theming/ThemeFonts) and [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup)s of the theme. If a value is set more than once,
the last one is used.