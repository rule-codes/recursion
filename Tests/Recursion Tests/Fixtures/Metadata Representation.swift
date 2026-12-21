import Functor_Representable_Macro

@Representable struct Invalid<A> {
    let value: A
    let metadata: Int
}
