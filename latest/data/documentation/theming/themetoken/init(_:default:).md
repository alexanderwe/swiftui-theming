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
  "identifier" : "/documentation/Theming/ThemeToken/init(_:default:)",
  "metadataVersion" : "0.1.0",
  "role" : "Initializer",
  "symbol" : {
    "kind" : "Initializer",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming10ThemeTokenV_7defaultACyxGSS_5ValueQzSgtcfc"
  },
  "title" : "init(_:default:)"
}
-->

# init(_:default:)

Create a new token.

```
init(_ name: String, default defaultValue: Group.Value? = nil)
```

## Parameters

`name`

The name that identifies the token in its group.

`defaultValue`

The value used by themes that do not define a value for this token. Without a default value, every theme
has to define one.