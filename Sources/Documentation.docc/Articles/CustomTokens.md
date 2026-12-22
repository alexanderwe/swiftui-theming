# Custom Tokens

Theme anything besides colors and fonts.

## Overview

> Note: Be sure to checkout <doc:01-04-CreatingCustomTokens> for an interactive tutorial.

Define your own token groups to theme anything besides colors and fonts, such as spacings or corner radii:

```swift
import SwiftUI
import Theming

struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 4) }
    var medium: Token { Token("medium", default: 8) }
}

extension Theme {
    var spacing: ThemeValues<ThemeSpacing> { self[ThemeSpacing.self] }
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

> Important: Two tokens with the same name in the same group are the same token.

## Share values between themes

Move them into a property annotated with ``/Theming/ThemeBuilder``:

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

Remove tokens to go back to their default value:

```swift
theme.removing([\.small], from: ThemeSpacing.self)
theme.removing(named: ["hero"], from: ThemeSpacing.self)
```

The changes only apply to this theme. Other themes keep their own values.

## Colors and fonts at runtime

``/Theming/ThemeColors`` and ``/Theming/ThemeFonts`` are token groups as well, so colors and fonts work the same way:

```swift
let theme = theme.adding {
    ThemeColors(named: ["promotion": ThemeColor(lightColor: .orange, darkColor: .yellow)])
    ThemeFonts(named: ["promotion": .custom("CustomFont-Bold", size: 28, relativeTo: .title)])
}

theme.colors["promotion"] ?? theme.colors.primaryLabel
theme.fonts["promotion"] ?? theme.fonts.title
```

## Return a different type

A group can store a different type than the one you use in your views. For example, a `Double` can be decoded from JSON, but an `Animation` cannot. Implement ``/Theming/ThemeTokenGroup/output(for:)`` to convert the values:

```swift
struct ThemeAnimation: ThemeTokenGroup {
    var values: [ThemeToken<ThemeAnimation>: Double]

    var short: Token { Token("short", default: 0.2) }

    static func output(for value: Double) -> Animation {
        .easeInOut(duration: value)
    }
}

extension Theme {
    var animation: ThemeValues<ThemeAnimation> { self[ThemeAnimation.self] }
}
```

Themes set the duration, views receive the animation:

```swift
Theme(name: "Calm") {
    ThemeAnimation([\.short: 0.4])
}

.animation(theme.animation.short, value: isExpanded)
```

``/Theming/ThemeFonts`` works like this, too. It stores a ``/Theming/ThemeFont``, which can be used in UIKit and AppKit, and returns a `Font`.

## Tokens without a default value

You can leave out the default value to require every theme to define one. Using such a token with a theme that does not define it is a programmer error and crashes:

```swift
extension ThemeSpacing {
    var large: Token { Token("large") }
}
```
