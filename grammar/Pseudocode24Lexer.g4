lexer grammar Pseudocode24Lexer;

Ws: [\p{White_Space}]+ -> skip;
Comment: ('/*' .*? '*/' | '//' ~[\n] '\n') -> skip;

Identifier: [\p{L}_][\p{L}_0-9]*;
Type: 'type';
IsTheTypeOf: ':';
EndStmt: ';';
Equal: '=';
EqualTo: '==';
NotEqualTo: '!=';
Program: 'programme';
Begin: 'début' | 'debut';
End: 'fin';
Constant: 'constante';
AssignTo: ':=';
BeginDirective: '#';
Assert: 'assert';
Expr: 'expr';
Eval: 'eval';
Procedure: 'procédure' | 'procedure';
Function: 'fonction';
Returns: 'délivre' | 'delivre';
Return: 'retourne';
Or options {
    caseInsensitive = true;
}: 'ou';
And options {
    caseInsensitive = true;
}: 'et';
Xor options {
    caseInsensitive = true;
}: 'xor';
GreaterThan: '>';
GreaterThanOrEqual: '>=';
LessThan: '<';
LessThanOrEqual: '<=';
Minus: '-';
Plus: '+';
Mul: '*';
Div: '/';
Mod: '%';
LParen: '(';
RParen: ')';
LBracket: '[';
RBracket: ']';
LBrace: '{';
RBrace: '}';
Not options {
    caseInsensitive = true;
}: 'non';
Dot: '.';
Out: 'sortie';
Comma: ',';
True: 'vrai';
False: 'faux';
LiteralString: '"' SChar+ '"';
LiteralReal: Digit* Dot Digit+;
LiteralCharacter: '\'' CChar+ '\'';
LiteralInteger: NonZeroDeigit Digit*;
If: 'si';
Else: 'sinon';
ElseIf: 'sinon_si';
EndIf: 'fin_si';
While: 'tant_que';
Do: 'faire';
EndWhile: 'fin_tant_que';
Then: 'alors';
For: 'pour';
EndFor: 'fin_pour';
Switch: 'selon';
EndSwitch: 'fin_selon';
Array: 'tableau';
Boolean: 'booléen' | 'booleen';
Integer: 'integer';
Real: 'réel';
String: 'chaîne' | 'chaine';
Structure: 'structure';
Character: 'caractère' | 'caractere';
Trunc: 'ent';
Write: 'écrire' | 'ecrire';
Read: 'lire';
When: 'quand';
Other: 'autre';
Implies: '=>';

fragment CChar: ~['\\\r\n] | EscapeSequence;
fragment SChar
    : ~["\\\r\n]
    | EscapeSequence
    | '\\\n'   // Added line
    | '\\\r\n' // Added line
;
fragment EscapeSequence: SimpleEscape | OctEscape | HexEscape | UnicodeEscape;
fragment SimpleEscape: '\\' ['"abfnrtv\\];
fragment OctEscape: '\\' OctDigit OctDigit? OctDigit?;
fragment HexEscape: '\\x' HexDigit+;
fragment OctDigit: [0-7];
fragment Digit: [0-9];
fragment NonZeroDeigit: [1-9];
fragment HexDigit: [0-9a-fA-F];
fragment UnicodeEscape: '\\u' HexQuad | '\\U' HexQuad HexQuad;
fragment HexQuad: HexDigit HexDigit HexDigit HexDigit;
