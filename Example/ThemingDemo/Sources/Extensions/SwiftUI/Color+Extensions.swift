//
//  Color+Extensions.swift
//  ThemingDemo
//
//  Created by Alexander Weiß on 23.12.26.
//

import SwiftUI

extension Color {
    /// Create an opaque color from a hexadecimal number, the format that most design tools use.
    ///
    /// ```swift
    /// Color(hex: 0x0B5CD6)
    /// ```
    ///
    /// - Parameters:
    ///   - hex: The red, green and blue components in the format `0xRRGGBB`.
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
