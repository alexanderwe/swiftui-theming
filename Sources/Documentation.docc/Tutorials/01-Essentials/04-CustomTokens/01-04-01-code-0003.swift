import SwiftUI
import Theming

// MARK: - Spacing
@ThemeTokenGroup
struct ThemeSpacing {
    @ThemeToken var small: CGFloat = 4
    @ThemeToken var medium: CGFloat = 8
    @ThemeToken var large: CGFloat = 16
}

// MARK: - Theme
extension Theme {
    @ThemeEntry var spacing: ThemeSpacing
}
