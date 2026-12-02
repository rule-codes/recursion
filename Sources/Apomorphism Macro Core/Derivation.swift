public import SwiftSyntax
import SwiftSyntaxBuilder

public enum Derivation {}

extension Derivation {
    /// The generated `apomorphism` unfolds iteratively, so its stack depth does not grow with
    /// the depth of the result: it first unfolds breadth-first into a list of layers whose
    /// children are positions in that list, then embeds the layers from the last one back to
    /// the first, so each layer's children are already built when it is embedded.
    public static func expansion(of declaration: EnumDeclSyntax) -> [DeclSyntax] {
        let access =
            declaration.modifiers.contains { $0.name.tokenKind == .keyword(.public) }
            ? "public " : ""
        return [
            """
            \(raw: access)static func apomorphism<Seed>(
                _ seed: Seed,
                _ coalgebra: (Seed) -> Base<Either<Self, Seed>>
            ) -> Self {
                var branches: [Either<Self, Seed>] = [.right(seed)]
                var nodes: [Either<Self, Base<Int>>] = []
                var position = 0
                while position < branches.count {
                    let branch = branches[position]
                    position += 1
                    switch branch {
                    case let .left(recursive):
                        nodes.append(.left(recursive))
                    case let .right(seed):
                        let layer = coalgebra(seed).map { child in
                            branches.append(child)
                            return branches.count - 1
                        }
                        nodes.append(.right(layer))
                    }
                }
                var built: [Self] = []
                built.reserveCapacity(nodes.count)
                for node in nodes.reversed() {
                    switch node {
                    case let .left(recursive):
                        built.append(recursive)
                    case let .right(layer):
                        let value = embed(layer.map { child in built[nodes.count - 1 - child] })
                        built.append(value)
                    }
                }
                return built[nodes.count - 1]
            }
            """
        ]
    }
}
