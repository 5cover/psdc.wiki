parser grammar Pseudocode24Parser;

options {
    tokenVocab = Pseudocode24Lexer;
}

algorithm: Decls = decl* EOF;

decl
    : compilerDirective
    | constantDef
    | functionDecl
    | functionDef
    | mainProgram
    | nop
    | procedureDecl
    | procedureDef
    | typeDef
;

nop: EndStmt;

compilerDirective
    : BeginDirective (
        Assert expr expr?
        | Eval ( Expr expr | Type type)
    )
;

constantDef
    : Constant DeclType = type IsTheTypeOf Declarators = declaratorInitList EndStmt
;

functionDecl: Sig = functionSig EndStmt;
functionDef: Sig = functionSig Body = block;
functionSig
    : Function Name = Identifier LParen FormalParams = formalParamList RParen Returns ReturnType = type
;

procedureDecl: Sig = procedureSig EndStmt;
procedureDef: Sig = procedureSig Body = block;
procedureSig
    : Procedure Name = Identifier LParen FormalParams = formalParamList RParen
;

formalParamList: (formalParam Comma)* formalParam?;
formalParam: IsOut = Out? DeclType = type IsTheTypeOf Name = Identifier;

typeDef: Type DeclType = type IsTheTypeOf Names = identifierList EndStmt;

mainProgram: Program Title = Identifier Body = block;

stmt
    : compilerDirective
    | block
    | exprStmt
    | alternative
    | switch
    | assignment
    | whileLoop
    | doWhileLoop
    | forLoop
    | localVarDecl
    | nop
    | return
    | read
    | write
    | write
    | read
    | trunc
;

block: Begin Stmts = stmt* End;

exprStmt: Inner = expr EndStmt;

alternative
    : If Ifs = alternativeClause (
        ElseIf ElseIfs = alternativeClause
    )* (
        Else ElseStmts = stmt*
    )? EndIf
;
alternativeClause: parenExpr Then ThenStmts = stmt*;

switch
    : Switch Value = parenExpr Do Cases = switchCase* Default = switchDefault? EndSwitch
;
switchCase: When Values = expr (Or Values = expr)* Implies Stmts = stmt*;
switchDefault: When Other Implies Stmts = stmt*;

assignment: Target = lvalue AssignTo Value = expr EndStmt;

whileLoop: While Condition = parenExpr Do Stmts = stmt* EndWhile;

doWhileLoop: Do Stmts = stmt* While Condition = parenExpr EndStmt;

forLoop
    : For LParen Init = assignment? EndStmt Condition = expr? EndStmt Increment = assignment? RParen Do Stmts
        = stmt* EndFor
;

localVarDecl
    : DeclType = type IsTheTypeOf Declarators = declaratorList EndStmt
;

return: Return Value = expr EndStmt;

init: expr | bracedInit;

bracedInit
    : LBrace (
        Items = bracedInitItem Comma
    )* Items = bracedInitItem? RBrace
;

bracedInitItem
    : compilerDirective
    | (Designators = designator+ AssignTo)? Value = init
;
designator: component | indice;

write: Write LParen (Arguments = expr Comma)* Argument = expr? RParen EndStmt;

read: Target = lvalue (Equal | AssignTo) Read LParen RParen EndStmt;

trunc: Trunc Argument = parenExpr EndStmt;

varDecl: DeclType = type IsTheTypeOf Names = identifierList EndStmt;

identifierList: Identifier (Comma Identifier)* Comma?;

declaratorList: declarator (Comma declarator)* Comma?;
declarator: Name = Identifier (AssignTo Init = init)?;

declaratorInitList: declaratorInit (Comma declaratorInit)* Comma?;
declaratorInit: Identifier AssignTo init;

expr: exprAnd (Or exprAnd)*;
exprAnd: exprXor (And exprXor)*;
exprXor: exprEquality (Xor exprEquality)*;
exprEquality: exprRelational ((EqualTo | NotEqualTo) exprRelational)*;
exprRelational
    : exprAdd (
        (
            GreaterThan
            | GreaterThanOrEqual
            | LessThan
            | LessThanOrEqual
        ) exprAdd
    )*
;
exprAdd: exprMult ((Minus | Plus) exprMult)*;
exprMult: exprUnary ((Mul | Div | Mod) exprUnary)*;
exprUnary: (Plus | Minus | Not | LParen type RParen)* exprPrimary;
exprPrimary: lvalue | terminalRValue;

lvalue: arraySub | componentAccess | terminalLValue;
terminalRValue: parenExpr | terminalLValue | call | literal;
arraySub: terminalRValue indice+;
componentAccess: terminalRValue component+;
terminalLValue: LParen lvalue RParen | Out? Identifier;

call: Identifier LParen (effectiveParam Comma)* effectiveParam? RParen;

effectiveParam: Out? expr;

type
    : Identifier                            # aliasedType
    | Boolean                               # booleanType
    | Character                             # characterType
    | Integer                               # integerType
    | Real                                  # realType
    | String (LParen length = expr RParen)? # stringType
    | Array LParen type RParen indice+      # arrayType
    | Structure Begin (
        compilerDirective
        | varDecl
    )* End # structure
;

parenExpr: LParen expr RParen;
literal
    : True
    | False
    | LiteralString
    | LiteralReal
    | LiteralCharacter
    | LiteralInteger
;
indice: LBracket expr RBracket;

component: Dot Identifier;