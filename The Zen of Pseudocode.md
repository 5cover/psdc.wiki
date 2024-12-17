# The Zen of Pseudocode

1. Semantics over syntax
2. Syntax over convention
3. Explicit over implicit
4. Reading code is more important than writing it
5. Non-determinism across target languages is acceptable

## Explanation

### 1. Semantics over syntax

*Prioritize the meaning and behavior of code (semantics) over its structure and form (syntax).*

Pseudocode is made for semantics. There are no runtime constraints since code will never run. So favor the approach that offers the best semantics.

In practice, this means the compiler should be *flexible*: any syntax that isn't necessary for human interpretation of the code shouldn't be to the compiler either.

### 2. Syntax over convention

*Value explicit and clear syntax over relying on conventions or idioms.*

Syntax is *enforced* by the compiler automatically. Conventions require linting to be enforced, which might be provided by the compiler, but additional configuration could be required.

Integrating common conventions as part of the syntax removes this margin for error completely. It also creates a *consensus* around said conventions; no more unproductive code style debates.

### 3. Explicit over implicit

*Favor explicit declarations and statements over implicit or hidden behavior.*

The behavior of a program should be explicit and predicable, in order to improve legibility and minimize the mental overhead required to understand it.

### 4. Reading code is more important than writing it

*Make code easy to read and understand, even if it means making it more verbose or complex to write.*

Code can be read an *unlimited* amount of times. But it is written only *once*.

Therefore it is more important for code to be easy to *read* than to be easy to *write*.

### 5. Non-determinism across target languages is acceptable

*Allows non-deterministic behavior (meaning that the same input may not always produce the same output) depending on which target language the code was compiled to.*

It's acceptable to be non-deterministic (code that gives a different result depending on the target language) but be so *explicitly* so bug-prone code stands out.

This non-determinism also applies to the compilation output. Target languages are free to cause compilation errors if they don't support a specific compiler feature, for example.

## Psdc

Psdc (which stands for *Pseudocode compiler*) was designed to automate the painstaking task of converting Pseudocode to other languages.

It will not assume the intent of the code or write opiniated code that adheres to specific solutions.

Therefore, Psdc will not allow anything that the target language doesn't. For C, this can be:

- Printing/Inputting booleans (`booléen` type)
- Printing/Inputting files (`nomFichierLog` type)

Of course, you can circumvent these limitations by implementing the logic yourself. Example:

```text
b : booléen;

// écrireEcran(b); // Interdit - ce n'est pas clair quel est l'affichage désiré
// sauf si le langage cible fournit une manière par défaut d'afficher des booléens (ce n'est pas le cas du C).
ar
si (b) alors
    écrireEcran("vrai");
sinon
    écrireEcran("faux");
finsi
```
