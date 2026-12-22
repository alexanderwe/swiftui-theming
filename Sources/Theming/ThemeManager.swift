//
//  ThemeManager.swift
//  Theming
//
//  Created by Weiß, Alexander on 28.12.24.
//

public import Observation
public import SwiftUI

/// Manages the currently available theme in the app.
///
/// Use ``SwiftUI/Scene/withThemeManager(themeManager:)`` in order to set a ``ThemeManager`` instance to a ``SwiftUI/Scene``.
/// ```swift
/// @main
/// struct ThemingDemoApp: App {
///    // MARK: - State Properties
///    @State var myThemeManager: ThemeManager = ThemeManager(initialTheme: .default)
///
///    // MARK: - Body
///    var body: some Scene {
///        WindowGroup {
///            ContentView()
///        }
///        .withThemeManager(themeManager: myThemeManager)
///    }
/// }
/// ```
@Observable
@MainActor
public class ThemeManager {
    /// The selected theme.
    public var selectedTheme: Theme

    /// Create a new theme manager instance.
    ///
    /// - Parameters:
    ///   - initialTheme: The theme that is initially selected.
    public init(initialTheme: Theme) {
        self.selectedTheme = initialTheme
    }

    /// Runs a closure with the selected theme, immediately and after every theme change.
    ///
    /// Use this method to connect UIKit or AppKit code to the theme manager. It is sufficient to do this once per window in UIKit
    /// and once for the app in AppKit. The observation ends when `target` is deallocated.
    ///
    /// ```swift
    /// // UIKit
    /// themeManager.observe(window) { window, theme in
    ///     window.traitOverrides.theme = theme
    /// }
    ///
    /// // AppKit
    /// themeManager.observe(NSApplication.shared) { app, theme in
    ///     app.theme = theme
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - target: The object to update. It is not retained and is passed to the closure to avoid retain cycles.
    ///   - apply: The closure that applies the theme to the target.
    public func observe<Target: AnyObject & Sendable>(
        _ target: Target,
        apply: @escaping @MainActor (_ target: Target, _ theme: Theme) -> Void
    ) {
        let theme = withObservationTracking {
            selectedTheme
        } onChange: { [weak self, weak target] in
            Task { @MainActor in
                guard let self, let target else { return }
                self.observe(target, apply: apply)
            }
        }
        apply(target, theme)
    }
}

extension View {
    /// Decorate a view with a theme manager.
    ///
    /// Use this method if there is no SwiftUI scene, for example if the view is hosted in a `UIHostingController` or
    /// `NSHostingView`. Otherwise, prefer ``SwiftUI/Scene/withThemeManager(themeManager:)``.
    ///
    /// - Parameters:
    ///   - themeManager: Theme manager to be used for theming this view.
    /// - Returns: A new themed view.
    public func withThemeManager(themeManager: ThemeManager) -> some View {
        modifier(ThemeManagerModifier(themeManager: themeManager))
    }
}

// MARK: - ThemeManagerModifier
struct ThemeManagerModifier: ViewModifier {
    // MARK: - Properties
    let themeManager: ThemeManager

    // MARK: - Body
    func body(content: Content) -> some View {
        content
            .environment(themeManager)
            .environment(\.theme, themeManager.selectedTheme)
    }
}

extension Scene {
    /// Decorate a scene with a theme manager.
    ///
    /// Use this method to enable a scene to be themed. It will enable children to access the ``ThemeManager`` and the currently
    /// selected ``Theme`` instance in the Environment:
    ///
    /// ```swift
    /// import Theming
    ///
    /// struct MyView: View {
    ///    @Environment(\.theme) private var theme
    ///    @Environment(ThemeManager.self) private var themeManager
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - themeManager: Theme manager to be used for theming this scene.
    /// - Returns: A new themed scene.
    public func withThemeManager(themeManager: ThemeManager) -> some Scene {
        ThemedScene(themeManager: themeManager) { self }
    }
}

// MARK: - ThemedScene
struct ThemedScene<Content: Scene>: Scene {
    // MARK: - State Properties
    /// The theme manager for this scene.
    @State private var themeManager: ThemeManager

    // MARK: - Properties
    /// The scene content
    private let scene: Content

    // MARK: - Initializer
    init(
        themeManager: ThemeManager,
        @SceneBuilder content: () -> Content
    ) {
        self._themeManager = State(initialValue: themeManager)
        self.scene = content()
    }

    // MARK: - Body
    var body: some Scene {
        scene
            .environment(themeManager)
            .environment(\.theme, themeManager.selectedTheme)
    }
}
