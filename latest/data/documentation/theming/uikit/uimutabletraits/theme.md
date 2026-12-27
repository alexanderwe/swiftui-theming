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
  "identifier" : "/documentation/Theming/UIKit/UIMutableTraits/theme",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Property",
  "symbol" : {
    "kind" : "Instance Property",
    "modules" : [
      "Theming",
      "UIKit"
    ],
    "preciseIdentifier" : "s:5UIKit15UIMutableTraitsP7ThemingE5themeAD5ThemeVSgvp"
  },
  "title" : "theme"
}
-->

# theme

The theme used by a part of the view hierarchy.

```
var theme: Theme? { get set }
```

## Discussion

Set it on the `traitOverrides` of a window to theme everything inside of it. Use [`observe(_:apply:)`](/documentation/Theming/ThemeManager/observe(_:apply:)) to
keep it up to date:

```swift
themeManager.observe(window) { window, theme in
    window.traitOverrides.theme = theme
}
```

SwiftUI does not pass its theme to embedded UIKit views. Do this in `updateUIView(_:context:)`:

```swift
uiView.traitOverrides.theme = context.environment.theme
```