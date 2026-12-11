public import SwiftSyntax
import SwiftSyntaxBuilder

public enum Derivation {}

extension Derivation {
    public static func expansion(of declaration: EnumDeclSyntax) -> [DeclSyntax] {
        let access = access(of: declaration)
        return [
            """
            \(raw: access)func paramorphism<Result>(
                _ algebra: (Base<Product<Self, Result>>) -> Result
            ) -> Result {
                algebra(project().map { child in
                    Product(child, child.paramorphism(algebra))
                })
            }
            """
        ]
    }

    static func access(of declaration: EnumDeclSyntax) -> String {
        for modifier in declaration.modifiers {
            switch modifier.name.tokenKind {
            case .keyword(.public), .keyword(.open):
                return "public "

            case .keyword(.package), .keyword(.fileprivate):
                return "\(modifier.name.text) "

            case .keyword(.private):
                return "fileprivate "

            default:
                continue
            }
        }
        return ""
    }
}
