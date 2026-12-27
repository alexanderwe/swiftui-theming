import SwiftUI
import Theming

struct CardView: View {
    // MARK: - Environment Properties
    @Environment(\.theme) private var theme

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading) {
            Text("Hello World")
                .font(.headline)
            Text("This card uses custom tokens")
        }
        .background(.quaternary)
    }
}
