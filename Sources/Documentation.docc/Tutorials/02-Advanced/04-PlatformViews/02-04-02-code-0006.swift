import SwiftUI
import Theming

struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme
    @Environment(ThemeManager.self) private var themeManager

    // MARK: - Body
    var body: some View {
        VStack(spacing: theme.spacing.large) {
            Text("Hello SwiftUI")
                .font(theme.fonts.headline)
                .foregroundStyle(theme.colors.primaryLabel)

            PlatformCardView()
                .fixedSize()

            Button("Change theme") {
                themeManager.selectedTheme = themeManager.selectedTheme == .default ? .custom : .default
            }
        }
    }
}
