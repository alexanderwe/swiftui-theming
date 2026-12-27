//
//  UIKitUpdateTests.swift
//  ThemingTests
//
//  Created by Weiß, Alexander on 22.12.26.
//

#if canImport(UIKit) && !os(watchOS)
import SwiftUI
import Testing
import Theming
import UIKit

extension UIKitTests {
    @MainActor
    struct Updates {
        // MARK: - Mocks
        final class LayoutView: UIView {
            var spacing: CGFloat?
            var font: UIFont?

            override func layoutSubviews() {
                super.layoutSubviews()
                font = .themeFont(for: \.body, compatibleWith: traitCollection)
                spacing = traitCollection.theme?.spacing.small
            }
        }

        // MARK: - Tests
        @Test("Colors, fonts and layout update without further code")
        func automaticUpdates() async {
            // Given
            let viewController = UIViewController()
            let view = LayoutView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
            view.backgroundColor = .themeColor(for: \.primaryGroupedBackground)
            viewController.view.addSubview(view)
            #expect(view.traitCollection.theme == nil)
            let window = makeWindow(viewController)

            for (theme, color, spacing) in [(Theme.red, Color.mockRed, 4.0), (.blue, .mockBlue, 10)] {
                // When
                window.traitOverrides.theme = theme

                // Then
                #expect(await eventually { view.layer.backgroundColor == UIColor(color).cgColor })
                #expect(await eventually { view.spacing == spacing })
                #expect(view.font == .themeFont(for: \.body, compatibleWith: view.traitCollection))
                #expect(view.font?.familyName == "Courier")
            }

            // When
            window.traitOverrides.theme = .blue.adding { ThemeSpacing([\.small: 11]) }

            // Then
            #expect(await eventually { view.spacing == 11 })
        }

        @Test("Fonts update if the dynamic type size changes")
        func dynamicType() async {
            // Given
            let view = LayoutView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
            let viewController = UIViewController()
            viewController.view.addSubview(view)
            let window = makeWindow(viewController)
            window.traitOverrides.preferredContentSizeCategory = .large
            window.traitOverrides.theme = .blue
            #expect(await eventually { view.font?.pointSize == 20 })

            // When
            window.traitOverrides.preferredContentSizeCategory = .accessibilityExtraLarge

            // Then
            #expect(await eventually { view.font.map { $0.pointSize > 20 } ?? false })
            #expect(view.font?.familyName == "Courier")
        }

        @Test("Changed values are applied even if the name of the theme stays the same")
        func sameName() async {
            // Given
            let view = LayoutView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
            let viewController = UIViewController()
            viewController.view.addSubview(view)
            let window = makeWindow(viewController)
            window.traitOverrides.theme = .mock(name: "Same", color: .mockRed, spacing: 1)
            #expect(await eventually { view.spacing == 1 })

            // When
            window.traitOverrides.theme = .mock(name: "Same", color: .mockRed, spacing: 2)

            // Then
            #expect(await eventually { view.spacing == 2 })
        }

        #if os(iOS)
        @Test("SwiftUI colors are updated if only the interface level changes")
        func interfaceLevel() async {
            // Given
            let themeColor = ThemeColor(
                lightColor: .mockRed,
                lightElevated: .mockBlue,
                darkColor: .mockRed,
                darkElevated: .mockBlue
            )
            let window = makeWindow(
                UIHostingController(
                    rootView: Rectangle()
                        .fill(.themeColor(for: \.primaryGroupedBackground))
                        .ignoresSafeArea()
                        .environment(\.theme, Theme(name: "Elevated") { ThemeColors([\.primaryGroupedBackground: themeColor]) })
                )
            )
            #expect(await eventually { pixel(of: window.layer, x: 100, y: 100) == "100" })

            // When
            window.traitOverrides.userInterfaceLevel = .elevated

            // Then
            #expect(await eventually { pixel(of: window.layer, x: 100, y: 100) == "001" })
        }
        #endif
    }
}
#endif
