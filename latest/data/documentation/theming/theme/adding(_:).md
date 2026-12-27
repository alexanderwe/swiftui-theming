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
  "identifier" : "/documentation/Theming/Theme/adding(_:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV6addingyAcA0B7ContentVyXEF"
  },
  "title" : "adding(_:)"
}
-->

# adding(_:)

Create a copy of the theme with additional or changed values.

```
func adding(@ThemeBuilder _ content: () -> ThemeContent) -> Theme
```

## Parameters

`content`

The values to add. They replace existing values, all others stay the same.

## Return Value

A theme with the same name and the combined values.

## Discussion

Use it to add tokens at runtime, for example after downloading them:

```swift
let spacings = try JSONDecoder().decode([String: CGFloat].self, from: data)

themeManager.selectedTheme = themeManager.selectedTheme.adding {
    ThemeSpacing(named: spacings)
}
```