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
  "identifier" : "/documentation/Theming/ThemeTokenGroup/output(for:)",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming15ThemeTokenGroupP6output3for6OutputQz5ValueQz_tFZ"
  },
  "title" : "output(for:)"
}
-->

# output(for:)

Convert a value a theme stores to the type of the tokens.

```
static func output(for value: Value) -> Output
```

## Parameters

`value`

The value set in the theme or the default value of the token.

## Discussion

Only implement it if you want to store a different type than the one you use in your views. For example, a `Double` can be
decoded from JSON, but an `Animation` cannot. The macro cannot know the stored type in this case, so declare [`values`](/documentation/Theming/ThemeTokenGroup/values)
yourself and pass the default value to [`ThemeToken(_:default:)`](/documentation/Theming/ThemeToken(_:default:)):

```swift
@ThemeTokenGroup
struct ThemeAnimation {
    // The type the theme stores.
    let values: ThemeValues<Double>

    // The type your views use. The default value has the stored type.
    @ThemeToken(default: 0.2) var short: Animation

    // Converts the stored type to the type your views use.
    static func output(for value: Double) -> Animation {
        .easeInOut(duration: value)
    }
}
```