import SwiftUI

struct PlatformCardView: UIViewRepresentable {
    func makeUIView(context _: Context) -> CardUIView {
        CardUIView()
    }

    func updateUIView(_: CardUIView, context _: Context) {}
}
