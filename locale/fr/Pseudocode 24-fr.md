# Pseudocode 24 (nom de code CLM-T)

**Effective duration** : university year 2024 &ndash; 2025

## Table of contents

- [Table of contents](#table-of-contents)
- [Avant-propos — Le Pseudocode et Vous](#avant-propos--le-pseudocode-et-vous)
- [Changelog](#changelog)
- [Règles d'orthographe](#règles-dorthographe)
- [Espaces blancs](#espaces-blancs)
- [Identifiants](#identifiants)
- [Programme](#programme)
- [Commentaires](#commentaires)
  - [Sur une seule ligne](#sur-une-seule-ligne)
  - [Sur plusieurs lignes](#sur-plusieurs-lignes)
- [Directives du compilateur](#directives-du-compilateur)
  - [assert](#assert)
    - [Exemple](#exemple)
  - [eval expr](#eval-expr)
    - [Exemple](#exemple-1)
  - [eval type](#eval-type)
    - [Exemple](#exemple-2)
- [Types](#types)
  - [Primitives](#primitives)
    - [`entier`](#entier)
    - [`réel`](#réel)
    - [`booléen`](#booléen)
    - [`caractère`](#caractère)
    - [`chaîne`](#chaîne)
    - [`chaîne(N)`](#chaînen)
  - [Tableaux](#tableaux)
    - [Tableaux multidimensionnels](#tableaux-multidimensionnels)
  - [Structures](#structures)
- [Déclarations](#déclarations)
  - [Programme principal](#programme-principal)
  - [Constantes](#constantes)
    - [Exemple](#exemple-3)
    - [Initialiseurs](#initialiseurs)
  - [Procédures](#procédures)
    - [Exemple](#exemple-4)
  - [Fonctions](#fonctions)
    - [Exemple](#exemple-5)
  - [Prototypes](#prototypes)
  - [Alias ​​de type](#alias-de-type)
- [Instructions](#instructions)
  - [No-op](#no-op)
  - [Builtins](#builtins)
    - [IO](#io)
      - [`écrireÉcran`](#écrireécran)
      - [`lireClavier`](#lireclavier)
    - [Fichiers](#fichiers)
      - [`assigner`](#assigner)
      - [`ouvrirAjout`](#ouvrirajout)
      - [`ouvrirÉcriture`](#ouvrirécriture)
      - [`ouvrirLecture`](#ouvrirlecture)
      - [`lire`](#lire)
      - [`écrire`](#écrire)
      - [`FdF`](#fdf)
      - [`fermer`](#fermer)
  - [Affectations](#affectations)
  - [Instructions d'expression](#instructions-dexpression)
  - [Variables locales](#variables-locales)
  - [Bloc anonyme](#bloc-anonyme)
  - [Flux de contrôle](#flux-de-contrôle)
  - [Boucles](#boucles)
    - [Boucle tant que](#boucle-tant-que)
    - [Boucle faire tant que](#boucle-faire-tant-que)
    - [Boucle répéter jusqu'à](#boucle-répéter-jusquà)
    - [Boucle pour](#boucle-pour)
  - [Alternatives](#alternatives)
    - [Si](#si)
    - [Selon](#selon)
- [Expressions](#expressions)
  - [Valeurs](#valeurs)
    - [Chaînes](#chaînes)
    - [Caractères](#caractères)
    - [Séquences d'échappement](#séquences-déchappement)
    - [Entiers](#entiers)
    - [Réels](#réels)
    - [Booléens](#booléens)
  - [Opérations](#opérations)
  - [Appels](#appels)
  - [Conversions](#conversions)
- [Paramètres](#paramètres)
  - [Paramètres formels](#paramètres-formels)
  - [Paramètres effectifs](#paramètres-effectifs)
  - [Modes de paramètres](#modes-de-paramètres)

## Avant-propos &mdash; Le Pseudocode et Vous

Cette nouvelle révision du fameux langage Pseudocode se concentre sur un mot d'ordre : **familiarité**

Finis les constructions ésotériques et les choix syntaxiques obscurs (enfin presque).

À l'ordre du jour&nbsp;: facilité d'utilisation et simplicité.

## Changelog

- Supression du mot-clé `c'est` du programme principale, procédures, fonctions
- Le type d'une variable vient désormais avant le nom: `⟨type⟩ : ⟨nom⟩`
- Les variables peuvent donc être initialisées indépendamment: `⟨type⟩ : ⟨nom1⟩ := ⟨init⟩; ⟨nom2⟩ := ⟨init⟩, ...;`
- Les tableaux commencent désormais à l'indice 0.
- La syntaxe des types tableaux a changé&nbsp;: `tableau⟨type-element⟩[⟨dimension1⟩][⟨dimension2⟩][...][⟨dimensionN⟩]`
- La syntaxe des constantes a changé&nbsp;: `constante ⟨type⟩ : ⟨nom⟩ := ⟨init⟩`
- La syntaxe des alias de type a changé&nbsp;: `type ⟨type⟩ : ⟨nom⟩`
- La procédure builtin `lireClavier` est désormais une forme spéciale: `⟨lvalue⟩ = lire();`
  - Noter l'utilisation du symbole `=` (`:=` est aussi autorisé)
  - Cette forme est équivalente à une affectation
- La procédure builtin `écrireÉcran` a été renommée en `écrire`
- Nouvelle fonction builtin : `ent(réel) -> entier` : obtient la partie entière d'un réel.
- La gestion des fichiers a été supprimée du langage
- Le mot-clé `finsi` a été renommé en `fin_si`
- Le mot-clé `sinonsi` a été renommé en `sinon_si`
- Les mot-clés `tant` et `que` ont été combinées en `tant_que`
- Le corps d'une boucle `tant_que` est désormais terminé par le mot-clé `fin_tant_que` et est suivi d'un point-virgule (`;`)
- La boucle `pour` a été simplifiée
- Les parenthèses sont désormais obligatoires autoures des conditions de strucutre de contrôle
- Mot clé `finselon` renommé en `fin_selon`
- Procédures et fonctions : suppression des modes de paramètre, simplification des paramètres en sortie/entrée sortie
- Préfixe explicite des paramètres en sortie formels et effectifs

todo: appliquer les changements au standard below

## Règles d'orthographe

Le Pseudocode est **sensible à la casse**. Les accents et les diacritiques sont significatifs, sauf dans les mots réservés (mots-clés et [builtins](#builtins)). Cela signifie que la fonction intégrée [écrireÉcran](#écrireécran) peut être orthographiée `écrireEcran` ou `ecrireEcran`, mais pas `écrireécran`.

## Espaces blancs

Les **espaces blancs** sont considérés comme **insignifiants**. Cela signifie que les espaces supplémentaires, les tabulations et les sauts de ligne (ou tout autre caractère d'espacement Unicode) n'affectent pas la signification du code.

Par exemple, les instructions suivantes sont équivalentes :

```psc
x : entier ;
```

et

```psc
x   : 
      entier  
 ;
```

## Identifiants

Les **identifiants** sont définis par l'expression régulière PCRE2 suivante&nbsp;: `[\p{L}_][\p{L}_0-9]*`

**Explication**&nbsp;: un identifiant se compose d'une ou plusieurs lettres Unicode, d'un trait de soulignement ou de chiffres. Le premier caractère ne peut pas être un chiffre.

## Programme

```psc
programme ⟨nom⟩ c'est
```

Le **programme** est la construction la plus fondamentale, car il est présent dans tout fichier Pseudocode.

⟨nom⟩ est un identifiant indiquant le nom du programme.

Le programme commence après le `c'est` et continue jusqu'à la fin du fichier.

## Commentaires

Les **commentaires** sont utilisés pour documenter le code et le rendre plus lisible. Il existe deux types de commentaires&nbsp;: sur une seule ligne et sur plusieurs lignes.

Les commentaires n'affectent pas la signification du programme, mais ils séparent les jetons, agissant effectivement comme des espaces.

### Sur une seule ligne

Les **commentaires sur une seule ligne** commencent par `//` et continuent jusqu'à la fin de la ligne.

```psc
// Ceci est un commentaire sur une seule ligne
```

### Sur plusieurs lignes

Les **commentaires sur plusieurs lignes** commencent par `/*` et se terminent par `*/`. Ils peuvent s'étendre sur plusieurs lignes.

```psc
/* Ceci est un multiligne

clown comment
*/
```

## Directives du compilateur

Les **directives de compilateur** sont des instructions spéciales exécutées au moment de la compilation.

### assert

```psc
#assert ⟨expr⟩ ⟨message⟩
```

Assertion statique. Si ⟨expr⟩ est faux, le programme est arrêté et ⟨message⟩ est affiché. ⟨expr⟩ doit être implicitement convertible vers le type `booléen`. ⟨message⟩ est facultatif et doit être implicitement convertible vers le type `chaîne`.

#### Exemple

```psc
#assert faux
#assert 1 == 1 "Ceci ne devrait jamais échouer"
```

### eval expr

```psc
#eval expr ⟨expr⟩
```

Affiche la valeur et le type d'une expression connue au moment de la compilation.

#### Exemple

```psc
#eval expr 1 + 1 // Affiche "entier: 2"
```

### eval type

```psc
#eval type ⟨type⟩
```

Affiche les informations d'un type.

#### Exemple

```psc
#eval type entier // Affiche "entier"
```

## Types

Les **types** définissent le type de données qu'une variable peut contenir.

### Primitives

Les **types primitifs** sont les types les plus basiques. Ils sont utilisés pour représenter des valeurs simples, telles que les scalaires, des valeurs de vérité et les chaînes.

#### `entier`

Le type `entier` représente des entiers.

#### `réel`

Le type `réel` représente des nombres réels.

#### `booléen`

Le type `booléen` représente des valeurs booléennes. Les valeurs de véritées sont exprimées avec les mot-clés `vrai` et `faux`.

#### `caractère`

Le type `caractère` représente des caractères. L'encodage est défini par le langage cible.

#### `chaîne`

Le type `chaîne` représente des chaînes de longueur connue à l'exécution.

#### `chaîne(N)`

Le type `chaîne(N)` représente des chaînes de longueur connue à la compilation. <var>N</var> définit la longueur maximale de la chaîne. L'encodage est défini par le langage cible.

### Tableaux

```psc
tableau[⟨longueur⟩] de ⟨type-element⟩
```

Les **tableaux** sont utilisés pour représenter des collections de valeurs de même type.

- ⟨longueur⟩ est une expression unique ou une liste d'expressions séparées par des virgules qui s'évaluent au moment de la compilation à une valeur `entier`. Elles définissent la longueur de chaque dimension du tableau.
- ⟨type-element⟩ est le type des éléments du tableau.

#### Tableaux multidimensionnels

La syntaxe des tableaux multidimensionnels n'est qu'un raccourci pour des tableaux de tableaux.

```psc
tableau[1, 2] de entier
```

Est un raccourci pour&nbsp;:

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

Les **structures** sont des types de données définis par l'utilisateur qui regroupent différents types de variables sous un seul nom. Cela est particulièrement utile pour gérer ensemble des données liées. Les structures implémentent les types en produit.

Le contenu d'une structure consiste en une liste de déclarations de variables.

Exemples (utilisant les [alias de types](#alias-de-type))&nbsp;:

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

## Déclarations

Les **déclarations** divisent le programme en parties nommées et réutilisables.

### Programme principal

```psc
début
    // instructions…
fin
```

Le **programme principal** est le point d'entrée du programme.

Il doit y avoir exactement un programme principal.

### Constantes

```psc
constante ⟨type⟩ ⟨nom⟩ := ⟨valeur⟩;
```

Les **constantes** désignent des valeurs connues au moment de la compilation.

⟨valeur⟩ est une expression connue au moment de la compilation ou un initialiseur.

#### Exemple

```psc
constante réel PI := 3.14159;
```

#### Initialiseurs

Les **initialiseurs** initialisent les variables ou les constantes de types composés (tableau ou structure).

Ils suivent principalement la syntaxe et les règles d'initialisation entre accolades du C.

```psc
constant tableau[10] de entier A = { 1,2,3,4,5,6,7,8,9,10 };

constante structure début
    x: entier;
    c: tableau [4] de caractère;
fin B := {
    1
};
```

### Procédures

```psc
procedure ⟨nom⟩(⟨paramètres-formels⟩) c'est début
    // instructions…
fin
```

Les **procédures** regroupent et réutilisent des instructions qui exécutent une tâche spécifique.

Elles peuvent avoir zéro ou plusieurs [paramètres formels](#paramètres-formels).

#### Exemple

```psc
procedure sayHello(entF name : chaîne) c'est début
    écrireÉcran("Hello ", name);
fin
```

### Fonctions

```psc
function ⟨nom⟩(⟨paramètres-formels⟩) délivre ⟨type⟩ c'est début
    // instructions…
    retourne ⟨valeur⟩;
fin
```

**Les fonctions** regroupent et réutilisent des instructions qui exécutent une tâche spécifique et renvoient une valeur. Elles sont définies comme suit&nbsp;:

Comme les procédures, les fonctions peuvent avoir zéro ou plusieurs [paramètres formels](#paramètres-formels).

#### Exemple

```psc
fonction add(entF a : entier, entF b : entier) délivre entier c'est début
    retourne a + b;
fin
```

### Prototypes

Les **prototypes** pré-déclarent des fonctions et des procédures définies ailleurs. La syntaxe rappelle celle du C, avec la signature suivie d'un point-virgule. Exemple&nbsp;:

```psc
procédure sayHello(entF name : chaîne);
fonction add(entF a : entier, entF b : entier) délivre entier;
```

Contrairement au C, les noms de paramètres ne peuvent pas être omis.

Une fonction/procédure donnée peut être prototypée plusieurs fois, à condition que toutes les signatures soient identiques.

### Alias ​​de type

```psc
type ⟨nom⟩ = ⟨type⟩;
```

Les **alias de type** dénomment un nouveau type, afin d'ajouter un niveau d'abstraction et d'améliorer la sémantique du code.

Exemple :

```psc
type t_pid = entier;

// Maintenant t_pid est un alias pour entier
```

Les alias de type sont couramment utilisés pour définir des types de tableau/structure complexes car ils évitent de répéter le type. Exemple&nbsp;:

```psc
type t_personne = structure début
    nom : chaîne(50);
    prenom : chaîne(50);
    age : entier;
fin;

type t_fileDAttente = tableau[50] de t_personne;
```

## Instructions

Les **instructions** sont les éléments de base d'un programme. Elles sont utilisées pour contrôler le flux d'exécution, effectuer des opérations et prendre des décisions.

### No-op

L'instruction **no-op** ne fait rien. Elle se compose d'un seul point-virgule `;`.

### Builtins

Les **builtins** sont des sous-routines fournies par le compilateur.

#### IO

Builtins liés à entrée/sortie.

##### `écrireÉcran`

```psc
écrireÉcran(⟨arg1⟩, ⟨arg2⟩, …);
```

Le builtin variadique `écrireÉcran` affiche les arguments donnés sur la sortie standard, suivis d'un saut de ligne. Tous les types ne sont pas pris en charge, selon le langage cible.

Il peut également prendre zéro argument, auquel cas il affiche simplement un saut de ligne.

##### `lireClavier`

```psc
lireClavier(⟨variable⟩);
```

Le builtin `lireClavier` lit une valeur depuis l'entrée standard et l'affecte à la variable donnée. Tous les types ne sont pas pris en charge, selon le langage cible.

#### Fichiers

##### `assigner`

```psc
assigner(⟨nomLog⟩, ⟨nomExt⟩);
```

La procédure builtin `assigner` assigne un nom de fichier physique (*ext*érieur) au nom de fichier *log*ique fourni.

##### `ouvrirAjout`

```psc
ouvrirAjout(⟨nomLog⟩);
```

La procédure builtin `ouvrirAjout` ouvre le fichier fourni en mode ajout.

##### `ouvrirÉcriture`

```psc
ouvrirÉcriture(⟨nomLog⟩);
```

La procédure builtin `ouvrirÉcriture` ouvre le fichier fourni en mode écriture.

##### `ouvrirLecture`

```psc
ouvrirLecture(⟨nomLog⟩);
```

La procédure builtin `ouvrirLecture` ouvre le fichier fourni en mode lecture.

##### `lire`

```psc
lire(⟨nomLog⟩, ⟨variable⟩);
```

La procédure builtin `lire` lit une valeur binaire à partir d'un fichier et l'affecte à la variable fournie.

##### `écrire`

```psc
écrire(⟨nomLog⟩, ⟨expression⟩);
```

La procédure builtin `écrire` écrit en binaire la valeur de l'expression fournie dans le fichier.

##### `FdF`

```psc
FdF(⟨nomLog⟩);
```

La fonction intégrée `FdF` teste l'indicateur de fin de fichier sur le fichier fourni et renvoie `vrai` s'il est défini, `faux` sinon.

##### `fermer`

```psc
fermer(⟨nomLog⟩);
```

La procédure builtin `fermer` ferme le fichier fourni.

### Affectations

```psc
⟨variable⟩ := ⟨expression⟩;
```

Les **affectations** changent la valeur d'une variable, qui peut être une variable locale, un élément de tableau, ou un composant de structure.

### Instructions d'expression

Toute expression suivie d'un point-virgule est une instruction valide.

### Variables locales

```psc
⟨nom⟩ : ⟨type⟩;
⟨nom1⟩, ⟨nom2⟩ : ⟨type⟩;
```

Déclare une ou plusieurs **variables locales**.

Les variables locales peuvent également avoir des [initialiseurs](#initialiseurs).

```psc
⟨nom⟩ : ⟨type⟩ := ⟨expression⟩;
⟨nom1⟩, ⟨nom2⟩ : ⟨type⟩ := ⟨expression⟩;
```

Lorsque plusieurs variables sont déclarées, elles sont toutes initialisées à la même valeur.

### Bloc anonyme

Un bloc anonyme définit une nouvelle portée. Syntaxe&nbsp;:

```psc
début
    // instructions…
fin
```

### Flux de contrôle

Les instructions de **flux de contrôle** sont utilisées pour contrôler le flux d'exécution dans un programme. Elles permettent de prendre des décisions, de répéter des instructions et de passer à différentes parties du code.

### Boucles

Les **boucles** vous permettent de répéter un bloc de code plusieurs fois.

#### Boucle tant que

```psc
tant que ⟨condition⟩ faire
    // instructions…
finfaire
```

La boucle `tant que` exécute des instructions tant que ⟨condition⟩ est vraie.

⟨condition⟩ peut être entourée de parenthèses.

⟨condition⟩ doit être une expression booléenne ou implicitement convertible en booléen.

#### Boucle faire tant que

```psc
faire
    // instructions…
tant que ⟨condition⟩
```

La boucle `faire` exécute les instructions à l'intérieur de la boucle au moins une fois, puis répète la boucle tant que ⟨condition⟩ est vraie.

⟨condition⟩ peut être entourée de parenthèses.

⟨condition⟩ doit être une expression booléenne ou implicitement convertible en booléen.

#### Boucle répéter jusqu'à

```psc
répéter
    // instructions…
jusqu'à ⟨condition⟩
```

La boucle `répéter` exécute les instructions à l'intérieur de la boucle au moins une fois, puis répète la boucle tant que ⟨condition⟩ est fausse.

⟨condition⟩ peut être entourée de parenthèses.

⟨condition⟩ doit être une expression booléenne ou implicitement convertible en booléen.

#### Boucle pour

```psc
pour (⟨initialisation⟩; ⟨condition⟩; ⟨incrémentation⟩ ) faire
    // instructions…
fin_pour
```

La boucle `pour` exécute les instructions à l'intérieur de la boucle.

- ⟨initialisation⟩ est une instruction exécutée une fois au début de la boucle;
- ⟨condition⟩ est une expression booléenne. La boucle continue tant qu'elle est vraie;
- ⟨incrémentation⟩ est une instruction exécutée à la fin de chaque itération.

Une boucle `pour` est un raccourci pour

```psc
début
    ⟨initialisation⟩;
    tant_que (⟨condition⟩) faire
        // instructions…
        ⟨incrémentation⟩;
    fin_tant_que
fin
```

### Alternatives

Les **alternatives** vous permettent d'exécuter différents blocs de code en fonction d'une condition.

#### Si

```psc
si ⟨condition⟩ alors
    // instructions…
sinonsi ⟨condition⟩ alors
    // instructions…
sinon
    // instructions…
finsi
```

L'instruction `si` exécute les instructions à l'intérieur du bloc `alors` si ⟨condition⟩ est `vrai`.

⟨condition⟩ peut être entouré de parenthèses.

⟨condition⟩ doit être une expression booléenne ou implicitement convertible en booléen.

Les blocs `sinonsi` sont facultatifs. Elles sont exécutées si le bloc `si` précédent est `faux` et que la ⟨condition⟩ du bloc `sinonsi` actuel est `vrai`.

Le bloc `sinon` est optionnel. Il est exécuté si tous les blocs `si` et `sinonsi` précédents sont `faux`.

#### Selon

```psc
selon ⟨expression⟩ c'est
    quand ⟨valeur⟩ =>
        // instructions…
    quand ⟨valeur⟩ =>
        // instructions…
    quand autre =>
        // instructions…
finselon
```

L'instruction `selon` exécute le bloc `quand` dont la ⟨valeur⟩ est égale à la valeur de ⟨expression⟩, ou le bloc `quand autre` si aucun des blocs `quand` ne correspond.

Le type de ⟨expression⟩ doit prendre en charge l'opérateur `==`.

La ⟨valeur⟩ de chaque cas doit être connus au moment de la compilation et du même type que ⟨expression⟩.

Les cas ne définissent pas leur propre portée, donc attention aux collisions de noms de variables.

## Expressions

Une expression est une combinaison de valeurs, de variables, d'opérateurs et de fonctions qui est évaluée pour produire un résultat. Les expressions sont des éléments fondamentaux en programmation et sont utilisées pour effectuer des calculs, prendre des décisions et manipuler des données.

### Valeurs

#### Chaînes

Les littéraux de chaîne sont entourés de guillemets doubles (`"`). Ils ne peuvent s'étendre que sur une seule ligne.

Ils prennent en charge les [séquences d'échappement](#séquences-déchappement).

#### Caractères

Les littéraux de caractères se composent d'un seul caractère entouré de guillemets simples (`'`).

Ils prennent également en charge les [séquences d'échappement](#séquences-déchappement).

#### Séquences d'échappement

| Séquence d'échappement | Signification                                                                                         |
| ---------------------- | ----------------------------------------------------------------------------------------------------- |
| `\a`                   | Alerte (bip, cloche)                                                                                  |
| `\b`                   | Retour arrière                                                                                        |
| `\e`                   | Caractère d'échappement                                                                               |
| `\f`                   | Saut de page                                                                                          |
| `\n`                   | Saut de ligne                                                                                         |
| `\r`                   | Retour chariot                                                                                        |
| `\t`                   | Tabulation horizontale                                                                                |
| `\v`                   | Tabulation verticale                                                                                  |
| `\\`                   | Barre oblique inverse                                                                                 |
| `\'`                   | Apostrophe ou guillemet simple                                                                        |
| `\"`                   | Guillemets doubles                                                                                    |
| `\nnn`                 | L'octet dont la valeur numérique est donnée par <var>nnn</var> interprété comme un nombre octal       |
| `\xhh…`                | L'octet dont la valeur numérique est donnée par <var>hh</var>… interprété comme un nombre hexadécimal |
| `\uhhhh`               | Point de code Unicode inférieur à 10000 hexadécimaux                                                  |
| `\Uhhhhhhhh`           | Point de code Unicode où <var>h</var> est un chiffre hexadécimal                                      |

TL;DR : identique au C, mais sans `\?` (car ce langage n'a pas de trigrammes).

#### Entiers

Les entiers sont des nombres sans point décimal. Les littéraux d'entier sont exprimés sous forme de séquence de chiffres décimaux.

#### Réels

Les littéraux de réel sont exprimés sous forme de séquence de chiffres décimaux avec un point décimal facultatif. Les chiffres avant le point décimal sont facultatifs.

#### Booléens

Les booléens sont soit `vrai` (true) soit `faux` (false).

### Opérations

Le tableau suivant répertorie la priorité et l'associativité de chaque opérateur. Les opérateurs sont répertoriés de haut en bas, par ordre de priorité décroissant.

| Priorité | Opérateur                    | Description                                                                                                                  | Associativité      |
| :------: | ---------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ------------------ |
|    1     | `()`<br>`[]`<br>`.`          | Appel de fonction/procédure<br>Indice de tableau<br>Accès au composant de structures                                         | De gauche à droite |
|    2     | `+` `-`<br>`NON`<br>`(type)` | Plus et moins unaires<br>Négation logique ou bit-à-bit<br>Cast                                                               | De droite à gauche |
|    3     | `*` `/` `%`                  | Multiplication, division et reste                                                                                            | De gauche à droite |
|    4     | `+` `-`                      | Addition et soustraction                                                                                                     | De gauche à droite |
|    5     | `<` `<=`<br>`>` `>=`         | Pour les opérateurs relationnels &lt; et &le; respectivement<br>Pour les opérateurs relationnels &gt; et &ge; respectivement | De gauche à droite |
|    6     | `==` `!=`                    | Pour les opérateurs relationnels &equals; et &ne; respectivement                                                             | De gauche à droite |
|    7     | `XOR`                        | Disjonction exclusive (OU exclusif) logique ou bit-à-bit                                                                     | De gauche à droite |
|    8     | `ET`                         | Conjonction (ET) logique ou bit-à-bit                                                                                        | De gauche à droite |
|    9     | `OU`                         | Disjonction (OU) logique ou bit-à-bit logique                                                                                | De gauche à droite |

Lors de l'analyse d'une expression, un opérateur répertorié sur une ligne sera lié plus étroitement (comme par des parenthèses) à ses arguments que tout opérateur répertorié sur une ligne plus bas. Par exemple, l'expression `a + b * c` est analysée comme `a + (b * c)`, et non comme `(a + b) * c`.

Les opérateurs qui se trouvent dans la même cellule (il peut y avoir plusieurs lignes d'opérateurs répertoriées dans une cellule) sont évalués avec la même priorité, dans la direction donnée.

### Appels

```psc
nomFonction(⟨arg1⟩, ⟨arg2⟩, …)
```

Les appels sont utilisés pour invoquer des fonctions et des procédures. Ce sont des expressions qui donnent une valeur. Lors de l'appel d'une procédure, la valeur produite est de type `void` et ne peut pas être utilisée.

⟨arg1⟩, ⟨arg2⟩, &hellip; sont des [paramètres effectifs](#paramètres-effectifs).

### Conversions

Voici un graphique des conversions autorisées entre les types.

```mermaid
flowchart LR
booléen -.faux &rarr; 0<br>vrai &rarr; 1.-> entier
entier -.0 &rarr; faux<br>&ne;0 &rarr; vrai.-> booléen
caractère -.définie par l'implémentation.-> entier
entier -.définie par l'implémentation.-> caractère
chaîneN["chaîne(<var>N</var>)"] --> chaîne
chaîneN ==Chaîne plus grande (<var>n</var> > 0)==> chaîneN2["chaîne(<var>N</var> + <var>n</var>) "]
entier --> réel
réel -.arrondir vers zéro .->entier
nomFichierLog
tableaux["<em>n'importe quel tableau</em>"]
structures["<em>n'importe quelle structure</em>"]
```

| Forme du lien | Type de conversion                     |
| ------------- | -------------------------------------- |
| Solide        | implicite                              |
| Pointillé     | explicite (avec syntaxe de conversion) |
| Épais         | affectation uniquement                 |

---

Lorsqu'une conversion est **définie par l'implémentation**, le résultat dépend des règles de le langage cible.

Lorsque le résultat d'une conversion n'est pas spécifié, l'identité est supposée.

## Paramètres

### Paramètres formels

Les **paramètres formels** définissent les données qu'une fonction/procédure attend de l'appelant.

Syntaxe :

```psc
⟨mode-formel⟩ ⟨nom⟩ : ⟨type⟩
```

### Paramètres effectifs

Les **paramètres effectifs** sont les valeurs effectives passées à une fonction/procédure, conformément à ses paramètres formels.

Syntaxe :

```psc
⟨mode-formel⟩ ⟨nom⟩
```

### Modes de paramètres

| nom           | mode formel  | mode effectif | description                                                                                 |
| ------------- | ------------ | ------------- | ------------------------------------------------------------------------------------------- |
| entrée        | `entF`       | `entE`        | La valeur est copiée depuis l'appelant.                                                     |
| sortie        | `sortF`      | `sortE`       | La fonction/procédure initialise la valeur. La valeur est indéfinie avant d'être assignée. |
| entrée/sortie | `entF/sortF` | `entE/sortE`  | La fonction/procédure peut muter la valeur du côté de l'appelant.                           |
