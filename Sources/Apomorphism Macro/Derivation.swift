public import SwiftSyntax
import SwiftSyntaxBuilder

public enum Derivation {}

extension Derivation {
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
