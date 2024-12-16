# Le Zen du Pseudocode

1. La sémantique plutôt que la syntaxe
2. La syntaxe plutôt que la convention
3. L'explicite plutôt que l'implicite
4. La lecture du code est plus importante que son écriture
5. Le non-déterminisme entre les langages cibles est acceptable

## Explication

### 1. La sémantique plutôt que la syntaxe

*Donnez la priorité à la signification et au comportement du code (sémantique) plutôt qu'à sa structure et à sa forme (syntaxe).*

Le Pseudocode est fait pour la sémantique. Il n'y a aucune contrainte d'exécution puisque le code ne s'exécutera jamais. Privilégiez donc l'approche qui offre la meilleure sémantique.

En pratique, cela signifie que le compilateur doit être *flexible* : toute syntaxe qui n'est pas nécessaire à l'interprétation humaine du code ne doit pas non plus l'être pour le compilateur.

### 2. La syntaxe plutôt que la convention

*Appréciez une syntaxe explicite et claire plutôt que de vous fier à des conventions ou à des idiomes.*

La syntaxe est *appliquée* automatiquement par le compilateur. Les conventions nécessitent un contrôle de qualité permanent, qui peut être fourni par le compilateur, mais une configuration supplémentaire peut être requise.

L'intégration de conventions communes dans la syntaxe supprime complètement cette marge d'erreur. Elle crée également un *consensus* autour de ces conventions ; fini les débats improductifs sur le style de code.

### 3. Explicite plutôt qu'implicite

*Privilégiez les déclarations et les instructions explicites plutôt que les comportements implicites ou cachés.*

Le comportement d'un programme doit être explicite et prévisible, afin d'améliorer la lisibilité et de minimiser la charge mentale nécessaire à sa compréhension.

### 4. La lecture du code est plus importante que son écriture

*Rendez le code facile à lire et à comprendre, même si cela signifie le rendre plus verbeux ou complexe à écrire.*

Le code peut être lu un nombre *illimité* de fois. Mais il n'est écrit qu'une seule fois.

Il est donc plus important que le code soit facile à *lire* qu'à *écrire*.

### 5. Le non-déterminisme entre les langages cibles est acceptable

*Permet un comportement non déterministe (ce qui signifie que la même entrée peut ne pas toujours produire la même sortie) selon le langage cible dans lequel le code a été compilé.*

Il est acceptable d'être non déterministe (code qui donne un résultat différent selon le langage cible) mais de le faire *explicitement* pour que le code sujet aux bogues se démarque.

Ce non-déterminisme s'applique également au résultat de la compilation. Les langages cibles sont libres de provoquer des erreurs de compilation s'ils ne prennent pas en charge une fonctionnalité spécifique du compilateur, par exemple.

## Psdc

Psdc (qui signifie *Pseudocode compiler*) a été conçu pour automatiser la tâche fastidieuse de conversion du Pseudocode en d'autres langages.

Il ne supposera pas l'intention du code ni n'écrira de code d'opinion qui adhère à des solutions spécifiques.

Par conséquent, Psdc n'autorisera rien que le langage cible ne permette pas. Pour C, cela peut être&nbsp;:

- Impression/Saisie de booléens (type `booléen`)
- Impression/Saisie de fichiers (type `nomFichierLog`)

Vous pouvez bien sûr contourner ces limitations en implémentant vous-même la logique. Exemple&nbsp;:

```text
b : booléen ;

// écrireEcran(b); // Interdit - le résultat souhaité n'est pas clair
// à moins que le langage cible ne fournisse un moyen par défaut d'imprimer des booléens (not the case for C).

si (b) alors
écrireEcran("vrai");
sinon
écrireEcran("faux");
enfin
```
