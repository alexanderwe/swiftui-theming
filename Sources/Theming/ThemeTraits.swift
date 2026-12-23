//
//  ThemeTraits.swift
//  Theming
//
//  Created by Weiß, Alexander on 03.01.25.
//

import SwiftUI
#if os(visionOS) || os(iOS)
import UIKit
#endif

// MARK: - ThemeTraits
/// Traits important for a theme.
struct ThemeTraits: Hashable, Sendable {
    /// Whether light or dark mode is active.
    let colorScheme: ColorScheme

    /// Whether high contrast is enabled.
    let colorSchemeContrast: ColorSchemeContrast

    #if os(visionOS) || os(iOS)
    /// The interface level, for example elevated in sheets.
    let interfaceLevel: UIUserInterfaceLevel
    #endif

    #if os(visionOS) || os(iOS)
    init(
        colorScheme: ColorScheme,
        colorSchemeContrast: ColorSchemeContrast = .standard,
        interfaceLevel: UIUserInterfaceLevel = .base
    ) {
        self.colorScheme = colorScheme
        self.colorSchemeContrast = colorSchemeContrast
        self.interfaceLevel = interfaceLevel
    }
    #elseif os(watchOS) || os(tvOS) || os(macOS)
    init(
        colorScheme: ColorScheme,
        colorSchemeContrast: ColorSchemeContrast = .standard
    ) {
        self.colorScheme = colorScheme
        self.colorSchemeContrast = colorSchemeContrast
    }
    #endif
}

extension EnvironmentValues {
    /// The traits important for themes.
    var themeTraits: ThemeTraits {
        #if os(visionOS) || os(iOS)
        return ThemeTraits(
            colorScheme: self.colorScheme,
            colorSchemeContrast: self.colorSchemeContrast,
            interfaceLevel: self.userInterfaceLevel
        )
        #elseif os(watchOS) || os(tvOS) || os(macOS)
        return ThemeTraits(colorScheme: self.colorScheme, colorSchemeContrast: self.colorSchemeContrast)
        #endif
    }
}
