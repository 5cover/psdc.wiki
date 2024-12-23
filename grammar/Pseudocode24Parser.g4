parser grammar Pseudocode24Parser;

options {
    tokenVocab = Pseudocode24Lexer;
}

algorithm: decl* EOF;

// Declarations

decl
    : compiler_directive
    | constant_def
    | type_def
    | main_program
    | func_decl
    | func_def
    | proc_decl
    | proc_def
    | nop
;

compiler_directive
    : BeginDirective (
        Assert expr expr?
        | Eval ( Expr expr | Type type)
    )
;

constant_def: Constant type IsTheTypeOf init_declarator_list EndStmt;

type_def: Type type IsTheTypeOf identifier_list EndStmt;

main_program: Program Identifier block;

func_decl: func_sig EndStmt;
func_def: func_sig block;
func_sig: Function Identifier LParen formal_param_list RParen Returns type;

proc_decl: proc_sig EndStmt;
proc_def: proc_sig block;
proc_sig: Procedure Identifier LParen formal_param_list RParen;

formal_param_list: (formal_param Comma)* formal_param?;
formal_param: Out? type IsTheTypeOf Identifier;

// Statements

stmt
    : compiler_directive
    | block
    | expr_stmt
    | assignment
    | while_loop
    | do_while_loop
    | for_loop
    | return
    | write
    | read
    | trunc
    | local_var_decl
    | alternative
    | switch
    | nop
;

block: Begin stmt* End;
expr_stmt: expr EndStmt;
assignment: lvalue AssignTo expr EndStmt;
while_loop: While paren_expr Do stmt* EndWhile;
do_while_loop: Do stmt* While paren_expr EndStmt;
for_loop
    : For LParen assignment? EndStmt expr? EndStmt assignment? RParen Do stmt* EndFor
;
return: Return expr EndStmt;
write: Write LParen (expr Comma)* expr? RParen EndStmt;
read: lvalue (Equal | AssignTo) Read LParen RParen EndStmt;
trunc: Trunc paren_expr EndStmt;
local_var_decl: type IsTheTypeOf declarator_list EndStmt;

alternative
    : If alternative_clause (
        ElseIf alternative_clause
    )* (
        Else stmt*
    )? EndIf
;
alternative_clause: paren_expr Then stmt*;

switch: Switch paren_expr Do switch_case* switch_default? EndSwitch;
switch_case: When expr (Or expr)* Implies stmt*;
switch_default: When Other Implies stmt*;

// Identifiers and declarators

identifier_list: Identifier (Comma Identifier)* Comma?;

declarator_list: declarator (Comma declarator)* Comma?;
declarator: Identifier (AssignTo init)?;

init_declarator_list: init_declarator (Comma init_declarator)* Comma?;
init_declarator: Identifier AssignTo init;

init: expr | braced_init;
braced_init: LBrace ( braced_init_item Comma)* braced_init_item? RBrace;
braced_init_item: compiler_directive | (designator+ AssignTo)? init;
designator: component | indice;

// Expressions

expr: expr_and (Or expr_and)*;
expr_and: expr_xor (And expr_xor)*;
expr_xor: expr_equality (Xor expr_equality)*;
expr_equality: expr_relational (op_equality expr_relational)*;
expr_relational: expr_add (op_relational expr_add)*;
expr_add: expr_mult (op_add expr_mult)*;
expr_mult: expr_unary (op_mult expr_unary)*;
expr_unary: op_unary* expr_primary;
expr_primary: lvalue | terminal_rvalue;

lvalue: array_sub | component_access | terminal_lvalue;
array_sub: terminal_rvalue indice+;
component_access: terminal_rvalue component+;

terminal_lvalue
    : LParen lvalue RParen # paren_lvalue
    | Out? Identifier      # var_ref
;

terminal_rvalue: paren_expr | terminal_lvalue | call | literal;
call: Identifier LParen (effective_param Comma)* effective_param? RParen;
effective_param: Out? expr;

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
    : Identifier                            # aliased
    | Boolean                               # boolean
    | Character                             # character
    | Integer                               # integer
    | Real                                  # real
    | String paren_expr                     # string
    | Array LParen type RParen indice+      # array
    | Structure Begin structure_member* End # structure
;
structure_member: compiler_directive | member_decl;
member_decl: type IsTheTypeOf identifier_list EndStmt;

// Operators

op_equality: EqualTo | NotEqualTo;
op_relational: GreaterThan | GreaterThanOrEqual | LessThan | LessThanOrEqual;
op_add: Minus | Plus;
op_mult: Mul | Div | Mod;
op_unary: Plus | Minus | Not | LParen type RParen;

// Utils

indice: LBracket expr RBracket;
component: Dot Identifier;
paren_expr: LParen expr RParen;
nop: EndStmt;