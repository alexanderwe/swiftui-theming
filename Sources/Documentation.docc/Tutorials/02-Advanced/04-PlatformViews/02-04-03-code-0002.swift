import SwiftUI
import Theming

struct PlatformCardView: NSViewRepresentable {
    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}
