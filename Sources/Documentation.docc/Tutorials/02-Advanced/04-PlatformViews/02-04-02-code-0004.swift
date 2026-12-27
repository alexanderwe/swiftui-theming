import SwiftUI
import Theming

struct PlatformCardView: UIViewRepresentable {
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    func updateUIView(_ uiView: CardUIView, context: Context) {
        uiView.traitOverrides.theme = context.environment.theme
    }

    func sizeThatFits(_: ProposedViewSize, uiView: CardUIView, context _: Context) -> CGSize? {
        uiView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize)
    }
}
