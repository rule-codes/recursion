import SwiftSyntax
import SwiftSyntaxMacros
import Type_Algebra_Syntax

public struct Macro: MemberAttributeMacro, MemberMacro {}

extension Macro {
    public static func expansion(
        of node: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingAttributesFor member: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) throws(Type.Failure) -> [AttributeSyntax] {
        do {
            try Type.Syntax.Recursion.validateNamespace(declaration)
        } catch let failure as Type.Failure {
            throw failure
        } catch {
            // WHY: Type Algebra Syntax throws only Type.Failure, but untyped.
            throw Type.Failure(String(describing: error))
        }
        if declaration.memberBlock.members.contains(where: { $0.decl.is(EnumCaseDeclSyntax.self) }) {
            throw Type.Failure("@Recursion attaches prerequisites to nested enums; apply it to their namespace, not to the recursive enum itself.")
        }
        guard member.is(EnumDeclSyntax.self) else { return [] }
        let requested: [String] =
            if case .argumentList(let arguments) = node.arguments, !arguments.isEmpty {
                try arguments.map { argument throws(Type.Failure) in
                    guard let selection = argument.expression.as(MemberAccessExprSyntax.self) else {
                        throw Type.Failure("@Recursion expects scheme selections such as .catamorphism.")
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
    ) throws(Type.Failure) -> [DeclSyntax] {
        guard let enumeration = declaration.as(EnumDeclSyntax.self) else {
            throw Type.Failure("@_Recursion only applies to an enum.")
        }
        let requested: [String] =
            if case .argumentList(let arguments) = node.arguments {
                try arguments.map { argument throws(Type.Failure) in
                    guard
                        let literal = argument.expression.as(StringLiteralExprSyntax.self),
                        literal.segments.count == 1,
                        let segment = literal.segments.first?.as(StringSegmentSyntax.self)
                    else {
                        throw Type.Failure("@_Recursion requires derivation names.")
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
