// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "swiftui-theming",
    platforms: [
        .iOS(.v26),
        .watchOS(.v26),
        .visionOS(.v26),
        .tvOS(.v26),
        .macOS(.v26)
     ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Theming",
            targets: [
                "Theming"
            ]
        ),
    ],
    dependencies: [
        // Needed for the macros. The wide range avoids conflicts with other packages that contain macros.
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "600.0.0" ..< "605.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .macro(
            name: "ThemingMacros",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Theming",
            dependencies: [
                "ThemingMacros"
            ],
             resources: [
                .process("Resources/PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "ThemingTests",
            dependencies: [
                "Theming"
            ]
        ),
        // Macros run on the Mac that builds an app, so their tests only run on macOS.
        .testTarget(
            name: "ThemingMacrosTests",
            dependencies: [
                .target(name: "ThemingMacros", condition: .when(platforms: [.macOS])),
                .product(
                    name: "SwiftSyntaxMacrosGenericTestSupport",
                    package: "swift-syntax",
                    condition: .when(platforms: [.macOS])
                ),
            ]
        ),
    ]
)

for target in package.targets {
    target.swiftSettings = target.swiftSettings ?? []
    target.swiftSettings?.append(contentsOf: [
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("ImmutableWeakCaptures"),
        .enableUpcomingFeature("InferIsolatedConformances"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    ])
}
