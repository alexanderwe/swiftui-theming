<!--
{
  "documentType" : "article",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/SwiftUITheming/CustomTokens",
  "metadataVersion" : "0.1.0",
  "role" : "article",
  "title" : "Custom Tokens"
}
-->

# Custom Tokens

Theme anything besides colors and fonts.

## Overview

> Note: Be sure to checkout <doc://dev.alexanderweiss.swiftui_theming/tutorials/SwiftUITheming/01-04-CreatingCustomTokens> for an interactive tutorial.

The library comes with the two most common kinds of tokens:

- **Colors:** ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeColors`` contains the colors you declare. Each one is a ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeColor`` with variants, for example for light and dark mode.
- **Fonts:** ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeFonts`` contains a font for each of Apple’s text styles, and you can add your own.

Everything else is up to you. Define your own token groups, for example for spacings or corner radii:

```swift
import SwiftUI
import Theming

@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
}

extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
```

Set the values in your themes. Tokens you leave out use their default value:

```swift
Theme(name: "Default") {
    ThemeColors([\.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white)])
    ThemeSpacing([\.small: 6, \.medium: 12])
}
```

The values work with every SwiftUI modifier:

```swift
struct CardView: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: theme.spacing.small) {
            Text("Hello World")
        }
        .padding(.horizontal, theme.spacing.medium)
    }
}
```

Each group is a separate type. The token `small` of `ThemeSpacing` and a token `small` of another group never collide, even if both are a `CGFloat`.

All tokens of a group have the same type. It has to conform to `Equatable` and `Sendable`.

## Share values between themes

Move them into a property annotated with [`ThemeBuilder`](/documentation/Theming/ThemeBuilder):

```swift
extension Theme {
    @ThemeBuilder
    private static var brand: ThemeContent {
        ThemeColors([\.primaryLabel: ThemeColor(lightColor: .black, darkColor: .white)])
        ThemeSpacing([\.small: 6, \.medium: 12])
    }

    static let compact: Theme = Theme(name: "Compact") {
        brand
        ThemeSpacing([\.medium: 8])
    }
}
```

If a value is set more than once, the last one is used. All other values stay the same.

## Change tokens at runtime

Themes can be changed at runtime, for example with tokens from a server:

```swift
let spacings = try JSONDecoder().decode([String: CGFloat].self, from: data)

themeManager.selectedTheme = themeManager.selectedTheme.adding {
    ThemeSpacing(named: spacings)
}
```

Access tokens that are not declared in code with their name. The result is optional:

```swift
theme.spacing["hero"] ?? theme.spacing.medium
```

A token has the same name as its property. If you rename the property, the name in your JSON no longer matches. Set the name yourself to keep it:

```swift
extension ThemeSpacing {
    @ThemeToken("extra-large") var extraLarge: CGFloat = 32
}
```

> Important: Two tokens with the same name in the same group are the same token.

Remove tokens to go back to their default value:

```swift
theme.removing([\.small], from: ThemeSpacing.self)
theme.removing(named: ["hero"], from: ThemeSpacing.self)
```

The changes only apply to this theme. Other themes keep their own values.

## Colors and fonts at runtime

[`ThemeColors`](/documentation/Theming/ThemeColors) and [`ThemeFonts`](/documentation/Theming/ThemeFonts) are token groups as well, so colors and fonts work the same way:

```swift
let theme = theme.adding {
    ThemeColors(named: ["promotion": ThemeColor(lightColor: .orange, darkColor: .yellow)])
    ThemeFonts(named: ["promotion": .custom("CustomFont-Bold", size: 28, relativeTo: .title)])
}

theme.colors["promotion"] ?? theme.colors.primaryLabel
theme.fonts["promotion"] ?? theme.fonts.title
```

## Return a different type

Usually, a theme stores exactly what your views use: a `CGFloat` is set and a `CGFloat` is returned. Sometimes these types have to differ. For example, a `Double` can be decoded from JSON, but an `Animation` cannot. In this case, the theme stores the `Double` and your views receive the `Animation`.

The macro cannot know the stored type, because the tokens only contain the type for your views. This is why such a group needs three additions:

```swift
@ThemeTokenGroup
struct ThemeAnimation {
    // 1. The type the theme stores.
    let values: ThemeValues<Double>

    // 2. The type your views use.
    @ThemeToken(default: 0.2) var short: Animation

    // 3. Converts the stored type to the type your views use.
    static func output(for value: Double) -> Animation {
        .easeInOut(duration: value)
    }
}

extension Theme {
    @ThemeEntry var animation: ThemeAnimation
}
```

1. **Declare `values`:** ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeValues`` contains the values of the theme. Its type is the stored type.
1. **Pass the default value to the macro:** It has the stored type. Swift does not allow `var short: Animation = 0.2`, because a `Double` is not an `Animation`.
1. **Implement ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeTokenGroup/output(for:)``:** It is called every time a view accesses a token.

> Important: Only do this if the types differ. In all other groups, `@ThemeTokenGroup` adds `values` for you and the default value is the value of the property: `@ThemeToken var small: CGFloat = 4`.

Themes set the duration, views receive the animation:

```swift
Theme(name: "Calm") {
    ThemeAnimation([\.short: 0.4])
}

.animation(theme.animation.short, value: isExpanded)
```

## Tokens without a default value

You can leave out the default value to require every theme to define one. Using such a token with a theme that does not define it is a programmer error and crashes:

```swift
extension ThemeSpacing {
    @ThemeToken var large: CGFloat
}
```

## Define tokens in a separate package

If your tokens are part of a separate package or framework, make them public and add the protocol [`ThemeTokenGroup`](/documentation/Theming/ThemeTokenGroup) to the struct:

```swift
@ThemeTokenGroup
public struct ThemeSpacing: ThemeTokenGroup {
    @ThemeToken public var small: CGFloat = 4
    @ThemeToken public var medium: CGFloat = 8
}

extension Theme {
    @ThemeEntry public var spacing: ThemeSpacing
}
```

The macro adds the protocol as well, so your code also works without it. However, Xcode would not suggest the tokens when you set them in your app.