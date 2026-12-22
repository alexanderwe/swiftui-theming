import Theming

// MARK: - Available Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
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
}
