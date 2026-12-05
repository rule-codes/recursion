#if os(macOS)
    import Diagnostic_Test_Support
    import Foundation
    import Testing

    @Test(arguments: [
        ("Mixed Variance", "wrong variance position"),
        ("Unknown Fold", "unsupported type constructor"),
        ("Function Traversal", "finite traversable positions"),
        ("Sum Monoid", "product monoids"),
        ("Metadata Representation", "homogeneous stored coordinates"),
        ("Infinite Enumeration", "recursive types"),
        ("No Hole", "recursive position"),
        ("Nonuniform Recursion", "direct regular payloads"),
        ("Effectful Mapping", "unsupported type constructor"),
    ])
    func `unsupported derivations fail at the algebra boundary`(_ fixture: String, _ expected: String) throws {
        let products = try Compiler.Products(holding: "Recursion", above: Bundle.module)
        let source = try #require(Bundle.module.resourceURL).appendingPathComponent("Fixtures/\(fixture).swift")
        #if arch(arm64)
            let triple = "arm64-apple-macos27.0"
        #else
            let triple = "x86_64-apple-macos27.0"
        #endif
        let plugins = try products.plugins([
            "Functor Macro Plugin", "Functor Base Macro Plugin", "Invariant Macro Plugin", "Traversable Macro Plugin",
            "Representable Macro Plugin", "Foldable Macro", "Contravariant Macro", "Algebra Monoid Macro Plugin",
            "Finite Macro Plugin", "Zipper Macro",
        ])
        let run = try Compiler.run(
            [
                "-typecheck", "-swift-version", "6", "-target", triple,
                "-enable-upcoming-feature", "MemberImportVisibility", "-enable-upcoming-feature", "InternalImportsByDefault",
                "-warnings-as-errors",
            ] + products.search + plugins + [source.path]
        )
        #expect(run.rejected, "\(run.output)")
        #expect(run.resolved, "Fixture could not load its workspace modules: \(run.output)")
        #expect(run.output.contains(expected), "Expected \(expected), got: \(run.output)")
    }
#endif
