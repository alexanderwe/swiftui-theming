<!--
{
  "documentType" : "article",
  "framework" : "SwiftUITheming",
  "identifier" : "/documentation/SwiftUITheming/HowThemesWork",
  "metadataVersion" : "0.1.0",
  "role" : "article",
  "title" : "How Themes Work"
}
-->

# How Themes Work

See how tokens, themes and views are connected.

## Overview

The diagram follows a single value, the token `small`, from its declaration to a view:

![A diagram in seven steps. The group ThemeSpacing declares the tokens small, with the default value 4, and medium, with the default value 8. The theme Compact sets small to 6. The theme manager selects this theme. SwiftUI, UIKit and AppKit views get it. A view accesses theme.spacing.small. ThemeSpacing finds the value 6 of the theme, for medium it would use the default value 8. The view uses the value 6.](images/dev.alexanderweiss.swiftui_theming/how-themes-work~dark.svg)

1. **Declare tokens:** A ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeTokenGroup`` contains tokens of the same kind. Each token has a name and can have a default value. ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeColors`` and ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeFonts`` are part of the library, groups like `ThemeSpacing` are your own.
1. **Set values:** A ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/Theme`` contains the values. It has to set all tokens without a default value. The others are only needed if they should differ from their default value.
1. **Select a theme:** The ``doc://dev.alexanderweiss.swiftui_theming/documentation/Theming/ThemeManager`` knows the selected theme. Views update if you select another one.
1. **Get the theme:** SwiftUI views read the theme from the environment, UIKit views from their traits and AppKit views from `effectiveTheme`. See <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/UIKitAndAppKit>.
1. **Access a token:** `theme.spacing` returns the group `ThemeSpacing` with the values of this theme. The property `small` belongs to the token with the same name.
1. **Find the value:** The value of the theme is used. If there is none, the default value is used. If there is no default value either, this is a programmer error and the app crashes.
1. **Use it:** The result is a regular value, in this case a `CGFloat`. You can pass it to the existing modifiers of SwiftUI, for example `padding(_:)`. A group can also return a different type than the one it stores, see <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/CustomTokens#Return-a-different-type>.

## How a Value Is Found

This diagram shows in more detail how the value of `small` is found:

![A flow diagram. A view accesses theme.spacing.small. The group ThemeSpacing contains the values of the theme. Its token small has the default value 4. If the theme has a value, in this case 6, the view uses it. Otherwise, the view uses the default value 4. If there is no default value either, the app crashes.](images/dev.alexanderweiss.swiftui_theming/how-values-are-found.svg)

- **The theme comes first:** The default value is only used if the theme does not set the token.
- **A missing value is a programmer error:** The app crashes, and the message contains the names of the token, its group and the theme. Set the value in all themes or add a default value to the token.

Tokens that are only known at runtime do not crash. If the theme does not contain the name, `theme.spacing["hero"]` returns `nil`.

See <doc://dev.alexanderweiss.swiftui_theming/documentation/SwiftUITheming/CustomTokens> for how to define your own groups.