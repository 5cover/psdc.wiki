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

nop: Semicolon;

compiler_directive
    : NumberSign (
        Assert expr expr?
        | Eval ( Expr expr | Type type)
    )
;

constant_def: Constante type declarator_init_list;

function_decl: function_sig Semicolon;
function_def: function_sig stmt;
function_sig
    : Fonction identifier LParen formal_parameter_list RParen Delivre type
;

procedure_decl: procedure_sig Semicolon;
procedure_def: procedure_sig stmt;
procedure_sig: Procedure identifier LParen formal_parameter_list RParen;

formal_parameter_list: (formal_parameter Comma)* formal_parameter?;
formal_parameter: Sortie? type Colon identifier;

type_def: Type type Colon identifier_list Semicolon;

main_program: Programme identifier Cest compound_stmt;

stmt
    : compound_stmt
    | expr_stmt
    | alternative
    | assignment
    | compiler_directive
    | do_while_loop
    | for_loop
;
compound_stmt: Debut stmt* Fin;
expr_stmt: expr Semicolon;
alternative
    : Si alternative_clause (
        SinonSi alternative_clause
    )* (
        Sinon stmt
    )? FinSi
;
alternative_clause: LParen expr RParen Alors stmt;
assignment: lvalue ColonEqual expr Semicolon;
do_while_loop: Faire stmt TantQue LParen Expr RParen Semicolon;
for_loop
    : Pour LParen initialization = assignment? Semicolon condition = expr? Semicolon increment = assignment? RParen Faire
        stmt FinPour
;
local_variable: type Colon declarator_list;

initializer: expr;

type:;

identifier_list: identifier (Comma identifier)* Comma?;
identifier: Identifier;

declarator_list: declarator (Comma declarator)* Comma?;
declarator: identifier (ColonEqual initializer)?;

declarator_init_list: declarator (Comma declarator)* Comma?;
declarator_init: identifier ColonEqual initializer;

expr: expr_and (Ou expr_and)*;
expr_and: expr_xor (Et expr_xor)*;
expr_xor: expr_equality (Xor expr_equality)*;
expr_equality: expr_relational ((DoubleEquals | BangEquals) expr_relational)*;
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
expr_mult: expr_unary ((Asterisk | Solidus | Percent) expr_unary)*;
expr_unary: (Plus | Minus | Non | LParen type RParen)* expr_primary;
expr_primary: lvalue | terminal_rvalue;
lvalue: array_subscript | component_access | terminal_lvalue;
terminal_rvalue: LParen expr RParen | terminal_lvalue | call | literal;
array_subscript: terminal_rvalue index+;
component_access: terminal_rvalue component+;
terminal_lvalue: LParen lvalue RParen | identifier;

call
    : identifier LParen (
        effective_parameter Comma
    )* effective_parameter? RParen
;
effective_parameter: Sortie? expr;
literal
    : Vrai
    | Faux
    | LiteralString
    | LiteralReal
    | LiteralCharacter
    | LiteralInteger
;
index: LSquareBracket expr RSquareBracket;
component: Dot identifier;

designator: component | index;