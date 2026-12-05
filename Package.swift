// swift-tools-version: 6.4
import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "recursion",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Recursion", targets: ["Recursion"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/diagnostic", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: [.defaults, "Syntax"]),
        .package(url: "https://github.com/rule-codes/contravariant", branch: "main"),
        .package(url: "https://github.com/rule-codes/foldable", branch: "main"),
        .package(url: "https://github.com/rule-codes/algebra", branch: "main", traits: [.defaults, "Syntax"]),
        .package(url: "https://github.com/rule-codes/cofree", branch: "main"),
        .package(url: "https://github.com/rule-codes/free", branch: "main"),
        .package(url: "https://github.com/rule-codes/corecursive", branch: "main"),
        .package(url: "https://github.com/rule-codes/recursive", branch: "main"),
        .package(url: "https://github.com/rule-codes/functor", branch: "main"),
        .package(url: "https://github.com/rule-codes/either", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "604.0.0"..<"605.0.0"),
    ],
    targets: [
        .target(
            name: "Recursion",
            dependencies: [
                .target(name: "Anamorphism Macro"),
                .target(name: "Apomorphism Macro"),
                .target(name: "Catamorphism Macro"),
                .target(name: "Chronomorphism Macro"),
                .target(name: "Futumorphism Macro"),
                .target(name: "Histomorphism Macro"),
                .target(name: "Hylomorphism Macro"),
                .target(name: "Paramorphism Macro"),
                .target(name: "Recursion Macro"),
                .target(name: "Zipper Macro"),
                .target(name: "Zygomorphism Macro"),
                .product(name: "Cofree", package: "cofree"),
                .product(name: "Corecursive", package: "corecursive"),
                .product(name: "Either", package: "either"),
                .product(name: "Free", package: "free"),
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Product", package: "product"),
                .product(name: "Recursive", package: "recursive"),
            ]
        ),
        .macro(
            name: "Anamorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Apomorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Catamorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Chronomorphism Macro",
            dependencies: [
                .product(name: "Algebra Shape Macro Support", package: "algebra"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Futumorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Histomorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Hylomorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Paramorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Recursion Macro",
            dependencies: [
                .product(name: "Algebra Shape Macro Support", package: "algebra"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Zipper Macro",
            dependencies: [
                .product(name: "Algebra Shape Macro Support", package: "algebra"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Zygomorphism Macro",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Recursion Tests",
            dependencies: [
                .target(name: "Recursion"),
                .product(name: "Functor", package: "functor"),
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Functor Invariant Macro", package: "functor"),
                .product(name: "Functor Traversable Macro", package: "functor"),
                .product(name: "Functor Representable Macro", package: "functor"),
                .product(name: "Foldable", package: "foldable"),
                .product(name: "Contravariant", package: "contravariant"),
                .product(name: "Algebra Monoid Macro", package: "algebra"),
                .product(name: "Finite Macro", package: "finite"),
                .product(name: "Diagnostic Test Support", package: "diagnostic"),
            ],
            resources: [.copy("Fixtures")]
        ),
        .testTarget(
            name: "Anamorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Apomorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Catamorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Chronomorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion"),
                .target(name: "Chronomorphism Macro"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Futumorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Histomorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion"),
                .target(name: "Histomorphism Macro"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Hylomorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Paramorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion"),
                .target(name: "Paramorphism Macro"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Recursion Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Zipper Macro Tests",
            dependencies: [
                .target(name: "Recursion")
            ]
        ),
        .testTarget(
            name: "Zygomorphism Macro Tests",
            dependencies: [
                .target(name: "Recursion"),
                .target(name: "Zygomorphism Macro"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
