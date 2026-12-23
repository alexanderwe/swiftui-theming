//
//  ThemeObserver+AppKit.swift
//  Theming
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
import AppKit
import ObjectiveC
import SwiftUI
import Synchronization

// MARK: - ThemeStorage
/// Stores the themes of the app, windows and views and resolves the inherited ones.
@MainActor
enum ThemeStorage {
    private final class Box {
        let theme: Theme

        init(theme: Theme) {
            self.theme = theme
        }
    }

    private static var key: UInt8 = 0

    static func theme(of object: some ThemeCustomization) -> Theme? {
        (objc_getAssociatedObject(object, &key) as? Box)?.theme
    }

    static func setTheme(_ theme: Theme?, of object: some ThemeCustomization) {
        // The environment of a SwiftUI view without a theme contains the missing theme.
        let theme = theme?.isMissing == true ? nil : theme
        guard theme != self.theme(of: object) else { return }

        objc_setAssociatedObject(object, &key, theme.map(Box.init), .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        ThemeObserver.themesDidChange()
    }

    static func effectiveTheme(of object: some ThemeCustomization) -> Theme? {
        if let theme = theme(of: object) {
            return theme
        }

        if let view = object as? NSView {
            if let superview = view.superview {
                return effectiveTheme(of: superview)
            }
            if let window = view.window {
                return effectiveTheme(of: window)
            }
        }

        if let window = object as? NSWindow, let parent = window.sheetParent ?? window.parent {
            return effectiveTheme(of: parent)
        }

        return NSApp?.theme
    }
}

// MARK: - ThemeObserver
/// Updates a view that uses its theme whenever a different theme becomes effective.
///
/// That is the case if a theme is set, or if the view moves to a place with another theme. Views that are currently not part of a
/// window are updated as well, so that they are correct once they are shown.
@MainActor
final class ThemeObserver {
    /// The effective theme of the view. AppKit may resolve dynamic colors on any thread.
    final class CurrentTheme: Sendable {
        private let storage: Mutex<Theme?>

        init(_ theme: Theme?) {
            storage = Mutex(theme)
        }

        var value: Theme? {
            get { storage.withLock { $0 } }
            set { storage.withLock { $0 = newValue } }
        }
    }

    // MARK: - Properties
    private static var key: UInt8 = 0
    private static let observers: NSHashTable<ThemeObserver> = .weakObjects()

    let currentTheme: CurrentTheme
    private weak var view: NSView?
    private var viewObservation: NSKeyValueObservation?
    private var windowObservations: [NSKeyValueObservation] = []

    // MARK: - Initializer
    private init(view: NSView) {
        self.view = view
        self.currentTheme = CurrentTheme(ThemeStorage.effectiveTheme(of: view))

        viewObservation = view.observe(\.window) { [weak self] _, _ in
            MainActor.assumeIsolated { self?.windowDidChange() }
        }
        observeWindow()
    }

    /// Start to observe a view. The observation ends when the view is deallocated.
    @discardableResult
    static func observe(_ view: NSView) -> ThemeObserver {
        if let observer = objc_getAssociatedObject(view, &key) as? ThemeObserver {
            return observer
        }
        let observer = ThemeObserver(view: view)
        objc_setAssociatedObject(view, &key, observer, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        observers.add(observer)
        return observer
    }

    // MARK: - Changes
    /// Update all views whose effective theme is different now.
    static func themesDidChange() {
        update(observers.allObjects)
    }

    private func windowDidChange() {
        observeWindow()
        Self.update([self])
    }

    /// Sheets, popovers and child windows get their parent after their views were added.
    private func observeWindow() {
        windowObservations = view?.window.map { window in
            [
                window.observe(\.sheetParent) { [weak self] _, _ in
                    MainActor.assumeIsolated { self.map { Self.update([$0]) } }
                },
                window.observe(\.parent) { [weak self] _, _ in
                    MainActor.assumeIsolated { self.map { Self.update([$0]) } }
                },
            ]
        } ?? []
    }

    private static func update(_ observers: [ThemeObserver]) {
        // All themes have to be up to date before the first color is resolved again.
        let views = observers.compactMap { $0.refresh() }
        let identifiers = Set(views.map(ObjectIdentifier.init))

        for view in views {
            let superviews = sequence(first: view, next: \.superview).dropFirst()
            // Updating a view includes all of its subviews.
            if !superviews.contains(where: { identifiers.contains(ObjectIdentifier($0)) }) {
                // The background of a table or text view is drawn by its scroll view.
                let scrollView = view.enclosingScrollView.flatMap { $0.documentView === view ? $0 : nil }
                replayAppearanceChange(of: scrollView ?? view)
                invalidate(scrollView ?? view)
            }
        }
    }

    /// - Returns: The view if its effective theme changed.
    private func refresh() -> NSView? {
        guard let view else { return nil }
        let theme = ThemeStorage.effectiveTheme(of: view)
        guard theme != currentTheme.value else { return nil }
        currentTheme.value = theme
        return view
    }

    // MARK: - Update views
    private static func invalidate(_ view: NSView) {
        view.needsUpdateConstraints = true
        view.needsLayout = true
        view.needsDisplay = true

        for subview in view.subviews {
            if subview.appearance != nil {
                // Not affected by the appearance of its superview.
                replayAppearanceChange(of: subview)
            }
            invalidate(subview)
        }
    }

    /// Makes AppKit resolve all dynamic colors again, exactly like it does when switching between light and dark mode.
    ///
    /// Redrawing is not sufficient, since some views such as `NSTextField` and `NSTableView` cache their background color.
    /// Nothing is drawn in between, therefore the other appearance never becomes visible.
    private static func replayAppearanceChange(of view: NSView) {
        let appearance = view.appearance
        let isDark = view.effectiveAppearance.themeTraits.colorScheme == .dark
        view.appearance = NSAppearance(named: isDark ? .aqua : .darkAqua)
        view.appearance = appearance
    }
}
#endif
