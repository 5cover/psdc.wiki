# Pseudocode 23 (codename FVR-0)

This is the first ever Pseudocode standard revision. Cheers!

**Effective duration** : university year 2023 &ndash; 2024

> Use this information only for good; never for evil. Do not expose to fire. Do not operate heavy equipment after reading, may cause drowsiness. Do not read under the inuence of alcohol (although there have been several unconfirmed reports that alcohol actually improves the readability). The standard is written in English. If you have trouble understanding a particular section, read it again
and again and again&hellip; Sit up straight. Eat your vegatables. Do not mumble.
> *Pascal standard (ISO 7185:1990)*

## Table of contents

- [Table of contents](#table-of-contents)
- [Spelling rules](#spelling-rules)
- [Whitespace](#whitespace)
- [Identifiers](#identifiers)
- [Program](#program)
- [Comments](#comments)
  - [Single-line](#single-line)
  - [Multi-line](#multi-line)
- [Compiler directives](#compiler-directives)
  - [assert](#assert)
    - [Example](#example)
  - [eval expr](#eval-expr)
    - [Example](#example-1)
  - [eval type](#eval-type)
    - [Example](#example-2)
- [Types](#types)
  - [Primitives](#primitives)
    - [`entier`](#entier)
    - [`réel`](#réel)
    - [`booléen`](#booléen)
    - [`caractère`](#caractère)
    - [`chaîne`](#chaîne)
    - [`chaîne(N)`](#chaînen)
  - [Arrays](#arrays)
    - [Mulltidimensional arrays](#mulltidimensional-arrays)
  - [Structures](#structures)
- [Declarations](#declarations)
  - [Main program](#main-program)
  - [Constants](#constants)
    - [Example](#example-3)
    - [Initializers](#initializers)
  - [Procedures](#procedures)
    - [Example](#example-4)
  - [Functions](#functions)
    - [Example](#example-5)
  - [Prototypes](#prototypes)
  - [Type aliases](#type-aliases)
- [Statements](#statements)
  - [No-op](#no-op)
  - [Builtins](#builtins)
    - [IO](#io)
      - [`écrireÉcran`](#écrireécran)
      - [`lireClavier`](#lireclavier)
    - [Files](#files)
      - [`assigner`](#assigner)
      - [`ouvrirAjout`](#ouvrirajout)
      - [`ouvrirÉcriture`](#ouvrirécriture)
      - [`ouvrirLecture`](#ouvrirlecture)
      - [`lire`](#lire)
      - [`écrire`](#écrire)
      - [`FdF`](#fdf)
      - [`fermer`](#fermer)
  - [Assignments](#assignments)
  - [Expression statements](#expression-statements)
  - [Local variables](#local-variables)
  - [Control Flow](#control-flow)
  - [Loops](#loops)
    - [While loop](#while-loop)
    - [Do … while loop](#do--while-loop)
    - [Repeat loop](#repeat-loop)
    - [For loop](#for-loop)
  - [Alternatives](#alternatives)
    - [Si](#si)
    - [Selon](#selon)
- [Expressions](#expressions)
  - [Values](#values)
    - [Strings](#strings)
      - [Escape Sequences](#escape-sequences)
    - [Characters](#characters)
    - [Integers](#integers)
    - [Reals](#reals)
    - [Booleans](#booleans)
  - [Operations](#operations)
  - [Calls](#calls)
  - [Conversions](#conversions)
- [Parameters](#parameters)
  - [Formal parameters](#formal-parameters)
  - [Effective parameters](#effective-parameters)
  - [Parameter modes](#parameter-modes)
- [Formal grammar](#formal-grammar)

`Expressions --> Operations`: operator precedence table (also presents component access && call)

## Spelling rules

The language is **case-sensitive**. Accents and diacritics are signficiant, except in reserved words (keywords and [builtins](#builtins)). This means the builtin [écrireÉcran](#écrireécran) can be spelled as `écrireEcran` or `ecrireEcran`, but not as `écrireécran`.

## Whitespace

**Whitespace** is considered **insignificant**. This means means that extra spaces, tabs, and newlines (or any other Unicode whitespace character) do not affect the meaning of the code.

For isntance, the following statements are equivalent:

```psc
x : entier;
```

and

```psc
x   : 
      entier  
 ;
```

## Identifiers

**Identifiers** are defined by the regular expression: `[\p{L}_][\p{L}_0-9]*`

**Explanation**: an identifier consists of 1 or more Unicode letters, underscore or digits. The first character may not be a digit.

## Program

```psc
programme ⟨name⟩ c'est
```

The **program** is the most fundamental construct, as it is present in any Pseudocode file.

⟨name⟩ is an identifier indicating the name of the program.

The program starts after the `c'est` and continues until the end of the file.

## Comments

**Comments** are used to document code and make it more readable. There are two types of comments: single-line and multi-line.

Comments do not affect the meaning of the program, but they separate tokens, effectively acting as whitespace.

### Single-line

**Single-line comments** start with `//` and continue until the end of the line.

```psc
// This is a single-line comment
```

### Multi-line

**Multi-line comments** start with `/*` and end with `*/`. They can span multiple lines.

```psc
/* This is a multi-line

clown comment
*/
```

## Compiler directives

**Compiler directives** are special instructions executed as compilation time.

### assert

```psc
#assert ⟨expr⟩ ⟨message⟩
```

Static assertion. If ⟨expr⟩ is `faux`, the program is halted and ⟨message⟩ is displayed. ⟨expr⟩ must be implicitly convertible to the `booléen`. ⟨message⟩ is optional and must be implicitly convertible to `chaîne`.

#### Example

```psc
#assert faux
#assert 1 == 1 "This should never fail"
```

### eval expr

```psc
#eval expr ⟨expr⟩
```

Evaluates a compile-time expression and its type and adds the result to the message list.

#### Example

```psc
#eval expr 1 + 1 // Prints "entier: 2"
```

### eval type

```psc
#eval type ⟨type⟩
```

Evaluate a type and adds the result to the message list.

#### Example

```psc
#eval type entier // Prints "entier"
```

## Types

**Types** define the kind of data that a variable can hold.

### Primitives

**Primitive types** are the most basic types. They are used to represent simple values, such as scalars, truth values, and strings.

#### `entier`

The `entier` type is used to represent integers.

#### `réel`

The `réel` type is used to represent real numbers.

#### `booléen`

The `booléen` type is used to represent boolean values. True is represented by `vrai` and false is represented by `faux`.

#### `caractère`

The `caractère` type is used to represent characters. The encoding is defined by the target language.

#### `chaîne`

The `chaîne` type is used to represent strings of runtime-known length.

#### `chaîne(N)`

The `chaîne(N)` type is used to represent strings of compile-time-known length. <var>N</var> defines the maximum length of the string. The encoding is defined by the target language.

### Arrays

```psc
tableau[⟨length⟩] de ⟨item-type⟩
```

**Arrays** are used to represent collections of values of the same type.

- ⟨length⟩ is single expression or a comma-separated list of expressions that evaluate at compile-time to an `entier` value. They define the length of each dimension in the array.
- ⟨item-type⟩ is the type of the items in the array.

#### Mulltidimensional arrays

The multidimensional array syntax is just short-hand for arrays of arrays.

```psc
tableau[1, 2] de entier
```

Is identical to:

```psc
tableau[1] de tableau[2] de entier
```

### Structures

```psc
structure début
    ⟨composant⟩ : ⟨type⟩;
    // …
fin
```

**Structures** are user-defined data types that group together different types of variables under a single name. This is particularly useful to handle related data together. Structures are product types.

The contents of a structure consists of a list of variable declarations.

Examples (using [type aliases](#type-aliases)):

```psc
type t_personne = structure début
    nom, prenom : chaîne(50);
    age : entier;
fin;

type t_classe = structure début
    libelle : chaîne(20);
    eleves : tableau[35] de t_personne;
fin;
```

## Declarations

**Declarations** divide the program into named, reusable parts.

### Main program

```psc
début
    // statements…
fin
```

The **main program** is the entry point of the program.

There can be only one main program.

### Constants

```psc
constante ⟨type⟩ ⟨name⟩ := ⟨value⟩;
```

**Constants** name values known at compile-time.

⟨value⟩ is a compile-time expression or an initializer.

#### Example

```psc
constante réel PI := 3.14159;
```

#### Initializers

**Initializers** initialize variables or constants of composed (array or structure) types.

They mainly follow C's braced initialization syntax and rules.

```psc
constant tableau[10] de entier A = { 1,2,3,4,5,6,7,8,9,10 };

constante structure début
    x: entier;
    c: tableau [4] de caractère;
fin B := {
    1
};
```

### Procedures

```psc
procedure ⟨name⟩(⟨formal-parameters⟩) c'est début
    // statements…
fin
```

**Procedures** group together and reuse statements that perform a specific task.

They can have zero or more formal parameters.

#### Example

```psc
procedure sayHello(entF name : chaîne) c'est début
    écrireÉcran("Hello ", name);
fin
```

### Functions

```psc
function ⟨name⟩(⟨formal-parameters⟩) délivre ⟨type⟩ c'est début
    // statements…
    retourne ⟨value⟩;
fin
```

**Functions** group together and reuse statements that perform a specific task and return a value. They are defined as follows:

Like procedures, functions can have zero or more [formal parameters](#formal-parameters).

#### Example

```psc
fonction add(entF a : entier, entF b : entier) délivre entier c'est début
    retourne a + b;
fin
```

### Prototypes

**Prototypes** pre-declare functions and procedures that are defined elsewhere. Their syntax closely matches C's, with the function/procedure signature followed by a semicolon. Example:

```psc
procédure sayHello(entF name : chaîne);
fonction add(entF a : entier, entF b : entier) délivre entier;
```

Unlike C though, parameter names may not be omitted.

A given function/procedure can be prototyped multiple times, given that the signature is the identical.

### Type aliases

```psc
type ⟨name⟩ = ⟨type⟩;
```

**Type aliases** give a name to a type, to add a level of abstraction and improve code semantics.

Example:

```psc
type t_pid = entier;

// Now t_pid is an alias for entier
```

Type aliases are commonly used to define complex array/structure types as they avoid repeating the type. Example:

```psc
type t_personne = structure début
    nom : chaîne(50);
    prenom : chaîne(50);
    age : entier;
fin;

type t_fileDAttente = tableau[50] de t_personne;
```

## Statements

**Statements** are the basic building blocks of a program. They are used to control the flow of execution, perform operations, and make decisions.

### No-op

The **no-op** statement does nothing. It consists of a single semicolon `;`.

### Builtins

Builtins are subroutines provided by the compiler.

#### IO

Builtins related to input/output.

##### `écrireÉcran`

```psc
écrireÉcran(⟨arg1⟩, ⟨arg2⟩, …);
```

The variadic `écrireÉcran` builtin prints the given arguments to the standard output, followed by a newline. Not all types are supported, depending on the target language.

It can also take zero arguments, in which case it just prints a newline.

##### `lireClavier`

```psc
lireClavier(⟨variable⟩);
```

The `lireClavier` builtin reads a value from the standard input and assigns it to the given variable. Not all types are supported, depending on the target language.

#### Files

##### `assigner`

```psc
assigner(⟨nomLog⟩, ⟨nomExt⟩);
```

The `assigner` builtin procedure assigns the given *log*ical file name to the given physical (*ext*erior) file name.

##### `ouvrirAjout`

```psc
ouvrirAjout(⟨nomLog⟩);
```

The `ouvrirAjout` builtin procedure opens the given file in append mode.

##### `ouvrirÉcriture`

```psc
ouvrirÉcriture(⟨nomLog⟩);
```

The `ouvrirÉcriture` builtin procedure opens the given file in write mode.

##### `ouvrirLecture`

```psc
ouvrirLecture(⟨nomLog⟩);
```

The `ouvrirLecture` builtin procedure opens the given file in read mode.

##### `lire`

```psc
lire(⟨nomLog⟩, ⟨variable⟩);
```

The `lire` builtin procedure reads a binary value from the given file and assigns it to the given variable.

##### `écrire`

```psc
écrire(⟨nomLog⟩, ⟨expression⟩);
```

The `écrire` builtin procedure writes the given expression to the given file name in binary.

##### `FdF`

```psc
FdF(⟨nomLog⟩);
```

The `FdF` builtin function tests the end-of-file indicator of the given file and returns `vrai` if it is set, `faux` otherwise.

##### `fermer`

```psc
fermer(⟨nomLog⟩);
```

The `fermer` builtin procedure closes the given file.

### Assignments

```psc
⟨variable⟩ := ⟨expression⟩;
```

**Assignments** assign the value of an expression to a variable, which can be a local variable, an array element, or a field of a structure.

### Expression statements

Any expression followed by a semicolon is a valid statement.

### Local variables

```psc
⟨name⟩ : ⟨type⟩;
⟨name1⟩, ⟨name2⟩ : ⟨type⟩;
```

Declares one or more **local variables**.

Local variables can also have [initializers](#initializers).

```psc
⟨name⟩ : ⟨type⟩ := ⟨expression⟩;
⟨name1⟩, ⟨name2⟩ : ⟨type⟩ := ⟨expression⟩;
```

When multiple variables are declared, they are all initialized to the same value.

### Control Flow

**Control flow** statements are used to control the flow of execution in a program. They allow you to make decisions, repeat statements, and jump to different parts of the code.

### Loops

Loops allow you to repeat a block of code multiple times.

#### While loop

```psc
tant que ⟨condition⟩ faire
    // statements…
finfaire
```

The `tant que` loop executes the statements inside the loop as long as ⟨condition⟩ is true.

⟨condition⟩ can be surrounded by parentheses.

⟨condition⟩ must be a boolean expression or implicitly convertible to boolean.

#### Do &hellip; while loop

```psc
faire
    // statements…
tant que ⟨condition⟩
```

The `faire` loop executes the statements inside the loop at least once, and then repeats the loop as long as ⟨condition⟩ is true.

⟨condition⟩ can be surrounded by parentheses.

⟨condition⟩ must be a boolean expression or implicitly convertible to boolean.

#### Repeat loop

```psc
répéter
    // statements…
jusqu'à ⟨condition⟩
```

The `répéter` loop executes the statements inside the loop at least once, and then repeats the loop as long as ⟨condition⟩ is false.

⟨condition⟩ can be surrounded by parentheses.

⟨condition⟩ must be a boolean expression or implicitly convertible to boolean.

#### For loop

```psc
pour ⟨variable⟩ de ⟨expressionMin⟩ à ⟨expressionMax⟩ faire
    // statements…
finfaire
```

The `pour` loop executes the statements inside the loop for each value of ⟨variable⟩ between ⟨expressionMin⟩ and ⟨expressionMax⟩.

⟨variable⟩, ⟨expressionMin⟩, and ⟨expressionMax⟩ must be integer expressions or implicitly convertible to integer.

⟨variable⟩ must be declared before the loop.

The `pour` loops accepts an optional integer step parameter:

```psc
pour ⟨variable⟩ de ⟨expressionMin⟩ à ⟨expressionMax⟩ pas ⟨expressionStep⟩ faire
    // statements…
finfaire
```

When the step is omitted, the default step is 1.

### Alternatives

**Alternatives** allow you to execute different blocks of code depending on a condition.

#### Si

```psc
si ⟨condition⟩ alors
    // statements…
sinonsi ⟨condition⟩ alors
    // statements…
sinon
    // statements…
finsi
```

The `si` statement executes the statements inside the `alors` block if ⟨condition⟩ is `vrai`.

⟨condition⟩ can be surrounded by parentheses.

⟨condition⟩ must be a boolean expression or implicitly convertible to boolean.

The `sinonsi` blocks are optional. They are executed if the previous `si` block is `faux` and the current `sinonsi` block's ⟨condition⟩ is `vrai`.

The `sinon` block is optional. It is executed if all previous `si` and `sinonsi` blocks are `faux`.

#### Selon

```psc
selon ⟨expression⟩ c'est
    quand ⟨value⟩ =>
        // statements…
    quand ⟨value⟩ =>
        // statements…
    quand autre =>
        // statements…
finselon
```

The `selon` statement executes the `quand` block whose ⟨value⟩ equals the value of ⟨expression⟩, or the `quand autre` block if none of the `quand` blocks match.

The type of ⟨expression⟩ must support the `==` operator.

Cases ⟨value⟩ must be known at compile-time and of the same type as ⟨expression⟩.

Case fall-through is not supported, all cases implicitly break out of the `selon`.

Cases do not define their own scope, so beware of variable name collisions.

## Expressions

An expression is a combination of values, variables, operators, and functions that is evaluated to produce a result. Expressions are fundamental building blocks in programming and are used to perform calculations, make decisions, and manipulate data.

### Values

#### Strings

String literals are enclosed in double quotes (`"`). They can only span a single line.

##### Escape Sequences

| Escape Sequence | Meaning                                                                                       |
| --------------- | --------------------------------------------------------------------------------------------- |
| `\a`            | Alert (Beep, Bell)                                                                            |
| `\b`            | Backspace                                                                                     |
| `\e`            | Escape character                                                                              |
| `\f`            | Formfeed Page Break                                                                           |
| `\n`            | Newline (Line Feed)                                                                           |
| `\r`            | Carriage Return                                                                               |
| `\t`            | Horizontal Tab                                                                                |
| `\v`            | Vertical Tab                                                                                  |
| `\\`            | Backslash                                                                                     |
| `\'`            | Apostrophe or single quotation mark                                                           |
| `\"`            | Double quotation mark                                                                         |
| `\nnn`          | The byte whose numerical value is given by <var>nnn</var> interpreted as an octal number      |
| `\xhh…`         | The byte whose numerical value is given by <var>hh</var>… interpreted as a hexadecimal number |
| `\uhhhh`        | Unicode code point below 10000 hexadecimal                                                    |
| `\Uhhhhhhhh`    | Unicode code point where <var>h</var> is a hexadecimal digit                                  |

TL;DR: same as C, but no `\?` (since this language has no trigraphs).

#### Characters

Character literals consist of a single character enclosed in single quotes (`'`).

They too support [escape sequences](#escape-sequences).

#### Integers

Integers are whole numbers without a decimal point. Integer literals are expressed as a sequence of decimal digits.

#### Reals

Real literals are expressed as a sequence of decimal digits with an optional decimal point. The digits before the decimal point are optional.

#### Booleans

Booleans are either `vrai` (true) or `faux` (false).

### Operations

The following table lists the precedence and associativity of Pseudocode operators. Operators are listed top to bottom, in descending precedence.

| Precedence | Operator                     | Description                                                                                                | Associativity |
| :--------: | ---------------------------- | ---------------------------------------------------------------------------------------------------------- | ------------- |
|     1      | `()`<br>`[]`<br>`.`          | Function/procedure call<br>Array subscript<br>Structure component access                                   | Left-to-right |
|     2      | `+` `-`<br>`NON`<br>`(type)` | Unary plus and minus<br>Logical/bitwise not<br>Cast                                                        | Right-to-left |
|     3      | `*` `/` `%`                  | Multiplication, division, and remainder                                                                    | Left-to-right |
|     4      | `+` `-`                      | Addition and subtraction                                                                                   | Left-to-right |
|     5      | `<` `<=`<br>`>` `>=`         | For relational operators &lt; and &le; respectively<br>For relational operators &gt; and &ge; respectively | Left-to-right |
|     6      | `==` `!=`                    | For relational &equals; and &ne; respectively                                                              | Left-to-right |
|     7      | `XOR`                        | Exclusive or                                                                                               | Left-to-right |
|     8      | `ET`                         | Logical and                                                                                                | Left-to-right |
|     9      | `OU`                         | Logical or                                                                                                 | Left-to-right |

When parsing an expression, an operator which is listed on some row will be bound tighter (as if by parentheses) to its arguments than any operator that is listed on a row further below it. For example, the expression `a + b * c` is parsed as `a + (b * c)`, and not as `(a + b) * c`.

Operators that are in the same cell (there may be several rows of operators listed in a cell) are evaluated with the same precedence, in the given direction.

### Calls

```psc
nomFonction(⟨arg1⟩, ⟨arg2⟩, …)
```

Calls are used to invoke functions and procedures. They are expressions that evaluate to a value. When calling a procedure, the produced value is of type `void` and cannot be used for anything.

⟨arg1⟩, ⟨arg2⟩, &hellip; are [effective parameters](#effective-parameters).

### Conversions

This is a graph of the allowed conversions between types.

```mermaid
flowchart LR
booléen -.faux &rarr; 0<br>vrai &rarr; 1.-> entier
entier -.0 &rarr; faux<br>&ne;0 &rarr; vrai.-> booléen
caractère -.impl-defined.-> entier
entier -.impl-defined.-> caractère
chaîneN["chaîne(<var>N</var>)"] --> chaîne
chaîneN ==Larger string (<var>n</var> > 0)==> chaîneN2["chaîne(<var>N</var> + <var>n</var>) "]
entier --> réel
réel -.round towards zero .->entier
nomFichierLog
arrays["<em>any array</em>"]
structures["<em>any structure</em>"]
```

| Link shape | Conversion kind             |
| ---------- | --------------------------- |
| Solid      | implicit                    |
| Dotted     | explicit (with cast syntax) |
| Thick      | assigment only              |

---

When a conversion is **impl-defined**, the result depends on the rules of the target language.

When a conversion's result isn't specified, identity is assumed.

## Parameters

### Formal parameters

**Formal parameters** define data a function/procedure expects the caller to pass.

Syntax:

```psc
⟨formal-mode⟩ ⟨name⟩ : ⟨type⟩
```

### Effective parameters

**Effective parameters** are the actual values passed to a function/procedure, matching its formal parameters.

Syntax:

```psc
⟨effective-mode⟩ ⟨name⟩
```

### Parameter modes

| name         | formal mode  | effective mode | description                                                                                 |
| ------------ | ------------ | -------------- | ------------------------------------------------------------------------------------------- |
| input        | `entF`       | `entE`         | The value is copied from the caller.                                                        |
| output       | `sortF`      | `sortE`        | The function/procedure initializes the value. The value is undefined before it is assigned. |
| input/output | `entF/sortF` | `entE/sortE`   | The function/procedure may mutate the value on the caller's side.                           |

## Formal grammar

The Pseudocode formal grammar, defined in [LaTax](https://github.com/5cover/latax).

$$
\begin{align*}

&⟨Algorithm⟩ \to ⟨Program⟩^?
\\
&⟨Program⟩ \to \text{programme}\ Identifier\ \text{c'est} ⟨Declaration⟩^*
\\
&⟨Block⟩ \to ⟨Statement⟩^*

\\\\&\textbf{Declarations} \\

&⟨Declaration⟩ \to \begin{Bmatrix*}[l]
    ⟨CompilerDirective⟩ \\
    ⟨Constant⟩ \to \text{constante} ⟨Type⟩ Identifier \text{:=} ⟨Expr⟩\text{;} \\
    ⟨Function⟩ \to ⟨FunctionSignature⟩ \text{;} \\
    ⟨FunctionDefinition⟩ \to ⟨FunctionSignature⟩ \text{c'est}^?\ \text{début} ⟨Block⟩ \text{fin} \\
    ⟨MainProgram⟩ \to \text{début} ⟨Block⟩ \text{fin} \\
    ⟨Nop⟩ \\
    ⟨Procedure⟩ \to ⟨Procedureignature⟩ \text{;} \\
    ⟨ProcedureDefinition⟩ \to ⟨ProcedureSignature⟩ \text{c'est}^?\ \text{début} ⟨Block⟩ \text{fin} \\
    ⟨TypeAlias⟩ \to \text{type}\ Identifier \text{=} ⟨Type⟩ \text{;} \\
\end{Bmatrix*}

\\&\textbf{Statements} \\

&⟨Statement⟩ \to \begin{Bmatrix*}[l]
    ⟨Alternative⟩ \to \begin{split}
    &   ⟨Alternative.If⟩ \\
    &   ⟨Alternative.ElseIf⟩^* \\
    &   ⟨Alternative.Else⟩^? \\
    &   \text{finsi} \\
    \end{split} \\
    ⟨Assignment⟩ \to ⟨Lvalue⟩\text{=}⟨Expr⟩\text{;} \\
    ⟨BuiltinAssigner⟩ \to \text{assigner}\text{(}⟨Lvalue⟩\text{,}⟨Expr⟩\text{)}\text{;} \\
    ⟨BuiltinEcrire⟩ \to \text{écrire}\text{(}⟨Expr⟩\text{,}⟨Expr⟩\text{)}\text{;} \\
    ⟨BuiltinEcrireEcran⟩ \to \text{écrireÉcran}\text{(}⟨Expr⟩^{*\#}\text{)}\text{;} \\
    ⟨BuiltinFermer⟩ \to \text{fermer}\text{(}⟨Expr⟩\text{)}\text{;} \\
    ⟨BuiltinLire⟩ \to \text{lire}\text{(}⟨Expr⟩\text{,}⟨Lvalue⟩\text{)}\text{;} \\
    ⟨BuiltinLireClavier⟩ \to \text{lireClavier}\text{(}⟨Lvalue⟩\text{)}\text{;} \\
    ⟨BuiltinOuvrirAjout⟩ \to \text{ouvrirAjout}\text{(}⟨Expr⟩\text{)}\text{;} \\
    ⟨BuiltinOuvrirEcriture⟩ \to \text{ouvrirÉcriture}\text{(}⟨Expr⟩\text{)}\text{;} \\
    ⟨BuiltinOuvrirLecture⟩ \to \text{ouvrirLecture}\text{(}⟨Expr⟩\text{)}\text{;} \\
    ⟨CompilerDirective⟩\\
    ⟨DoWhileLoop⟩ \to \text{faire} ⟨Block⟩ \text{tant\ que} ⟨Expr⟩ \\
    ⟨ForLoop⟩ \to \begin{split}
    &   \begin{Bmatrix*}[l]
            \text{pour}\ Identifier\ \text{de} ⟨Expr⟩ \text{à} ⟨Expr⟩ \begin{pmatrix}\text{pas} ⟨Expr⟩\end{pmatrix}^? \\
            \text{pour}\text{(}Identifier\ \text{de} ⟨Expr⟩ \text{à} ⟨Expr⟩ \begin{pmatrix}\text{pas} ⟨Expr⟩\end{pmatrix}^?\text{)} \\
        \end{Bmatrix*} \\
    &   \text{faire} ⟨Block⟩ \text{finfaire} \\
    \end{split} \\
    ⟨LocalVariable⟩ \to ⟨VariableDeclaration⟩\begin{pmatrix}\text{:=}⟨Initializer⟩\end{pmatrix}^?\text{;} \\
    ⟨Nop⟩ \\
    ⟨RepeatLoop⟩ \to \text{répéter} ⟨Block⟩ \text{jusqu'à} ⟨Expr⟩ \\
    ⟨Return⟩ \to \text{retourne} ⟨Expr⟩^?\text{;} \\
    ⟨Switch⟩ \to \begin{split}
    &   \text{selon} ⟨Expr⟩ \text{c'est} \\
    &   \begin{Bmatrix*}[l]
            \text{quand} ⟨Expr⟩ \text{=>} ⟨Statement⟩^* \\
            \text{quand\ autre} \text{=>} ⟨Statement⟩^* \\
        \end{Bmatrix*}^+ \\
    &   \text{finselon} \\
    \end{split} \\
    ⟨WhileLoop⟩ \to \text{tant\ que} ⟨Expr⟩ \text{faire} ⟨Block⟩ \text{finfaire} \\
    ⟨Expr⟩ \text{;} \\
\end{Bmatrix*}
\\
&⟨Alternative.If⟩ \to \text{si} ⟨Expr⟩ \text{alors} ⟨Block⟩
\\
&⟨Alternative.ElseIf⟩ \to \text{sinonsi} ⟨Expr⟩ \text{alors} ⟨Block⟩
\\
&⟨Alternative.Else⟩ \to \text{sinon} ⟨Block⟩

\\\\&\textbf{Expressions} \\

&⟨Expr⟩ \to ⟨Expr_{Or}⟩
\\
&⟨Expr_{Or}⟩ \to ⟨Expr_{And}⟩\begin{pmatrix}
    \text{OU}
    ⟨Expr_{And}⟩
\end{pmatrix}^*
\\
&⟨Expr_{And}⟩ \to ⟨Expr_{Xor}⟩\begin{pmatrix}
    \text{ET}
    ⟨Expr_{Xor}⟩
\end{pmatrix}^*
\\
&⟨Expr_{Xor}⟩ \to ⟨Expr_{Equality}⟩\begin{pmatrix}
    \text{XOR}
    ⟨Expr_{Equality}⟩
\end{pmatrix}^*
\\
&⟨Expr_{Equality}⟩ \to ⟨Expr_{Comparison}⟩\begin{pmatrix}
\begin{Bmatrix*}[l]
    \text{!=} \\
    \text{==} \\
\end{Bmatrix*}
⟨Expr_{Comparison}⟩\end{pmatrix}^*
\\
&⟨Expr_{Comparison}⟩ \to ⟨Expr_{AddSub}⟩\begin{pmatrix}
\begin{Bmatrix*}[l]
    \text{<} \\
    \text{<=} \\
    \text{>} \\
    \text{>=} \\
\end{Bmatrix*}
⟨Expr_{AddSub}⟩\end{pmatrix}^*
\\
&⟨Expr_{AddSub}⟩ \to ⟨Expr_{MulDivMod}⟩\begin{pmatrix}
\begin{Bmatrix*}[l]
    \text{-} \\
    \text{+} \\
\end{Bmatrix*}
⟨Expr_{MulDivMod}⟩\end{pmatrix}^*
\\
&⟨Expr_{MulDivMod}⟩ \to ⟨Expr_{Unary}⟩\begin{pmatrix}
\begin{Bmatrix*}[l]
    \text{*} \\
    \text{/} \\
    \text{\%} \\
\end{Bmatrix*}
⟨Expr_{Unary}⟩\end{pmatrix}^*
\\
&⟨Expr_{Unary}⟩ \to \begin{Bmatrix*}[l]
    \begin{Bmatrix*}[l]
        \text{-} \\
        \text{+} \\
        \text{NON} \\
        (⟨Type⟩) \\
    \end{Bmatrix*} ⟨Expr_{Unary}⟩ \\
    ⟨Expr_{Primary}⟩ \\
\end{Bmatrix*}
\\
&⟨Expr_{Primary}⟩ \to \begin{Bmatrix*}[l]
    ⟨Lvalue⟩ \\
    ⟨TerminalRvalue⟩ \\
\end{Bmatrix*}
\\
&⟨Lvalue⟩ \to \begin{Bmatrix*}[l]
    ⟨ArraySubscript⟩ \\
    ⟨ComponentAccess⟩ \\
    ⟨TerminalLvalue⟩ \\
\end{Bmatrix*}
\\
&⟨ArraySubscript⟩ \to ⟨TerminalRvalue⟩⟨Index⟩^+
\\
&⟨ComponentAccess⟩ \to ⟨TerminalRvalue⟩⟨Component⟩^+
\\
&⟨TerminalLvalue⟩ \to \begin{Bmatrix*}[l]
    ⟨BracketedLvalue⟩ \to \text{(}⟨Lvalue⟩\text{)} \\
    ⟨IdentifierReference⟩ \to Identifier \\
\end{Bmatrix*}
\\
&⟨TerminalRvalue⟩ \to \begin{Bmatrix*}[l]
    ⟨Bracketed⟩ \to \text{(}⟨Expr⟩\text{)} \\
    ⟨BuiltinFdf⟩ \to \text{FdF}\text{(}⟨Expr⟩\text{)} \\
    ⟨Call⟩ \to Identifier\text{(}⟨ParameterActual⟩^{*\#}\text{)} \\
    ⟨Literal⟩ \to \begin{Bmatrix*}[l]
        LiteralCharacter \\
        LiteralInteger \\
        LiteralReal \\
        LiteralString \\
        \text{vrai} \\
        \text{faux} \\
    \end{Bmatrix*} \\
    ⟨TerminalLvalue⟩ \\
\end{Bmatrix*}

\\\\&\textbf{Types} \\

&⟨Type⟩ \to \begin{Bmatrix*}[l]
    ⟨AliasReference⟩ \to Identifier \\
    ⟨Array⟩ \to \text{tableau} \begin{pmatrix}\text{[}⟨Expr⟩\text{]}\end{pmatrix}^+ \text{de} ⟨Type⟩ \\
    ⟨Boolean⟩ \to \text{booléen} \\
    ⟨Character⟩ \to \text{caractère} \\
    ⟨File⟩ \to \text{nomFichierLog} \\
    ⟨Integer⟩ \to \text{entier} \\
    ⟨Real⟩ \to \text{réel} \\
    ⟨String⟩ \to \text{chaîne} \\
    ⟨StringLengthed⟩ \to \text{chaîne}\text{(}⟨Expr⟩\text{)} \\
    ⟨Structure⟩ \to \text{structure\ début} ⟨Component⟩^+ \text{fin} \\
\end{Bmatrix*}
\\
&⟨Component⟩ \to \begin{Bmatrix*}[l]
    ⟨CompilerDirective⟩ \\
    ⟨VariableDeclaration⟩\text{;} \\
\end{Bmatrix*}

\\\\&\textbf{Other} \\

&⟨CompilerDirective⟩ \to \begin{Bmatrix*}[l]
    \text{\#}\text{assert}⟨Expr⟩⟨Expr⟩^?\\
    \text{\#}\text{eval}\ \text{expr}⟨Expr⟩\\
    \text{\#}\text{eval}\ \text{type}⟨Type⟩\\
\end{Bmatrix*}
\\
&⟨ParameterFormal⟩ \to \begin{Bmatrix*}[l]
    \text{entF} \\
    \text{sortF} \\
    \text{entF/sortF} \\
\end{Bmatrix*}Identifier\text{:}⟨Type⟩
\\
&⟨ParameterActual⟩ \to \begin{Bmatrix*}[l]
    \text{entE} \\
    \text{sortE} \\
    \text{entE/sortE} \\
\end{Bmatrix*}⟨Expr⟩
\\
&⟨VariableDeclaration⟩ \to Identifier^{+\#}\text{:}⟨Type⟩
\\
&⟨FunctionSignature⟩ \to \text{fonction}\ Identifier\text{(}⟨ParameterFormal⟩^{*\#}\text{)} \text{délivre} ⟨Type⟩
\\
&⟨ProcedureSignature⟩ \to \text{procédure}\ Identifier\text{(}⟨ParameterFormal⟩^{*\#}\text{)}
\\
&⟨Nop⟩ \to \text{;}
\\
&⟨Initializer⟩ \to \begin{Bmatrix*}[l]
    ⟨Expr⟩\\
    ⟨Braced⟩ \to \text{\{}
        \begin{Bmatrix*}[l]
            \begin{pmatrix}
                ⟨Designator⟩^+
                \text{:=}
            \end{pmatrix}^?
            ⟨Initializer⟩ \\
            ⟨CompilerDirective⟩ \\
        \end{Bmatrix*}^{*\#}
    \text{\}}\\
\end{Bmatrix*}
\\
&⟨Designator⟩ \to \begin{Bmatrix*}[l]
    ⟨Component⟩ \\
    ⟨Index⟩ \\
\end{Bmatrix*}
\\
&⟨Component⟩ \to \text{.}Identifier
\\
&⟨Index⟩ \to \text{[}⟨Expr⟩^{+\#}\text{]}

\end{align*}
$$
