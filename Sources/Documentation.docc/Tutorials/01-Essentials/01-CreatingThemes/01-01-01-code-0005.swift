import Theming

// MARK: - Available Themes
extension Theme {
    static let `default`: Theme = .createDefaultTheme()
}

// MARK: - Theme creation
extension Theme {
    private static func createDefaultTheme() -> Theme {
        Theme(name: "Default") {
            #if os(iOS) || os(visionOS)
            ThemeColors([
                ...define iOS and visionOS colors,
            ])
            #elseif os(watchOS)
            ThemeColors([
                ...define watchOS colors,
            ])
            #elseif os(macOS) || os(tvOS)
            ThemeColors([
                ...define macOS and tvOS colors,
            ])
            #endif
        }
    }
}
