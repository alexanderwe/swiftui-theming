//
//  EnvironmentValues+Theming.swift
//  Theming
//
//  Created by Weiß, Alexander on 28.12.24.
//

public import SwiftUI
#if canImport(UIKit) && !os(watchOS)
import UIKit
#endif

// MARK: - Interface Level
#if os(iOS) || os(visionOS)
struct UserInterfaceLevel: UITraitBridgedEnvironmentKey {
    static let defaultValue: UIUserInterfaceLevel = .base

    static func read(from traitCollection: UITraitCollection) -> UIUserInterfaceLevel {
        traitCollection.userInterfaceLevel
    }

    static func write(to mutableTraits: inout any UIMutableTraits, value: UIUserInterfaceLevel) {
        mutableTraits.userInterfaceLevel = value
    }
}

extension EnvironmentValues {
    /// The current interface level for this environment.
    var userInterfaceLevel: UIUserInterfaceLevel {
        self[UserInterfaceLevel.self]
    }
}
#endif

// MARK: - Theme
extension EnvironmentValues {
    /// The currently active theme in this environment.
    ///
    /// Use ``SwiftUI/Scene/withThemeManager(themeManager:)`` to set it. SwiftUI views inside of UIKit views use the theme of the
    /// surrounding trait collection by default.
    ///
    /// ```swift
    /// struct CardView: View {
    ///     @Environment(\.theme) private var theme
    ///
    ///     var body: some View {
    ///         Text("Hello World")
    ///             .foregroundStyle(theme.colors.primaryLabel)
    ///     }
    /// }
    /// ```
    ///
    /// - Important: Accessing a value of the theme without setting a theme first is a programmer error.
    public var theme: Theme {
        get {
            #if canImport(UIKit) && !os(watchOS)
            swiftUITheme ?? self[UIKitTheme.self] ?? .missing
            #else
            swiftUITheme ?? .missing
            #endif
        }
        set {
            swiftUITheme = newValue.isMissing ? nil : newValue
        }
    }

    /// The theme set in SwiftUI.
    ///
    /// Must not be bridged to UIKit. SwiftUI replaces bridged values with the traits of the window at the root of every scene and
    /// sheet, which would remove a theme that is set on the scene.
    @Entry private var swiftUITheme: Theme?
}

#if canImport(UIKit) && !os(watchOS)
/// The theme set in UIKit.
struct UIKitTheme: UITraitBridgedEnvironmentKey {
    static let defaultValue: Theme? = nil

    static func read(from traitCollection: UITraitCollection) -> Theme? {
        traitCollection.theme
    }

    static func write(to mutableTraits: inout any UIMutableTraits, value: Theme?) {
        mutableTraits.theme = value
    }
}
#endif
