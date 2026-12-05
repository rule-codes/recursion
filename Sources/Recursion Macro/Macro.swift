import SwiftSyntax
import SwiftSyntaxMacros
import Algebra_Shape_Macro_Support

public struct Macro: MemberAttributeMacro, MemberMacro {}

extension Macro {
    public static func expansion(
        of node: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingAttributesFor member: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) throws(Algebra.Shape.Failure) -> [AttributeSyntax] {
        do {
            try Algebra.Shape.Syntax.Recursion.validate(namespace: declaration)
        } catch let failure as Algebra.Shape.Failure {
            throw failure
        } catch {
            // WHY: Algebra Shape Macro Support throws only Algebra.Shape.Failure, but untyped.
            throw Algebra.Shape.Failure(String(describing: error))
        }
        if declaration.memberBlock.members.contains(where: { $0.decl.is(EnumCaseDeclSyntax.self) }) {
            throw Algebra.Shape.Failure("@Recursion attaches prerequisites to nested enums; apply it to their namespace, not to the recursive enum itself.")
        }
        guard member.is(EnumDeclSyntax.self) else { return [] }
        let requested: [String] =
            if case .argumentList(let arguments) = node.arguments, !arguments.isEmpty {
                try arguments.map { argument throws(Algebra.Shape.Failure) in
                    guard let selection = argument.expression.as(MemberAccessExprSyntax.self) else {
                        throw Algebra.Shape.Failure("@Recursion expects scheme selections such as .catamorphism.")
                    }
                    let name = selection.declName.baseName.text
                    return name.prefix(1).uppercased() + name.dropFirst()
                }
            } else {
                ["Catamorphism", "Anamorphism", "Paramorphism", "Apomorphism", "Histomorphism", "Futumorphism", "Hylomorphism", "Zygomorphism", "Chronomorphism"]
            }
        let arguments = requested.map { String(reflecting: $0) }.joined(separator: ", ")
        return [AttributeSyntax(stringLiteral: "@_Recursion(\(arguments))")]
    }

    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws(Algebra.Shape.Failure) -> [DeclSyntax] {
        guard let enumeration = declaration.as(EnumDeclSyntax.self) else {
            throw Algebra.Shape.Failure("@_Recursion only applies to an enum.")
        }
        let requested: [String] =
            if case .argumentList(let arguments) = node.arguments {
                try arguments.map { argument throws(Algebra.Shape.Failure) in
                    guard
                        let literal = argument.expression.as(StringLiteralExprSyntax.self),
                        literal.segments.count == 1,
                        let segment = literal.segments.first?.as(StringSegmentSyntax.self)
                    else {
                        throw Algebra.Shape.Failure("@_Recursion requires derivation names.")
                    }
                    return segment.content.text
                }
            } else {
                []
            }
        let existing = Set(
            enumeration.attributes.compactMap {
                $0.as(AttributeSyntax.self)?.attributeName.trimmedDescription
            }
        )
        return try Derivation.members(
            requested: requested,
            existing: existing,
            of: enumeration
        )
    }
}
