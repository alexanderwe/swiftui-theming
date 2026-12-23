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

            #if os(iOS) || os(visionOS)
            ThemeFonts([
                ...,
            ])
            #elseif os(macOS)
            ThemeFonts([
                ...,
            ])
            #elseif os(watchOS)
            ThemeFonts([
                ...,
            ])
            #endif
        }
    }
}
