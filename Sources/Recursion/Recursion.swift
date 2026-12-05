public enum Recursion {}

@attached(memberAttribute)
public macro Recursion(_ schemes: Recursion.Scheme...) =
    #externalMacro(
        module: "Recursion_Macro",
        type: "Macro"
    )

@attached(member, names: arbitrary)
public macro _Recursion(_ derivations: String...) =
    #externalMacro(
        module: "Recursion_Macro",
        type: "Macro"
    )
