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

            ThemeFonts([
                \.largeTitle: .custom("CustomFont-Regular", size: 34, relativeTo: .largeTitle),
                \.title: .custom("CustomFont-Regular", size: 28, relativeTo: .title),
                \.title2: .custom("CustomFont-Regular", size: 22, relativeTo: .title2),
                \.title3: .custom("CustomFont-Regular", size: 20, relativeTo: .title3),
                \.headline: .custom("CustomFont-Regular", size: 17, relativeTo: .headline),
                \.body: .custom("CustomFont-Regular", size: 17, relativeTo: .body),
                \.callout: .custom("CustomFont-Regular", size: 16, relativeTo: .callout),
                \.subheadline: .custom("CustomFont-Regular", size: 15, relativeTo: .subheadline),
                \.footnote: .custom("CustomFont-Regular", size: 13, relativeTo: .footnote),
                \.caption: .custom("CustomFont-Regular", size: 12, relativeTo: .caption),
                \.caption2: .custom("CustomFont-Regular", size: 11, relativeTo: .caption2),
                \.price: .custom("CustomFont-Bold", size: 28, relativeTo: .title),
            ])
        }
    }
}
