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
  "identifier" : "/documentation/Theming/SwiftUICore/View/withThemeManager(themeManager:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming",
      "SwiftUICore"
    ],
    "preciseIdentifier" : "s:7SwiftUI4ViewP7ThemingE16withThemeManager05themeG0QrAD0fG0C_tF"
  },
  "title" : "withThemeManager(themeManager:)"
}
-->

# withThemeManager(themeManager:)

Decorate a view with a theme manager.

```
@MainActor func withThemeManager(themeManager: ThemeManager) -> some View
```

## Parameters

`themeManager`

Theme manager to be used for theming this view.

## Return Value

A new themed view.

## Discussion

Use this method if there is no SwiftUI scene, for example if the view is hosted in a `UIHostingController` or
`NSHostingView`. Otherwise, prefer [`withThemeManager(themeManager:)`](/documentation/Theming/SwiftUI/Scene/withThemeManager(themeManager:)).