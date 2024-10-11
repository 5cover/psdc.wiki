# Pseudocode 23 (codename FVR-0)

This is the earliest supported version.

**Effective duration** : university year 2023-2024

- [Whitespace](#whitespace)
- [Identifiers](#identifiers)
- [Program](#program)
- [Comments](#comments)
  - [Single-line](#single-line)
  - [Multi-line](#multi-line)
- [Compiler directives](#compiler-directives)
  - [assert](#assert)
  - [eval expr](#eval-expr)
  - [eval type](#eval-type)
- [Types](#types)
  - [Primitives](#primitives)
    - [entier](#entier)
    - [réel](#réel)
    - [booléen](#booléen)
    - [caractère](#caractère)
    - [chaîne](#chaîne)
    - [chaîne(N)](#chaînen)
  - [Arrays](#arrays)
  - [Structures](#structures)
- [Declarations](#declarations)
  - [Main program](#main-program)
  - [Constants](#constants)
  - [Procedures](#procedures)
    - [Formal parameters](#formal-parameters)
  - [Functions](#functions)
    - [Formal parameters](#formal-parameters-1)
  - [Prototypes](#prototypes)
  - [Type aliases](#type-aliases)
- [Statements](#statements)
  - [No-op](#no-op)
  - [Builtins](#builtins)
    - [IO](#io)
      - [ecrireEcran](#ecrireecran)
      - [lireClavier](#lireclavier)
    - [Files](#files)
      - [assigner](#assigner)
      - [ouvrirAjout](#ouvrirajout)
      - [ouvrirEcriture](#ouvrirecriture)
      - [ouvrirLecture](#ouvrirlecture)
      - [lire](#lire)
      - [ecrire](#ecrire)
      - [FdF](#fdf)
      - [fermer](#fermer)
  - [Assignments](#assignments)
  - [Expression statements](#expression-statements)
  - [Local variables](#local-variables)
    - [Initializers](#initializers)
      - [Designators](#designators)
  - [Control Flow](#control-flow)
  - [Loops](#loops)
    - [While loop](#while-loop)
    - [Do..while loop](#dowhile-loop)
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
      - [Escape Sequences](#escape-sequences-1)
    - [Integers](#integers)
    - [Reals](#reals)
    - [Booleans](#booleans)
  - [Operations](#operations)
    - [Calls](#calls)
      - [Effective parameters](#effective-parameters)
  - [Conversions](#conversions)

```mermaid
flowchart LR

Whitespace[<a href="#whitespace">Whitespace</a>]

Identifiers[<a href="#identifiers">Identifiers</a>]

Program[<a href="#program">Program</a>]

Comments[<a href="#comments">Comments</a>]
         --> SingleLine[<a href="#single-line">Single-line</a>]
         --> MultiLine[<a href="#multi-line">Multi-line</a>]

CompilerDirectives([<a href="#compiler-directives">Compiler directives</a>])
                   --> assert[<a href="#assert">assert</a>]
                   --> evalExpr[<a href="#eval-expr">eval expr</a>]
                   --> evalType[<a href="#eval-type">eval type</a>]

Types[<a href="#types">Types</a>]
      --> Primitives[<a href="#primitives">Primitives</a>]
                     --> entier[<a href="#entier">entier</a>]
          Primitives --> réel[<a href="#réel">réel</a>]
          Primitives --> booléen[<a href="#booléen">booléen</a>]
          Primitives --> caractère[<a href="#caractère">caractère</a>]
          Primitives --> chaîne[<a href="#chaîne">chaîne</a>]
          Primitives --> chaîneN[<a href="#chaînen">chaîne&lpar;<var>N</var>&rpar;</a>]
Types --> Arrays[<a href="#arrays">Arrays</a>]
Types --> Structures[<a href="#structures">Structures</a>]

Declarations[<a href="#declarations">Declarations</a>]
             --> MainProgram[<a href="#main-program">Main program</a>]
Declarations --> Constants[<a href="#constants">Constants</a>]
Declarations --> Procedures[<a href="#procedures">Procedures</a>] --> FormalParameters[<a href="#formal-parameters">Formal parameters</a>]
Declarations --> Functions[<a href="#functions">Functions</a>] --> FormalParameters
Declarations --> Prototypes[<a href="#prototypes">Prototypes</a>]
Declarations --> TypeAliases[<a href="#type-aliases">Type aliases</a>]

Statements[<a href="#statements">Statements</a>]
           --> NoOp([<a href="#no-op">No-op</a>])
Statements --> Builtins[<a href="#builtins">Builtins</a>] --> IO[<a href="#io">IO</a>]
                                                                 --> ecrireEcran[<a href="#ecrire-ecran">ecrireEcran</a>]
                                                              IO --> lireClavier[<a href="#lire-clavier">lireClavier</a>]
               Builtins --> Files[<a href="#files">Files</a>]
                                  --> assigner[<a href="#assigner">assigner</a>]
                            Files --> ouvrirAjout[<a href="#ouvrir-ajout">ouvrirAjout</a>]
                            Files --> ouvrirEcriture[<a href="#ouvrir-ecriture">ouvrirEcriture</a>]
                            Files --> ouvrirLecture[<a href="#ouvrir-lecture">ouvrirLecture</a>]
                            Files --> lire[<a href="#lire">lire</a>]
                            Files --> ecrire[<a href="#ecrire">ecrire</a>]
                            Files --> fermer[<a href="#fermer">fermer</a>]
Statements --> Assignments[<a href="#assignments">Assignments</a>]
Statements --> ExpressionStatements[<a href="#expression-statements">Expression statements</a>]
Statements --> LocalVariables[<a href="#local-variables">Local variables</a>]
                              --> Initializers[<a href="#initializers">Initializers</a>]
                                               --> Designators[<a href="#designators">Designators</a>]
Statements --> ControlFlow[<a href="#control-flow">Control Flow</a>]
                           --> Loops[<a href="#loops">Loops</a>]
                                     --> WhileLoop[<a href="#while-loop">While loop</a>]
                               Loops --> DoWhileLoop[<a href="#do-while-loop">Do..while loop</a>]
                               Loops --> RepeatLoop[<a href="#repeat-loop">Repeat loop</a>]
                               Loops --> ForLoop[<a href="#for-loop">For loop</a>]
               ControlFlow --> Alternatives[<a href="#alternatives">Alternatives</a>]
                                            --> Si[<a href="#si">Si</a>]
                               Alternatives --> Selon[<a href="#selon">Selon</a>]

Expressions[<a href="#expressions">Expressions</a>]
            --> Values[<a href="#values">Values</a>]
                       --> Strings[<a href="#strings">Strings</a>] --> EscapeSequences[<a href="#escape-sequences">Escape Sequences</a>]
                Values --> Characters[<a href="#characters">Characters</a>] --> EscapeSequences
                Values --> Integers[<a href="#integers">Integers</a>]
                Values --> Reals[<a href="#reals">Reals</a>]
                Values --> Booleans[<a href="#booleans">Booleans</a>]
Expressions --> Operations[<a href="#operations">Operations</a>]
                           --> Calls[<a href="#calls">Calls</a>] --> EffectiveParameters[<a href="#effective-parameters">Effective parameters</a>]
Expressions --> Conversions([<a href="#conversions">Conversions</a>])
```

`Expressions --> Operations`: operator precedence table (also presents component access && call)

Unofficial features are marked by stadium-shaped nodes.

## Whitespace

In Pseudocode 23, whitespace is considered **insignificant**. This means means that extra spaces, tabs, and newlines (or any other Unicode whitespace character) do not affect the meaning of the code.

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

**Explanation**: an identifier is made of 1 or more Unicode letters, underscore and digits. The first character of an identifier may not be a digit.

## Program

The **program** is the most fundamental construct, as it is present in any Pseudocode 23 file. Its syntax is as follows:

```psc
programme <name> c'est
```

Where `<name>` is an identifier indicating the name of the program.

The **program** starts after the `c'est` and continues until the end of the file.

## Comments

**Comments** are used to document code and make it more readable. There are two types of comments in Pseudocode 23: single-line and multi-line.

### Single-line

**Single-line comments** start with `//` and continue until the end of the line.

```psc
// This is a single-line comment
```

### Multi-line

**Multi-line comments** start with `/*` and end with `*/`. They can span multiple lines.

```psc
/* This is a multi-line

comment
*/
```

## Compiler directives

**Compiler directives** are special instructions executed as compilation time.

### assert

Syntax: `#assert <expr> <message>`

Static assertion. If `<expr>` is `faux`, the program is halted and `<message>` is displayed. `<expr>` must be implicitly convertible to the `booléen`. `<message>` is optional and must be implicitly convertible to `chaîne`.

Example:

```psc
#assert faux
#assert 1 == 1 "This should never fail"
```

### eval expr

Syntax: `#eval expr <expr>`

Evaluates a compile-time expression and its type and adds the result to the message list.

Example:

```psc
#eval expr 1 + 1 // Prints "entier: 2"
```

### eval type

Syntax: `#eval type <type>`

Evaluate a type and adds the result to the message list.

Example:

```psc
#eval type entier // Prints "entier"
```

## Types

**Types** are used to define the kind of data that a variable can hold. Pseudocode 23 has the following types:

### Primitives

#### entier

#### réel

#### booléen

#### caractère

#### chaîne

#### chaîne(N)

### Arrays

### Structures

## Declarations

### Main program

### Constants

### Procedures

#### Formal parameters

### Functions

#### Formal parameters

### Prototypes

### Type aliases

## Statements

### No-op

### Builtins

#### IO

##### ecrireEcran

##### lireClavier

#### Files

##### assigner

##### ouvrirAjout

##### ouvrirEcriture

##### ouvrirLecture

##### lire

##### ecrire

##### FdF

##### fermer

### Assignments

### Expression statements

### Local variables

#### Initializers

##### Designators

### Control Flow

### Loops

#### While loop

#### Do..while loop

#### Repeat loop

#### For loop

### Alternatives

#### Si

#### Selon

## Expressions

An expression is a combination of values, variables, operators, and functions that is evaluated to produce a result. Expressions are fundamental building blocks in programming and are used to perform calculations, make decisions, and manipulate data.

### Values

#### Strings

##### Escape Sequences

#### Characters

##### Escape Sequences

#### Integers

#### Reals

#### Booleans

### Operations

#### Calls

##### Effective parameters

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

Link shape|Conversion kind
-|-
Solid|implicit
Dotted|explicit (with cast syntax)
Thick|assigment only

---

When a conversion is **impl-defined**, the result depends on the rules of the target language.

When a conversion's result isn't specified, identity is assumed.
