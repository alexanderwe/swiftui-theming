<!--
{
  "documentType" : "tutorial",
  "framework" : "SwiftUITheming",
  "identifier" : "/tutorials/SwiftUITheming/01-04-CreatingCustomTokens",
  "metadataVersion" : "0.1.0",
  "title" : "Create custom tokens"
}
-->

# Create custom tokens

Learn how to theme anything besides colors and fonts, such as spacings and corner radii.

## Section 1: Define your tokens

A token is a named value that every theme can set differently. Tokens of the same kind, for example all spacings, belong to a token group.

### Step 1

Create a new file named `ThemeTokens.swift` and add a struct for your spacings. `@ThemeTokenGroup` turns it into a token group and `@ThemeToken` turns its property into a token.

### Step 2

Add the other spacings. The value of a property is the default value of the token. It is used by all themes that do not set the token.

### Step 3

Extend `Theme` with a property for the group and add `@ThemeEntry` to it. This makes the tokens available in your views, for example as `theme.spacing.small`.

### Step 4

Repeat this for every kind of value you want to theme. Here, a second group defines the corner radius of a card.
            
            >     Tip: Tokens are not limited to `CGFloat`. You can use any type that conforms to `Equatable` and `Sendable`, but all tokens of a group need the same type.

*ThemeTokens.swift*

```
import SwiftUI
import Theming

// MARK: - Spacing
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
    @ThemeToken var large: CGFloat = 16
}

// MARK: - Corner Radius
@ThemeTokenGroup
struct ThemeCornerRadius {
    @ThemeToken var card: CGFloat = 8
}

// MARK: - Theme
extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
    @ThemeEntry var cornerRadius: ThemeCornerRadius
}
```

## Section 2: Set the values in your themes

Token groups are part of a theme, just like its colors and fonts.

### Step 1

Start by using your existing code for creating themes.

### Step 2

Add `ThemeSpacing` to the theme and set the tokens you want to change. Tokens you leave out use their default value. In this theme, these are `large` and the corner radius of the card.
            
            >     Important: Using a token that has neither a default value nor a value in the active theme is a programmer error and crashes.

### Step 3

Create a second theme with different values.

*Themes.swift*

```
import Theming

// MARK: - Available Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
    static let custom: Theme = .createCustomTheme()
}

// MARK: - Theme creation
extension Theme {
    private static func createDefaultTheme() -> Theme {
        Theme(name: "Default") {
            ThemeColors([
                ...your colors,
            ])

            ThemeSpacing([\.small: 6, \.medium: 12])
        }
    }

    private static func createCustomTheme() -> Theme {
        Theme(name: "Custom") {
            ThemeColors([
                ...your colors,
            ])

            ThemeSpacing([\.small: 12, \.medium: 24, \.large: 32])
            ThemeCornerRadius([\.card: 32])
        }
    }
}
```

## Section 3: Use the tokens in a view

The values of your tokens work with SwiftUI’s standard modifiers.

### Step 1

Create a new SwiftUI View file named `CardView.swift` and add a simple card.

### Step 2

Read the active theme from the environment.

### Step 3

Use the spacing tokens for the stack and the padding.

### Step 4

Use the corner radius token for the shape of the background.

### Step 5

Add a preview for each theme to compare them. The card uses the values of the custom theme without any changes to the view.

*CardView.swift*

```
import SwiftUI
import Theming

struct CardView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            Text("Hello World")
                .font(.headline)
            Text("This card uses custom tokens")
        }
        .padding(.horizontal, theme.spacing.large)
        .padding(.vertical, theme.spacing.medium)
        .background(.quaternary, in: .rect(cornerRadius: theme.cornerRadius.card))
    }
}

// MARK: - Previews
#Preview("Default", traits: .withTheme(.default)) {
    CardView()
}

#Preview("Custom", traits: .withTheme(.custom)) {
    CardView()
}
```

### Step 6

That’s it! You can now theme anything in your application. To learn how to share values between themes or add tokens at runtime, see the Custom Tokens article in the documentation.