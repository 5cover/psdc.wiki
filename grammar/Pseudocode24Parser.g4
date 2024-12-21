parser grammar Pseudocode24Parser;

options {
    tokenVocab = Pseudocode24Lexer;
}

algorithm: decl* EOF;

// Declarations

decl
    : compilerDirective
    | constantDef
    | typeDef
    | mainProgram
    | funcDecl
    | funcDef
    | procDecl
    | procDef
    | nop
;

compilerDirective
    : BeginDirective (
        Assert expr expr?
        | Eval ( Expr expr | Type type)
    )
;

constantDef: Constant type IsTheTypeOf declaratorInitList EndStmt;

mainProgram: Program Identifier block;

typeDef: Type type IsTheTypeOf identifierList EndStmt;

funcDecl: funcSig EndStmt;
funcDef: funcSig block;
funcSig: Function Identifier LParen formalParamList RParen Returns type;

procDecl: procSig EndStmt;
procDef: procSig block;
procSig: Procedure Identifier LParen formalParamList RParen;

formalParamList: (formalParam Comma)* formalParam?;
formalParam: Out? type IsTheTypeOf Identifier;

// Statements

stmt
    : compilerDirective
    | block
    | exprStmt
    | assignment
    | whileLoop
    | doWhileLoop
    | forLoop
    | return
    | read
    | write
    | read
    | trunc
    | localVarDecl
    | alternative
    | switch
    | nop
;

block: Begin stmt* End;
exprStmt: expr EndStmt;
assignment: lvalue AssignTo expr EndStmt;
whileLoop: While parenExpr Do stmt* EndWhile;
doWhileLoop: Do stmt* While parenExpr EndStmt;
forLoop
    : For LParen assignment? EndStmt expr? EndStmt assignment? RParen Do stmt* EndFor
;
return: Return expr EndStmt;
write: Write LParen (expr Comma)* expr? RParen EndStmt;
read: lvalue (Equal | AssignTo) Read LParen RParen EndStmt;
trunc: Trunc parenExpr EndStmt;
localVarDecl: type IsTheTypeOf declaratorList EndStmt;

alternative
    : If alternativeClause (
        ElseIf alternativeClause
    )* (
        Else stmt*
    )? EndIf
;
alternativeClause: parenExpr Then stmt*;

switch: Switch parenExpr Do switchCase* switchDefault? EndSwitch;
switchCase: When expr (Or expr)* Implies stmt*;
switchDefault: When Other Implies stmt*;

// Identifiers and declarators

identifierList: Identifier (Comma Identifier)* Comma?;

declaratorList: declarator (Comma declarator)* Comma?;
declarator: Identifier (AssignTo init)?;

declaratorInitList: declaratorInit (Comma declaratorInit)* Comma?;
declaratorInit: Identifier AssignTo init;

init: expr | bracedInit;
bracedInit: LBrace ( bracedInitItem Comma)* bracedInitItem? RBrace;
bracedInitItem: compilerDirective | (designator+ AssignTo)? init;
designator: component | indice;

// Expressions

expr: exprAnd (Or exprAnd)*;
exprAnd: exprXor (And exprXor)*;
exprXor: exprEquality (Xor exprEquality)*;
exprEquality: exprRelational (opEquality exprRelational)*;
exprRelational: exprAdd (opRelational exprAdd)*;
exprAdd: exprMult (opAdd exprMult)*;
exprMult: exprUnary (opMult exprUnary)*;
exprUnary: opUnary* exprPrimary;
exprPrimary: lvalue | terminalRValue;

lvalue: arraySub | componentAccess | terminalLValue;
arraySub: terminalRValue indice+;
componentAccess: terminalRValue component+;

terminalLValue
    : LParen lvalue RParen # parenLValue
    | Out? Identifier           # varRef
;

terminalRValue: parenExpr | terminalLValue | call | literal;
call: Identifier LParen (effectiveParam Comma)* effectiveParam? RParen;
effectiveParam: Out? expr;

literal
    : True
    | False
    | LiteralString
    | LiteralReal
    | LiteralCharacter
    | LiteralInteger
;

// Types

type
    : Identifier                           # aliasedType
    | Boolean                              # booleanType
    | Character                            # characterType
    | Integer                              # integerType
    | Real                                 # realType
    | String parenExpr                     # stringType
    | Array LParen type RParen indice+     # arrayType
    | Structure Begin structureMember* End # structure
;
structureMember: compilerDirective | memberDecl;
memberDecl: type IsTheTypeOf identifierList EndStmt;

// Operators

opEquality: EqualTo | NotEqualTo;
opRelational: GreaterThan | GreaterThanOrEqual | LessThan | LessThanOrEqual;
opAdd: Minus | Plus;
opMult: Mul | Div | Mod;
opUnary: Plus | Minus | Not | LParen type RParen;

// Utils

indice: LBracket expr RBracket;
component: Dot Identifier;
parenExpr: LParen expr RParen;
nop: EndStmt;