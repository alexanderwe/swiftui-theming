//
//  AppKitColorTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import SwiftUI
import Testing
@testable import Theming

extension AppKitTests {
    @MainActor
    struct Colors {
        // MARK: - Mocks
        final class UpdateLayerView: NSView {
            var color: NSColor = .clear
            override var wantsUpdateLayer: Bool { true }
            override func updateLayer() { layer?.backgroundColor = color.cgColor }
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

        // MARK: - Helper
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
    }
}
#endif
