import SwiftUI
import Theming

struct ContentView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        Text("Hello World")
            .font(theme.fonts.largeTitle)
            .fontWeight(.bold)
            .foregroundStyle(theme.colors.primaryLabel)
    }
}
