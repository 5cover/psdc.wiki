parser grammar Pseudocode24Parser;

options {
    tokenVocab = Pseudocode24Lexer;
}

algorithm: decl* EOF;

decl
    : compiler_directive
    | constant_def
    | function_decl
    | function_def
    | main_program
    | nop
    | procedure_decl
    | procedure_def
    | type_def
;

nop: EndStmt;

compiler_directive
    : BeginDirective (
        Assert expr expr?
        | Eval ( Expr expr | Type type)
    )
;

constant_def: Constant type IsTheTypeOf declarator_init_list EndStmt;

function_decl: function_sig EndStmt;
function_def: function_sig stmt;
function_sig
    : Function Identifier LParen formal_param_list RParen Returns type
;

procedure_decl: procedure_sig EndStmt;
procedure_def: procedure_sig stmt;
procedure_sig: Procedure Identifier LParen formal_param_list RParen;

formal_param_list: (formal_param Comma)* formal_param?;
formal_param: Out? type IsTheTypeOf Identifier;

type_def: Type type IsTheTypeOf identifier_list EndStmt;

main_program: Program Identifier Begin stmt End;

stmt
    : compiler_directive
    | compound_stmt
    | expr_stmt
    | alternative
    | switch
    | assignment
    | while_loop
    | do_while_loop
    | for_loop
    | local_var_decl
    | nop
    | return
    | read
    | write
    | write
    | read
    | trunc
;

compound_stmt: Begin stmt* End;

expr_stmt: expr EndStmt;

alternative
    : If alternative_clause (
        ElseIf alternative_clause
    )* (
        Else stmt
    )? EndIf
;
alternative_clause: paren_expr Then stmt;

switch: Switch paren_expr Do switch_case* switch_default? EndSwitch;
switch_case: When expr (Or expr)* Implies stmt*;
switch_default: When Other Implies stmt*;

assignment: lvalue AssignTo expr EndStmt;

while_loop: While paren_expr Do stmt EndWhile;

do_while_loop: Do stmt While paren_expr EndStmt;

for_loop
    : For LParen initialization = assignment? EndStmt condition = expr? EndStmt increment = assignment? RParen Do stmt
        EndFor
;

local_var_decl: type IsTheTypeOf declarator_list EndStmt;

return: Return expr;

initializer: expr | braced_initializer;

braced_initializer
    : LBrace (
        braced_initializer_item Comma
    )* braced_initializer_item? RBrace
;

braced_initializer_item
    : compiler_directive
    | (designator+ AssignTo)? initializer
;
designator: component | indice;

write: Write LParen (expr Comma)* expr? RParen EndStmt;

read: lvalue (Equal | AssignTo) Read LParen RParen EndStmt;

trunc: Trunc paren_expr EndStmt;

var_decl: type IsTheTypeOf identifier_list EndStmt;

identifier_list: Identifier (Comma Identifier)* Comma?;

declarator_list: declarator (Comma declarator)* Comma?;
declarator: Identifier (AssignTo initializer)?;

declarator_init_list: declarator_init (Comma declarator_init)* Comma?;
declarator_init: Identifier AssignTo initializer;

expr: expr_and (Or expr_and)*;
expr_and: expr_xor (And expr_xor)*;
expr_xor: expr_equality (Xor expr_equality)*;
expr_equality: expr_relational ((EqualTo | NotEqualTo) expr_relational)*;
expr_relational
    : expr_add (
        (
            GreaterThan
            | GreaterThanOrEqual
            | LessThan
            | LessThanOrEqual
        ) expr_add
    )*
;
expr_add: expr_mult ((Minus | Plus) expr_mult)*;
expr_mult: expr_unary ((Mul | Div | Mod) expr_unary)*;
expr_unary: (Plus | Minus | Not | LParen type RParen)* expr_primary;
expr_primary: lvalue | terminal_rvalue;

lvalue: array_subscript | component_access | terminal_lvalue;
terminal_rvalue: paren_expr | terminal_lvalue | call | literal;
array_subscript: terminal_rvalue indice+;
component_access: terminal_rvalue component+;
terminal_lvalue: LParen lvalue RParen | Out? Identifier;

call: Identifier LParen (effective_param Comma)* effective_param? RParen;

effective_param: Out? expr;

type
    : Identifier                            # alias_ref
    | Boolean                               # boolean
    | Character                             # character
    | Integer                               # integer
    | Real                                  # real
    | String (LParen length = expr RParen)? # string
    | Array LParen type RParen indice+      # array
    | Structure Begin (
        compiler_directive
        | var_decl
    )* End # structure
;

paren_expr: LParen expr RParen;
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