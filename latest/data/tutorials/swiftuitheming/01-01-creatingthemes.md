<!--
{
  "documentType" : "tutorial",
  "framework" : "SwiftUITheming",
  "identifier" : "/tutorials/SwiftUITheming/01-01-CreatingThemes",
  "metadataVersion" : "0.1.0",
  "title" : "Create your first theme"
}
-->

# Create your first theme

Learn how to create and organize themes effectively in your application.

## Section 1: Create a theme

Take the initial steps to make your app themeable.

### Step 1

Create a new SwiftUI View file named `Themes.swift`. This file will serve as the central location for all the themes used in your app.

### Step 2

Each theme has a name and consists of colors and, optionally, fonts and your own tokens such as spacings. If you do not define any fonts, Apple’s default fonts are used.

### Step 3

To gain better control over theme creation, use dedicated methods for each theme. This approach is similar to implementing a factory method.

*Themes.swift*

```
import Theming

// MARK: - Available Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
}

// MARK: - Theme creation
extension Theme {
    private static func createDefaultTheme() -> Theme {}
}
```

### Step 4

With the foundational setup complete, proceed to define your colors. Start by creating a new file named `ThemeColors.swift`. This file will define all the colors your app supports, typically derived from your app’s design guidelines. Add `@ThemeToken` to each color. A token is uniquely identified by its name, which is the name of the property.
            
            >     Note: Xcode asks you to allow the macros of this package the first time you use them. Click the error message and select **Trust & Enable**.

*ThemesColors.swift*

```
import Theming

extension ThemeColors {
    /// The color for a primary label.
    @ThemeToken var primaryLabel: ThemeColor

    /// The color for a secondary label.
    @ThemeToken var secondaryLabel: ThemeColor

    /// The color for a tertiary label.
    @ThemeToken var tertiaryLabel: ThemeColor

    /// The color for a primary background.
    @ThemeToken var primaryBackground: ThemeColor

    /// The color for a primary background used in a grouped list.
    @ThemeToken var primaryGroupedBackground: ThemeColor
}
```

### Step 5

Next, create the theme and give it a meaningful name. Use `ThemeColors` to set the value of each color.

### Step 6

If your app supports multiple platforms, you may need to define different colors, as not all color variants are available across every platform. This also allows you to define distinct color sets tailored to each platform.

### Step 7

If you want to test your themes with SwiftUI previews, you can use the built-in preview traits.

*Themes.swift*

```
import Theming

// MARK: - Available Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
}

// MARK: - Previews
#Preview("Preview a theme", traits: .withTheme(.default)) {
    Text("Hello, World!")
        .foregroundStyle(.themeColor(for: \.primaryLabel))
}

#Preview(
    "Preview a theme manager",
    traits: .withThemeManager(ThemeManager(initialTheme: .default))
) {
    Text("Hello, World!")
        .foregroundStyle(.themeColor(for: \.primaryLabel))
}
```