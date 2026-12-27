import SwiftUI
import Theming

struct CardView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            Text("Hello World")
                .font(.headline)
            Text("This card uses custom tokens")
        }
        .padding(.horizontal, theme.spacing.large)
        .padding(.vertical, theme.spacing.medium)
        .background(.quaternary, in: .rect(cornerRadius: theme.cornerRadius.card))
    }
}

// MARK: - Previews
#Preview("Default", traits: .withTheme(.default)) {
    CardView()
}

#Preview("Custom", traits: .withTheme(.custom)) {
    CardView()
}
