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
