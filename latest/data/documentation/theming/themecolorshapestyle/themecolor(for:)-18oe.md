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
  "identifier" : "/documentation/Theming/ThemeColorShapeStyle/themeColor(for:)-18oe",
  "metadataVersion" : "0.1.0",
  "role" : "Type Method",
  "symbol" : {
    "kind" : "Type Method",
    "modules" : [
      "Theming",
      "SwiftUICore"
    ],
    "preciseIdentifier" : "s:7SwiftUI10ShapeStyleP7ThemingAD010ThemeColorcD0VRszrlE05themeG03forAFs8Sendable_s7KeyPathCyAD0F6ColorsVAD0fG0VGXc_tFZ::SYNTHESIZED::s:7Theming20ThemeColorShapeStyleV"
  },
  "title" : "themeColor(for:)"
}
-->

# themeColor(for:)

A context-dependent theme color shape suitable for use in UI elements.

```
static func themeColor(for keyPath: any KeyPath<ThemeColors, ThemeColor> & Sendable) -> ThemeColorShapeStyle
```

## Parameters

`keyPath`

The color to be used, declared in an extension of [`ThemeColors`](/documentation/Theming/ThemeColors).

## Return Value

A shape based on the current environment and color.

## Discussion

```swift
Text("Hello World")
    .foregroundStyle(.themeColor(for: \.primaryLabel))
```