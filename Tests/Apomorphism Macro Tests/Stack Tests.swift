import Apomorphism_Macro
import Corecursive_Macro
import Either
import Functor_Base_Macro
import Testing

@Corecursive
@FunctorBase
@Apomorphism
private indirect enum Chain {
    case end
    case link(Chain)
}

@Corecursive
@FunctorBase
@Apomorphism
private indirect enum Tree {
    case leaf(Int)
    case node(Tree, Tree)
}

/// Counts the links while releasing them one at a time, so tearing a deep chain down does not
/// recurse either.
private func length(_ value: consuming Chain) -> Int {
    var count = 0
    var current = consume value
    while case .link(let next) = current {
        count += 1
        current = next
    }
    return count
}

private func leaves(_ value: Tree) -> [Int] {
    switch value {
    case .leaf(let label): [label]
    case .node(let left, let right): leaves(left) + leaves(right)
    }
}

enum `Stack Tests` {}

extension `Stack Tests` {
    @Suite
    struct `Apomorphism stack safety` {
        @Test
        func `a deep seed unfolds without growing the call stack`() {
            let depth = 100_000
            let value = Chain.apomorphism(depth) { seed -> Chain.Base<Either<Chain, Int>> in
                seed == 0 ? .end : .link(.right(seed - 1))
            }
            #expect(length(consume value) == depth)
        }

        @Test
        func `children of every layer keep their places`() {
            let grafted = Tree.node(.leaf(100), .leaf(101))
            let value = Tree.apomorphism(1...6) { range -> Tree.Base<Either<Tree, ClosedRange<Int>>> in
                if range.count == 1 { return .leaf(range.lowerBound) }
                if range.lowerBound == 4 { return .node(.left(grafted), .right(range.upperBound...range.upperBound)) }
                let middle = range.lowerBound + range.count / 2 - 1
                return .node(.right(range.lowerBound...middle), .right((middle + 1)...range.upperBound))
            }
            #expect(leaves(value) == [1, 2, 3, 100, 101, 6])
        }
    }
}
