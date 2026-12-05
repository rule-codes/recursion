import Functor
@Functor struct Invalid<A> { let run: () async -> A }
