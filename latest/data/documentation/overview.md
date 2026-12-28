<!--
{
  "documentType" : "article",
  "framework" : "SwiftTheming",
  "identifier" : "/documentation/Overview",
  "metadataVersion" : "0.1.0",
  "role" : "collection",
  "title" : "Swift Theming Documentation"
}
-->

# Swift Theming Documentation

## Overview

Swift Theming is a library designed to simplify and enhance theming for apps on Apple platforms, whether they use SwiftUI, UIKit or AppKit.

Colors and fonts are built in with [`ThemeColors`](/documentation/Theming/ThemeColors) and [`ThemeFonts`](/documentation/Theming/ThemeFonts), because almost every app needs them once starting to think of theming. Everything else is up to you, see <doc://dev.alexanderweiss.swift_theming/documentation/SwiftTheming/CustomTokens>.

## Topics

### Essentials

  <doc://dev.alexanderweiss.swift_theming/documentation/SwiftTheming/GettingStarted>

  <doc://dev.alexanderweiss.swift_theming/documentation/SwiftTheming/HowThemesWork>

  <doc://dev.alexanderweiss.swift_theming/documentation/SwiftTheming/CustomTokens>

  <doc://dev.alexanderweiss.swift_theming/documentation/SwiftTheming/UIKitAndAppKit>

### Tutorials

[MeetSwiftTheming](/tutorials/MeetSwiftTheming)

### Theming

[`Theme`](/documentation/Theming/Theme)

Base type for the theming system describing a single theme.

[`ThemeManager`](/documentation/Theming/ThemeManager)

Manages the currently available theme in the app.

[`ThemeColors`](/documentation/Theming/ThemeColors)

The colors of a [`Theme`](/documentation/Theming/Theme).

[`ThemeColor`](/documentation/Theming/ThemeColor)

A color representing all possible variations where this color is used.

[`ThemeFonts`](/documentation/Theming/ThemeFonts)

The fonts of a [`Theme`](/documentation/Theming/Theme).

[`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup)

A group of design tokens of the same kind, for example all spacings.

[`ThemeToken`](/documentation/Theming/ThemeToken)

A single design token, for example a small spacing.

[`ThemeValues`](/documentation/Theming/ThemeValues)

The values a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) stores for its tokens.

### Macros

[`ThemeTokenGroup()`](/documentation/Theming/ThemeTokenGroup())

Turns a struct into a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup), a group of design tokens of the same kind.

[`ThemeToken()`](/documentation/Theming/ThemeToken())

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup), for example a small spacing.

[`ThemeToken(_:)`](/documentation/Theming/ThemeToken(_:))

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) with a different name than the one of the property.

[`ThemeToken(_:default:)`](/documentation/Theming/ThemeToken(_:default:))

Declares a token of a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) that stores a different type than the one of its tokens.

[`ThemeEntry()`](/documentation/Theming/ThemeEntry())

Adds a [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) to all themes.

### Frameworks

Swift Theming offers a comprehensive set of features distributed via frameworks. Below is a list of the frameworks that power Swift Theming:

[`Theming`](/documentation/Theming)

