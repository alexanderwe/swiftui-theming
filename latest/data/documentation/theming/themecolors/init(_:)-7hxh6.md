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
  "identifier" : "/documentation/Theming/ThemeColors/init(_:)-7hxh6",
  "metadataVersion" : "0.1.0",
  "role" : "Initializer",
  "symbol" : {
    "kind" : "Initializer",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming15ThemeTokenGroupPAAEyxSDys15WritableKeyPathCyx6OutputQzG5ValueQzGcfc::SYNTHESIZED::s:7Theming11ThemeColorsV"
  },
  "title" : "init(_:)"
}
-->

# init(_:)

Create a group with a value for each token.

```
init(_ values: [WritableKeyPath<Self, Output> : Value])
```

## Parameters

`values`

The value of each token. Tokens that are not part of it keep their value or use their default value.

## Discussion

```swift
ThemeSpacing([\.small: 6, \.medium: 12])
```