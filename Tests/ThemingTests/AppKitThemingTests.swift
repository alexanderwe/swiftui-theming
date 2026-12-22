//
//  AppKitThemingTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import SwiftUI
import Testing
@testable import Theming

@MainActor
@Suite(.serialized)
struct AppKitThemingTests {
    // MARK: - Mocks
    final class UpdateLayerView: NSView {
        var color: NSColor = .clear
        override var wantsUpdateLayer: Bool { true }
        override func updateLayer() { layer?.backgroundColor = color.cgColor }
    }

    final class RecordingView: NSView {
        var spacing: CGFloat?
        var drawnColor: NSColor?

        override func layout() {
            super.layout()
            spacing = effectiveTheme?.spacing.small
        }

        override func draw(_: NSRect) {
            drawnColor = NSColor.themeColor(for: \.primaryGroupedBackground, in: self).usingColorSpace(.sRGB)
        }
    }

    /// Properties of the library must not prevent views from having properties with the same name.
    final class ViewWithOwnTheme: NSView {
        let theme: String = "Own"
        let effectiveTheme: String = "Own"
    }

    final class RecordingViewController: NSViewController {
        var spacing: CGFloat?

        override func loadView() { view = NSView() }

        override func viewDidLayout() {
            super.viewDidLayout()
            spacing = view.effectiveTheme?.spacing.small
        }
    }

    struct RepresentedView: NSViewRepresentable {
        let view: RecordingView

        func makeNSView(context _: Context) -> RecordingView { view }
        func updateNSView(_ nsView: RecordingView, context: Context) { nsView.theme = context.environment.theme }
    }

    final class Recorder {
        var values: [String] = []
    }

    struct HostedView: View {
        @Environment(\.colorScheme) private var colorScheme
        @Environment(\.theme) private var theme
        let recorder: Recorder

        var body: some View {
            let _ = recorder.values.append("\(colorScheme) \(theme.spacing.small)")
            Color.clear
        }
    }

    /// Views that keep showing their old color unless they are updated explicitly.
    enum ColoredView: CaseIterable {
        case textField, textFieldWithOwnAppearance, box, scrollView, tableView, textView, imageView, button, updateLayer

        @MainActor
        func make() -> NSView {
            let symbol = NSImage(systemSymbolName: "square.fill", accessibilityDescription: nil)?
                .withSymbolConfiguration(NSImage.SymbolConfiguration(pointSize: 40, weight: .black)) ?? NSImage()

            switch self {
            case .textField, .textFieldWithOwnAppearance:
                let view = NSTextField(labelWithString: "")
                view.drawsBackground = true
                view.backgroundColor = .themeColor(for: \.primaryGroupedBackground, in: view)
                view.appearance = self == .textField ? nil : NSAppearance(named: .darkAqua)
                return view
            case .box:
                let view = NSBox()
                view.boxType = .custom
                view.borderWidth = 0
                view.fillColor = .themeColor(for: \.primaryGroupedBackground, in: view)
                return view
            case .scrollView:
                let view = NSScrollView()
                view.backgroundColor = .themeColor(for: \.primaryGroupedBackground, in: view)
                return view
            case .tableView:
                let tableView = NSTableView()
                tableView.backgroundColor = .themeColor(for: \.primaryGroupedBackground, in: tableView)
                let view = NSScrollView()
                view.documentView = tableView
                return view
            case .textView:
                let view = NSTextView.scrollableTextView()
                (view.documentView as? NSTextView).map {
                    $0.backgroundColor = .themeColor(for: \.primaryGroupedBackground, in: $0)
                }
                return view
            case .imageView:
                let view = NSImageView(image: symbol)
                view.contentTintColor = .themeColor(for: \.primaryGroupedBackground, in: view)
                return view
            case .button:
                let view = NSButton(image: symbol, target: nil, action: nil)
                view.isBordered = false
                view.contentTintColor = .themeColor(for: \.primaryGroupedBackground, in: view)
                return view
            case .updateLayer:
                let view = UpdateLayerView()
                view.color = .themeColor(for: \.primaryGroupedBackground, in: view)
                return view
            }
        }
    }

    /// Shows a view in a window outside of the visible screen area.
    private func makeWindow(_ view: NSView) -> NSWindow {
        NSApplication.shared.setActivationPolicy(.prohibited)
        let root = NSView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        root.wantsLayer = true
        view.frame = root.bounds
        root.addSubview(view)

        let window = NSWindow(
            contentRect: CGRect(x: -20000, y: -20000, width: 50, height: 50),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isReleasedWhenClosed = false
        window.contentView = root
        window.orderFrontRegardless()
        return window
    }

    /// The color the majority of pixels in the window has. Does not make AppKit resolve any dynamic colors.
    private func visibleColor(in window: NSWindow) -> Color? {
        guard let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(
                  data: nil,
                  width: 50,
                  height: 50,
                  bitsPerComponent: 8,
                  bytesPerRow: 200,
                  space: space,
                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
              ),
              let pixels = context.data?.assumingMemoryBound(to: UInt8.self)
        else { return nil }

        window.contentView?.layer?.render(in: context)

        let offsets = stride(from: 0, to: 50 * 200, by: 4)
        let red = offsets.count { pixels[$0] > 180 && pixels[$0 + 2] < 90 }
        let blue = offsets.count { pixels[$0 + 2] > 180 && pixels[$0] < 90 }
        return max(red, blue) < 100 ? nil : red > blue ? .mockRed : .mockBlue
    }

    // MARK: - Tests
    @Test("Colors set once follow the theme", arguments: ColoredView.allCases)
    func automaticColorUpdate(coloredView: ColoredView) async {
        // Given
        let themeManager = ThemeManager(initialTheme: .red)
        let window = makeWindow(coloredView.make())
        defer { window.close() }
        themeManager.observe(window) { $0.theme = $1 }
        #expect(await eventually { visibleColor(in: window) == .mockRed })

        // When
        themeManager.selectedTheme = .blue

        // Then
        #expect(await eventually { visibleColor(in: window) == .mockBlue })
        #expect(window.appearance == nil)
    }

    @Test("Views that are not part of a window follow the theme", arguments: ColoredView.allCases)
    func detachedViews(coloredView: ColoredView) async throws {
        // Given
        let app = NSApplication.shared
        app.theme = .red
        defer { app.theme = nil }
        let view = coloredView.make()
        let recordingView = RecordingView(frame: CGRect(x: 0, y: 0, width: 1, height: 1))
        view.addSubview(recordingView)
        let window = makeWindow(view)
        defer { window.close() }
        #expect(await eventually { visibleColor(in: window) == .mockRed && recordingView.spacing == 4 })

        // When
        let root = try #require(view.superview)
        view.removeFromSuperview()
        app.theme = .blue
        root.addSubview(view)

        // Then
        #expect(await eventually { visibleColor(in: window) == .mockBlue && recordingView.spacing == 10 })
    }

    @Test("Layout and drawing follow the theme")
    func automaticLayoutAndDrawing() async {
        // Given
        let view = RecordingView()
        let window = makeWindow(view)
        defer { window.close() }
        window.theme = .red
        #expect(await eventually { view.spacing == 4 && view.drawnColor?.redComponent == 1 })

        // When
        window.theme = .blue

        // Then
        #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })

        // When
        window.theme = window.theme?.adding { ThemeSpacing([\.small: 11]) }

        // Then
        #expect(await eventually { view.spacing == 11 })
    }

    @Test("View controllers follow the theme")
    func viewController() async {
        // Given
        let viewController = RecordingViewController()
        let window = makeWindow(viewController.view)
        defer { window.close() }
        window.theme = .red
        #expect(await eventually { viewController.spacing == 4 })

        // When
        window.theme = .blue

        // Then
        #expect(await eventually { viewController.spacing == 10 })
    }

    @Test("The theme is inherited from superview, window and app")
    func inheritance() {
        // Given
        let app = NSApplication.shared
        defer { app.theme = nil }
        let view = NSView()
        let window = makeWindow(view)
        defer { window.close() }
        #expect(view.effectiveTheme == nil)

        // Then
        app.theme = .red
        #expect(view.effectiveTheme == .red)
        #expect(window.effectiveTheme == .red)
        #expect(view.theme == nil)

        window.theme = .blue
        #expect(view.effectiveTheme == .blue)
        #expect(app.effectiveTheme == .red)

        view.superview?.theme = .red
        #expect(view.effectiveTheme == .red)
        #expect(window.effectiveTheme == .blue)

        view.superview?.theme = nil
        window.theme = nil
        app.theme = .blue
        #expect(view.effectiveTheme == .blue)

        // The environment of SwiftUI views without a theme
        window.theme = .missing
        #expect(window.theme == nil)
    }

    @Test("Views follow the theme of the place they are moved to")
    func movingViews() async {
        // Given
        let view = RecordingView()
        let window = makeWindow(view)
        let otherWindow = makeWindow(NSView())
        defer {
            window.close()
            otherWindow.close()
        }
        window.theme = .red
        otherWindow.theme = .blue
        #expect(await eventually { view.spacing == 4 })

        // When
        otherWindow.contentView?.addSubview(view)

        // Then
        #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })
    }

    @Test("Sheets and popovers inherit the theme of their window")
    func sheetsAndPopovers() async throws {
        // Given
        let window = makeWindow(NSView())
        defer { window.close() }
        window.theme = .red
        let contentView = try #require(window.contentView)

        // When
        let popoverView = RecordingView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
        let popover = NSPopover()
        popover.contentViewController = NSViewController()
        popover.contentViewController?.view = popoverView
        popover.animates = false
        popover.show(relativeTo: contentView.bounds, of: contentView, preferredEdge: .maxY)

        // Then
        #expect(await eventually { popoverView.spacing == 4 })
        popover.close()

        // When
        let sheetView = RecordingView()
        let sheet = makeWindow(sheetView)
        sheet.orderOut(nil)
        #expect(sheetView.effectiveTheme == nil)
        window.beginSheet(sheet) { _ in }

        // Then
        #expect(await eventually { sheetView.spacing == 4 })
        window.theme = .blue
        #expect(await eventually { sheetView.spacing == 10 })
        window.endSheet(sheet)
    }

    @Test("Views embedded in SwiftUI use the theme of the environment")
    func representedView() async {
        // Given
        let themeManager = ThemeManager(initialTheme: .red)
        let view = RecordingView()
        let window = makeWindow(
            NSHostingView(rootView: RepresentedView(view: view).withThemeManager(themeManager: themeManager))
        )
        defer { window.close() }
        #expect(await eventually { view.spacing == 4 && view.drawnColor?.redComponent == 1 })

        // When
        themeManager.selectedTheme = .blue

        // Then
        #expect(await eventually { view.spacing == 10 && view.drawnColor?.blueComponent == 1 })
    }

    @Test("Hosted SwiftUI views follow the selected theme and never see another color scheme")
    func hostedSwiftUI() async {
        // Given
        let themeManager = ThemeManager(initialTheme: .red)
        let recorder = Recorder()
        let view = NSHostingView(rootView: HostedView(recorder: recorder).withThemeManager(themeManager: themeManager))
        view.appearance = NSAppearance(named: .aqua)
        _ = view.effectiveTheme
        let window = makeWindow(view)
        defer { window.close() }
        themeManager.observe(window) { $0.theme = $1 }
        #expect(await eventually { recorder.values.last == "light 4.0" })

        // When
        themeManager.selectedTheme = .blue

        // Then
        #expect(await eventually { recorder.values.last == "light 10.0" })
        #expect(recorder.values.allSatisfy { $0.hasPrefix("light") })
    }

    @Test("Views are not retained")
    func memory() {
        // Given
        weak var weakView: NSView?
        let window = makeWindow(NSView())
        defer { window.close() }

        // When
        autoreleasepool {
            let view = NSView()
            weakView = view
            _ = NSColor.themeColor(for: \.primaryGroupedBackground, in: view)
            view.theme = .red
            window.contentView?.addSubview(view)
            view.removeFromSuperview()
        }

        // Then
        #expect(weakView == nil)
        window.theme = .blue
    }

    @Test("Views can have their own properties with the same name")
    func ownProperties() {
        let view = ViewWithOwnTheme()
        #expect(view.theme == "Own")
        #expect(view.effectiveTheme == "Own")
        (view as NSView).theme = .red
        #expect((view as NSView).effectiveTheme == .red)
    }

    @Test("Colors follow the appearance", arguments: [(NSAppearance.Name.aqua, 1.0), (.darkAqua, 0.0)])
    func appearance(name: NSAppearance.Name, expectedRed: CGFloat) throws {
        // Given
        let theme = Theme(name: "Adaptive") {
            ThemeColors([\.primaryGroupedBackground: ThemeColor(lightColor: .mockRed, darkColor: .mockBlue)])
        }
        let view = NSView()
        view.theme = theme
        let color = NSColor.themeColor(for: \.primaryGroupedBackground, in: view)

        // When
        var resolvedColor: NSColor?
        try #require(NSAppearance(named: name)).performAsCurrentDrawingAppearance {
            resolvedColor = color.usingColorSpace(.sRGB)
        }

        // Then
        #expect(resolvedColor?.redComponent == expectedRed)
    }

    @Test("Appearance names are mapped to traits")
    func appearanceTraits() {
        #expect(NSAppearance.themeTraits(for: .aqua) == ThemeTraits(colorScheme: .light))
        #expect(NSAppearance.themeTraits(for: .darkAqua) == ThemeTraits(colorScheme: .dark))
        #expect(
            NSAppearance.themeTraits(for: .accessibilityHighContrastAqua)
                == ThemeTraits(colorScheme: .light, colorSchemeContrast: .increased)
        )
        #expect(
            NSAppearance.themeTraits(for: .accessibilityHighContrastDarkAqua)
                == ThemeTraits(colorScheme: .dark, colorSchemeContrast: .increased)
        )
    }

    @Test("Colors can be resolved on any thread")
    func backgroundThread() async {
        // Given
        let view = NSView()
        let color = NSColor.themeColor(for: \.primaryGroupedBackground, in: view)
        #expect(color.usingColorSpace(.sRGB)?.alphaComponent == 0)
        view.theme = .blue

        // When
        let blueComponent = await Task.detached { color.usingColorSpace(.sRGB)?.blueComponent }.value

        // Then
        #expect(blueComponent == 1)
    }

    @Test("Fonts of the theme are available as NSFont")
    func platformFont() {
        // Given
        let view = NSView()
        #expect(NSFont.themeFont(for: \.body, in: view) == .preferredFont(forTextStyle: .body))
        view.theme = .red

        // Then
        #expect(NSFont.themeFont(for: \.body, in: view).familyName == "Courier")
        #expect(NSFont.themeFont(for: \.body, in: view).pointSize == 8)
        #expect(NSFont.themeFont(for: \.price, in: view) == .preferredFont(forTextStyle: .title1))
        #expect(NSFont.themeFont(for: \.price, in: NSView()) == .preferredFont(forTextStyle: .title1))
        #expect(ThemeFont.system(.largeTitle).nsFont(for: .body) == .preferredFont(forTextStyle: .largeTitle))
    }
}
#endif
