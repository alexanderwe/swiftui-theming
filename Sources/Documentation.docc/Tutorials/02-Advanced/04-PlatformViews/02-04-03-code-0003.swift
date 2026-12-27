import SwiftUI
import Theming

#if canImport(UIKit)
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
#elseif canImport(AppKit)
struct PlatformCardView: NSViewRepresentable {
    func makeNSView(context _: Context) -> CardNSView {
        CardNSView()
    }

    func updateNSView(_ nsView: CardNSView, context: Context) {
        nsView.theme = context.environment.theme
    }
}
#endif
