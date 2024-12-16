# Interface ligne de commande compilateur

## Exemples

Compiler en C à partir du fichier `program.psc` vers `program.c`

```sh
psdc c program.psc -o program.c
```

Le premier argument (`c`) indique le langage cible. Il est obligatoire. Pour l'instant, seul le C est pris en charge.
