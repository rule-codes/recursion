extension Recursion {
    public enum Scheme {
        case recursive, corecursive, free, cofree
        case catamorphism, anamorphism, paramorphism, apomorphism
        case histomorphism, futumorphism, hylomorphism, zygomorphism, chronomorphism
    }
}

@available(*, deprecated, renamed: "Recursion.Scheme")
public typealias RecursionScheme = Recursion.Scheme
