<!--
{
  "availability" : [
    "iOS: 18.0 -",
    "iPadOS: 18.0 -",
    "macCatalyst: 18.0 -",
    "macOS: 15.0 -",
    "tvOS: 18.0 -",
    "visionOS: 2.0 -",
    "watchOS: 11.0 -"
  ],
  "documentType" : "symbol",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/Theming/SwiftUICore/View/font(_:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming",
      "SwiftUICore"
    ],
    "preciseIdentifier" : "s:7SwiftUI4ViewP7ThemingE4fontyQrAD18ThemeFontReferenceVF"
  },
  "title" : "font(_:)"
}
-->

# font(_:)

Sets the default font for text in the view to a font of the active theme.

```
@MainActor func font(_ reference: ThemeFontReference) -> some View
```

## Parameters

`reference`

The theme font to use in this view.

## Return Value

A view with the default font set to the font of the theme.

## Discussion

The theme must be available in the environment.

```swift
Text("Hello World")
    .font(.themeFont(for: \.body))
```