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
  "identifier" : "/documentation/Theming/ThemeColors/subscript(_:)-6yict",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Subscript",
  "symbol" : {
    "kind" : "Instance Subscript",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming15ThemeTokenGroupPAAEy6OutputQzSgSScip::SYNTHESIZED::s:7Theming11ThemeColorsV"
  },
  "title" : "subscript(_:)"
}
-->

# subscript(_:)

The value of a token that is only known at runtime.

```
subscript(name: String) -> Output? { get }
```

## Parameters

`name`

The name of the token.

## Return Value

The value set in the theme. Returns nil if there is none, even if a token with this name has a default value.