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
  "identifier" : "/documentation/Theming/ThemeManager/observe(_:apply:)",
  "metadataVersion" : "0.1.0",
  "role" : "Instance Method",
  "symbol" : {
    "kind" : "Instance Method",
    "modules" : [
      "Theming"
    ],
    "preciseIdentifier" : "s:7Theming12ThemeManagerC7observe_5applyyx_yx_AA0B0VtYbScMYcctRlzCs8SendableRzlF"
  },
  "title" : "observe(_:apply:)"
}
-->

# observe(_:apply:)

Runs a closure with the selected theme, immediately and after every theme change.

```
@MainActor func observe<Target>(_ target: Target, apply: @escaping @MainActor (_ target: Target, _ theme: Theme) -> Void) where Target : AnyObject, Target : Sendable
```

## Parameters

`target`

The object to update. It is not retained and is passed to the closure to avoid retain cycles.

`apply`

The closure that applies the theme to the target.

## Discussion

Use this method to connect UIKit or AppKit code to the theme manager. It is sufficient to do this once per window in UIKit
and once for the app in AppKit. The observation ends when `target` is deallocated.

```swift
// UIKit
themeManager.observe(window) { window, theme in
    window.traitOverrides.theme = theme
}

// AppKit
themeManager.observe(NSApplication.shared) { app, theme in
    app.theme = theme
}
```