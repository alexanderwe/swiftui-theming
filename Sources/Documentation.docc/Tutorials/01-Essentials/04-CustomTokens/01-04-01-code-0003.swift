import SwiftUI
import Theming

// MARK: - Spacing
struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 4) }
    var medium: Token { Token("medium", default: 8) }
    var large: Token { Token("large", default: 16) }
}

// MARK: - Theme
extension Theme {
    var spacing: ThemeValues<ThemeSpacing> { self[ThemeSpacing.self] }
}
