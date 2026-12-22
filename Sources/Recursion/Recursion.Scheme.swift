extension Recursion {
    public enum Scheme {
        case recursive, corecursive, free, cofree
        case catamorphism, anamorphism, paramorphism, apomorphism
        case histomorphism, futumorphism, hylomorphism, zygomorphism, chronomorphism
    }
}

extension Recursion.Scheme: Swift.Sendable {}
