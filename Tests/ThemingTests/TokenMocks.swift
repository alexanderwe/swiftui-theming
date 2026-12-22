//
//  TokenMocks.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

import SwiftUI
import Theming

// MARK: - Mocked Token Groups
struct ThemeSpacing: ThemeTokenGroup {
    var values: [ThemeToken<ThemeSpacing>: CGFloat]

    var small: Token { Token("small", default: 1) }
    var medium: Token { Token("medium", default: 2) }
}

/// Shares its value type and a token name with ``ThemeSpacing``.
struct ThemeRadius: ThemeTokenGroup {
    var values: [ThemeToken<ThemeRadius>: CGFloat]

    var small: Token { Token("small", default: 3) }
}

/// Stores a different type than the one a theme returns.
struct ThemeAnimation: ThemeTokenGroup {
    var values: [ThemeToken<ThemeAnimation>: Double]

    var short: Token { Token("short", default: 0.25) }

    static func output(for value: Double) -> Animation {
        .linear(duration: value)
    }
}

extension Theme {
    var animation: GroupValues<ThemeAnimation> { self[ThemeAnimation.self] }
    var spacing: GroupValues<ThemeSpacing> { self[ThemeSpacing.self] }
    var radius: GroupValues<ThemeRadius> { self[ThemeRadius.self] }
}

// MARK: - Mocked Colors
extension ThemeColors {
    var primaryGroupedBackground: Token { Token("primaryGroupedBackground") }
}

// MARK: - Mocked Fonts
extension ThemeFonts {
    var price: Token { Token("price", default: .system(.title)) }
}

// MARK: - Mocked Themes
extension Color {
    static let mockRed: Color = Color(red: 1, green: 0, blue: 0)
    static let mockBlue: Color = Color(red: 0, green: 0, blue: 1)
}

extension ThemeColor {
    /// A theme color that can be created on every platform. There is no light mode on watchOS.
    static func mock(light: Color, dark: Color) -> ThemeColor {
        #if os(watchOS)
        ThemeColor(darkColor: dark, darkHighContrast: dark)
        #else
        ThemeColor(lightColor: light, darkColor: dark)
        #endif
    }
}

extension Theme {
    static let red: Theme = .mock(name: "Red", color: .mockRed, spacing: 4)
    static let blue: Theme = .mock(name: "Blue", color: .mockBlue, spacing: 10)

    static func mock(name: String, color: Color, spacing: CGFloat) -> Theme {
        Theme(name: name) {
            ThemeColors([\.primaryGroupedBackground: .mock(light: color, dark: color)])
            ThemeFonts([\.body: .custom("Courier", size: spacing * 2, relativeTo: .body)])
            ThemeSpacing([\.small: spacing, \.medium: spacing * 2])
        }
    }
}

// MARK: - Helper
/// Waits until a condition is met, since UI frameworks apply changes asynchronously.
@MainActor
func eventually(_ condition: () -> Bool) async -> Bool {
    for _ in 0 ..< 150 {
        if condition() { return true }
        try? await Task.sleep(for: .milliseconds(20))
    }
    return condition()
}

#if os(iOS) || os(macOS)
/// Reads the color of a single pixel, without making the UI framework resolve any dynamic colors.
///
/// - Returns: The red, green and blue components, each either 0 or 1. For example "101" for magenta.
@MainActor
func pixel(of layer: CALayer?, x: CGFloat, y: CGFloat) -> String? {
    var pixel: [UInt8] = [0, 0, 0, 0]
    guard let layer,
          let space = CGColorSpace(name: CGColorSpace.sRGB),
          let context = CGContext(
              data: &pixel,
              width: 1,
              height: 1,
              bitsPerComponent: 8,
              bytesPerRow: 4,
              space: space,
              bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
          )
    else { return nil }

    context.translateBy(x: -x, y: -y)
    layer.render(in: context)
    return pixel[0 ..< 3].map { $0 > 160 ? "1" : "0" }.joined()
}
#endif
