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
  "identifier" : "/documentation/Theming/Theme/removing(named:from:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV8removing5named4fromACShySSG_xmtAA0B10TokenGroupRzlF"
  },
  "title" : "removing(named:from:)"
}
-->

# removing(named:from:)

Create a copy of the theme without the values of some tokens that are only known at runtime.

```
func removing(named names: Set<String>, from group: (some ThemeTokenGroup).Type) -> Theme
```

## Parameters

`names`

The names of the tokens to remove.

`group`

The group the tokens belong to.

## Return Value

A theme with the same name and the remaining values.

## Discussion

```swift
theme.removing(named: ["hero"], from: ThemeSpacing.self)
```