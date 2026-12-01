# recursion

Use this package when several recursion schemes should be derived for the same recursive enums at once. They all share one `Base` functor, one `project()` and one `embed(_:)`. Start from `@Recursion` with `RecursionScheme` selections, or from `@Zipper` for persistent navigation into a recursive enum. When one enum needs a single scheme, use that scheme's own package (for example `@Catamorphism` from swift-catamorphism or `@Recursive` from swift-recursive). This package re-exports those macros.

## Laws

- `@Recursion` attaches to a namespace enum, and every enum nested in it receives the derivations. The namespace must not declare cases itself. Members that are not enums are left alone.
- Without arguments, `@Recursion` derives all nine schemes: catamorphism, anamorphism, paramorphism, apomorphism, histomorphism, futumorphism, hylomorphism, zygomorphism and chronomorphism. With arguments it derives only the selected schemes plus what they need. Hylomorphism needs only `Base`. Catamorphism, paramorphism and zygomorphism need `project()`. Anamorphism and apomorphism need `embed(_:)`. Histomorphism needs `project()` and `Cofree`. Futumorphism needs `embed(_:)` and `Free`. Chronomorphism needs `Free` and `Cofree`. Every derivation needs `Base`. Each derivation is emitted once, even when it is selected several times or needed by several schemes.
- If a nested enum already carries an attribute with a derivation's name (for example `@Catamorphism`), `@Recursion` skips that derivation for that enum.
- `embed(project(x)) == x`. `catamorphism(algebra) == algebra(project().map { $0.catamorphism(algebra) })`.
- `hylomorphism` equals `anamorphism` followed by `catamorphism`. `chronomorphism` equals `futumorphism` followed by `histomorphism`. Both fused forms build no intermediate value of the recursive type.
- `Free` is a monad under `flatMap`. `.pure` is a left and right unit, `flatMap` is associative, `map` is a functor, and `joined()` undoes one `.pure` wrap. `fold(pure:suspend:)` is the unique finite interpretation.
- `Cofree` is a comonad on finite values. `extract` is the counit, and `extend` is coassociative and eager. `extend` gives no guarantee of productive infinite corecursion.
- Every scheme is eager structural recursion with no caching. An unfold whose coalgebra never reaches a non-recursive case does not terminate.
- `Zipper` is a persistent value. `down(_:)`, `up()` and `replacing(_:)` return new zippers and leave the receiver unchanged. `down(i)` indexes the focus constructor's direct recursive children, zero-based, in declaration order. It returns `nil` when the index is out of range or the focus has no recursive children. `up()` returns `nil` at the root. `depth` counts the descents taken. `root()` rebuilds the whole value and keeps every non-recursive payload (such as labels) unchanged. With no replacement, `root()` returns the original value.
- `@Zipper` rejects an enum with no direct recursive position, and an enum that is `~Copyable` or `~Escapable`.
