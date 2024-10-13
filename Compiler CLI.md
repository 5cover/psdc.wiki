# Compiler CLI

## Examples

Compile to C from file `program.psc` to `program.c`

```sh
psdc c program.psc -o program.c
```

The first argument (`c`) indicates the target language. It is mandatory. As of now, only C is supported.
