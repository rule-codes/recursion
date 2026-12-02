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
        .library(name: "Anamorphism Macro", targets: ["Anamorphism Macro"]),
        .library(name: "Apomorphism Macro", targets: ["Apomorphism Macro"]),
        .library(name: "Catamorphism Macro", targets: ["Catamorphism Macro"]),
        .library(name: "Chronomorphism Macro", targets: ["Chronomorphism Macro"]),
        .library(name: "Futumorphism Macro", targets: ["Futumorphism Macro"]),
        .library(name: "Histomorphism Macro", targets: ["Histomorphism Macro"]),
        .library(name: "Hylomorphism Macro", targets: ["Hylomorphism Macro"]),
        .library(name: "Paramorphism Macro", targets: ["Paramorphism Macro"]),
        .library(name: "Zygomorphism Macro", targets: ["Zygomorphism Macro"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/contravariant", branch: "main"),
        .package(url: "https://github.com/rule-codes/foldable", branch: "main"),
        .package(url: "https://github.com/rule-codes/algebra", branch: "main"),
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
                .target(name: "Chronomorphism Macro"),
                .target(name: "Zygomorphism Macro"),
                .target(name: "Hylomorphism Macro"),
                .target(name: "Futumorphism Macro"),
                .target(name: "Histomorphism Macro"),
                .target(name: "Apomorphism Macro"),
                .target(name: "Paramorphism Macro"),
                .target(name: "Anamorphism Macro"),
                .target(name: "Catamorphism Macro"),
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
        .target(
            name: "Anamorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Anamorphism Macro Plugin",
            dependencies: [
                .target(name: "Anamorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Anamorphism Macro",
            dependencies: [.target(name: "Anamorphism Macro Plugin")]
        ),
        .testTarget(
            name: "Anamorphism Macro Tests",
            dependencies: [
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Corecursive Macro", package: "corecursive"),
                .target(name: "Anamorphism Macro"),
            ]
        ),
        .target(
            name: "Apomorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Apomorphism Macro Plugin",
            dependencies: [
                .target(name: "Apomorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Apomorphism Macro",
            dependencies: [
                .target(name: "Apomorphism Macro Plugin"),
                .product(name: "Either", package: "either"),
            ]
        ),
        .testTarget(
            name: "Apomorphism Macro Tests",
            dependencies: [
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Corecursive Macro", package: "corecursive"),
                .target(name: "Apomorphism Macro"),
                .product(name: "Either", package: "either"),
            ]
        ),
        .target(
            name: "Catamorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Catamorphism Macro Plugin",
            dependencies: [
                .target(name: "Catamorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Catamorphism Macro",
            dependencies: [.target(name: "Catamorphism Macro Plugin")]
        ),
        .testTarget(
            name: "Catamorphism Macro Tests",
            dependencies: [
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .target(name: "Catamorphism Macro"),
            ]
        ),
        .target(
            name: "Chronomorphism Macro Core",
            dependencies: [
                .product(name: "Type Algebra Syntax", package: "algebra"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Chronomorphism Macro Plugin",
            dependencies: [
                .target(name: "Chronomorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Chronomorphism Macro",
            dependencies: [.target(name: "Chronomorphism Macro Plugin")]
        ),
        .testTarget(
            name: "Chronomorphism Macro Tests",
            dependencies: [
                .product(name: "Recursive Macro", package: "recursive"),
                .target(name: "Histomorphism Macro"),
                .target(name: "Futumorphism Macro"),
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Free Macro", package: "free"),
                .product(name: "Corecursive Macro", package: "corecursive"),
                .product(name: "Cofree Macro", package: "cofree"),
                .target(name: "Chronomorphism Macro"),
                .target(name: "Chronomorphism Macro Core"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Futumorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Futumorphism Macro Plugin",
            dependencies: [
                .target(name: "Futumorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(name: "Futumorphism Macro", dependencies: [.target(name: "Futumorphism Macro Plugin")]),
        .testTarget(
            name: "Futumorphism Macro Tests",
            dependencies: [
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Free Macro", package: "free"),
                .product(name: "Corecursive Macro", package: "corecursive"), .target(name: "Futumorphism Macro"),
            ]
        ),
        .target(
            name: "Histomorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Histomorphism Macro Plugin",
            dependencies: [
                .target(name: "Histomorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(name: "Histomorphism Macro", dependencies: [.target(name: "Histomorphism Macro Plugin")]),
        .testTarget(
            name: "Histomorphism Macro Tests",
            dependencies: [
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .product(name: "Cofree Macro", package: "cofree"), .target(name: "Histomorphism Macro"),
                .target(name: "Histomorphism Macro Core"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Hylomorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Hylomorphism Macro Plugin",
            dependencies: [
                .target(name: "Hylomorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(name: "Hylomorphism Macro", dependencies: [.target(name: "Hylomorphism Macro Plugin")]),
        .testTarget(
            name: "Hylomorphism Macro Tests",
            dependencies: [
                .product(name: "Functor Base Macro", package: "functor"), .target(name: "Hylomorphism Macro"),
            ]
        ),
        .target(
            name: "Paramorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Paramorphism Macro Plugin",
            dependencies: [
                .target(name: "Paramorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Paramorphism Macro",
            dependencies: [
                .target(name: "Paramorphism Macro Plugin"),
                .product(name: "Product", package: "product"),
            ]
        ),
        .testTarget(
            name: "Paramorphism Macro Tests",
            dependencies: [
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .target(name: "Paramorphism Macro"),
                .target(name: "Paramorphism Macro Core"),
                .product(name: "Product", package: "product"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Zygomorphism Macro Core",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
            ]
        ),
        .macro(
            name: "Zygomorphism Macro Plugin",
            dependencies: [
                .target(name: "Zygomorphism Macro Core"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Zygomorphism Macro",
            dependencies: [
                .target(name: "Zygomorphism Macro Plugin"),
                .product(name: "Product", package: "product"),
            ]
        ),
        .testTarget(
            name: "Zygomorphism Macro Tests",
            dependencies: [
                .product(name: "Recursive Macro", package: "recursive"),
                .product(name: "Functor Base Macro", package: "functor"),
                .target(name: "Zygomorphism Macro"),
                .target(name: "Zygomorphism Macro Core"),
                .product(name: "Product", package: "product"),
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
