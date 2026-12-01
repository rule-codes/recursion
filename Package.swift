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
        .library(name: "Zipper Macro", targets: ["Zipper Macro"]),
        .library(name: "Recursion Macro", targets: ["Recursion Macro"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/contravariant", branch: "main"),
        .package(url: "https://github.com/rule-codes/foldable", branch: "main"),
        .package(url: "https://github.com/rule-codes/algebra", branch: "main"),
        .package(url: "https://github.com/rule-codes/futumorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/histomorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/cofree", branch: "main"),
        .package(url: "https://github.com/rule-codes/free", branch: "main"),
        .package(url: "https://github.com/rule-codes/corecursive", branch: "main"),
        .package(url: "https://github.com/rule-codes/recursive", branch: "main"),
        .package(url: "https://github.com/rule-codes/functor", branch: "main"),
        .package(url: "https://github.com/rule-codes/either", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main"),
        .package(url: "https://github.com/rule-codes/anamorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/apomorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/catamorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/chronomorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/hylomorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/paramorphism", branch: "main"),
        .package(url: "https://github.com/rule-codes/zygomorphism", branch: "main"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "604.0.0"..<"605.0.0"),
    ],
    targets: [
        .testTarget(
            name: "Derivation Compiler Tests",
            dependencies: [
                .target(name: "Zipper Macro"),
                .product(name: "Functor Macro", package: "functor"),
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Invariant Macro", package: "functor"),
                .product(name: "Traversable Macro", package: "functor"),
                .product(name: "Representable Macro", package: "functor"),
                .product(name: "Foldable Macro", package: "foldable"),
                .product(name: "Contravariant Macro", package: "contravariant"),
                .product(name: "Monoid Macro", package: "algebra"),
                .product(name: "Finite Macro", package: "finite"),
            ],
            resources: [.copy("Fixtures")]
        ),
        .testTarget(
            name: "Zipper Macro Tests",
            dependencies: [
                .target(name: "Zipper Macro")
            ]
        ),
        .target(
            name: "Zipper Macro",
            dependencies: [
                .target(name: "Zipper Macro Plugin")
            ]
        ),
        .macro(
            name: "Zipper Macro Plugin",
            dependencies: [
                .target(name: "Zipper Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Zipper Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "Type Algebra Syntax", package: "algebra"),
            ]
        ),
        .target(
            name: "Recursion Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "Type Algebra Syntax", package: "algebra"),
            ]
        ),
        .macro(
            name: "Recursion Macro Plugin",
            dependencies: [
                .product(name: "Type Algebra Syntax", package: "algebra"),
                .target(name: "Recursion Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Recursion Macro",
            dependencies: [
                .product(name: "Chronomorphism Macro", package: "chronomorphism"),
                .product(name: "Zygomorphism Macro", package: "zygomorphism"),
                .product(name: "Hylomorphism Macro", package: "hylomorphism"),
                .product(name: "Futumorphism Macro", package: "futumorphism"),
                .product(name: "Histomorphism Macro", package: "histomorphism"),
                .product(name: "Apomorphism Macro", package: "apomorphism"),
                .product(name: "Paramorphism Macro", package: "paramorphism"),
                .product(name: "Anamorphism Macro", package: "anamorphism"),
                .product(name: "Catamorphism Macro", package: "catamorphism"),
                .product(name: "Cofree Macro", package: "cofree"),
                .product(name: "Free Macro", package: "free"),
                .product(name: "Corecursive Macro", package: "corecursive"),
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .target(name: "Recursion Macro Plugin"),
                .product(name: "Either", package: "either"),
                .product(name: "Product", package: "product"),
            ]
        ),
        .testTarget(
            name: "Recursion Macro Tests",
            dependencies: [
                .target(name: "Recursion Macro"),
                .product(name: "Either", package: "either"),
                .product(name: "Product", package: "product"),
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
