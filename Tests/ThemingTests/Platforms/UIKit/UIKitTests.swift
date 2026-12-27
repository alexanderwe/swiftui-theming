//
//  UIKitTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import Testing
import UIKit

/// All UIKit tests. They run one after another, because they show windows.
@Suite(.serialized)
enum UIKitTests {
    @MainActor
    static func makeWindow(
        _ rootViewController: UIViewController,
        configure: (UIWindow) -> Void = { _ in }
    ) -> UIWindow {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 200, height: 200))
        configure(window)
        window.rootViewController = rootViewController
        window.isHidden = false
        window.layoutIfNeeded()
        return window
    }
}
#endif
