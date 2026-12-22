# How Themes Work

See how tokens, themes and views are connected.

## Overview

The diagram follows a single value, the token `small`, from its declaration to a view:

![A diagram in seven steps. The group ThemeSpacing declares the tokens small, with the default value 4, and medium, with the default value 8. The theme Compact sets small to 6. The theme manager selects this theme. SwiftUI, UIKit and AppKit views get it. A view accesses theme.spacing.small. ThemeValues finds the value 6 in the theme, for medium it would use the default value 8. The view uses the value 6.](how-themes-work)

1. **Declare tokens:** A ``/Theming/ThemeTokenGroup`` contains tokens of the same kind. A ``/Theming/ThemeToken`` has a name and can have a default value, but it does not know the value of a theme. ``/Theming/ThemeColors`` and ``/Theming/ThemeFonts`` are part of the library, groups like `ThemeSpacing` are your own.
2. **Set values:** A ``/Theming/Theme`` contains the values. It has to set all tokens without a default value. The others are only needed if they should differ from their default value.
3. **Select a theme:** The ``/Theming/ThemeManager`` knows the selected theme. Views update if you select another one.
4. **Get the theme:** SwiftUI views read the theme from the environment, UIKit views from their traits and AppKit views from `effectiveTheme`. See <doc:UIKitAndAppKit>.
5. **Access a token:** `theme.spacing` returns ``/Theming/ThemeValues``, which connect a group with a theme. That is why you can write `theme.spacing.small`, although `small` is declared in `ThemeSpacing`.
6. **Find the value:** The value of the theme is used. If there is none, the default value is used. If there is no default value either, this is a programmer error and the app crashes.
7. **Use it:** The result is a regular value, in this case a `CGFloat`. You can pass it to the existing modifiers of SwiftUI, for example `padding(_:)`.

## How a Value Is Found

This diagram shows steps 5 to 7 in more detail:

![A flow diagram. A view accesses theme.spacing.small. ThemeValues finds the token small, which has the default value 4. If the theme has a value, in this case 6, it is used. Otherwise, the default value 4 is used. If there is no default value either, the app crashes. The function output(for:) converts the value that was found. A CGFloat of ThemeSpacing stays the same, a ThemeFont of ThemeFonts becomes a Font. The view uses the value 6.](how-values-are-found)

- **The theme comes first:** The default value is only used if the theme does not set the token.
- **A missing value is a programmer error:** The app crashes, and the message contains the names of the token, its group and the theme. Set the value in all themes or add a default value to the token.
- **You can get a different type than you set:** You set a ``/Theming/ThemeFont`` in the theme, but `theme.fonts.body` returns a `Font`. Your own groups can convert their values as well, see ``/Theming/ThemeTokenGroup/output(for:)``.

Tokens that are only known at runtime do not crash. If the theme does not contain the name, `theme.spacing["hero"]` returns `nil`.

See <doc:CustomTokens> for how to define your own groups.
