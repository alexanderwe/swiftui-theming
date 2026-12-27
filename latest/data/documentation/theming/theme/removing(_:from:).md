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
  "identifier" : "/documentation/Theming/Theme/removing(_:from:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming5ThemeV8removing_4fromACShys15WritableKeyPathCyx6OutputQzGG_xmtAA0B10TokenGroupRzlF"
  },
  "title" : "removing(_:from:)"
}
-->

# removing(_:from:)

Create a copy of the theme without the values of some tokens.

```
func removing<Group>(_ tokens: Set<WritableKeyPath<Group, Group.Output>>, from group: Group.Type) -> Theme where Group : ThemeTokenGroup
```

## Parameters

`tokens`

The tokens to remove. Tokens with a default value use it again.

`group`

The group the tokens belong to.

## Return Value

A theme with the same name and the remaining values.

## Discussion

```swift
theme.removing([\.small], from: ThemeSpacing.self)
```