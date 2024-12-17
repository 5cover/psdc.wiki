lexer grammar Pseudocode24Lexer;

Ws: [\p{White_Space}]+ -> skip;
Comment: ('/*' .*? '*/' | '//' ~[\n] '\n') -> skip;

Identifier: [\p{L}_][\p{L}_0-9]*;
Type: 'Type';
Colon: ':';
Semicolon: ';';
Equals: '=';
DoubleEquals: '==';
BangEquals: '!=';
Programme: 'programme';
Cest: 'c\'est';
Debut: 'début' | 'debut';
Fin: 'fin';
Constante: 'constante';
ColonEqual: ':=';
NumberSign: '#';
Assert: 'assert';
Expr: 'expr';
Eval: 'eval';
Procedure: 'procédure' | 'procedure';
Fonction: 'fonction';
Delivre: 'délivre' | 'delivre';
Retourne: 'retourne';
Ou options {
    caseInsensitive = true;
}: 'ou';
Et options {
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
Asterisk: '*';
Solidus: '/';
Percent: '%';
LParen: '(';
RParen: ')';
LSquareBracket: '[';
RSquareBracket: ']';
LCurlyBracket: '{';
RCurlyBracket: '}';
Non options {
    caseInsensitive = true;
}: 'non';
Dot: '.';
Sortie: 'sortie';
Comma: ',';
Vrai: 'vrai';
Faux: 'faux';
LiteralString: '"' SChar+ '"';
LiteralReal: Digit* Dot Digit+;
LiteralCharacter: '\'' CChar+ '\'';
LiteralInteger: NonZeroDeigit Digit*;
Si: 'si';
Sinon: 'sinon';
SinonSi: 'sinon_si';
FinSi: 'fin_si';
TantQue: 'tant_que';
Faire: 'faire';
FinTantQue: 'fin_tant_que';
Alors: 'alors';
Pour: 'pour';
FinPour: 'fin_pour';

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
