# Configuration

| Nom           | Type    | Valeur par défaut | description                                                                                                                |
| ------------- | ------- | ----------------- | -------------------------------------------------------------------------------------------------------------------------- |
| `ecrire-nl`   | booléen | vrai              | S'il faut ajouter une nouvelle ligne aux chaînes de formatage passées à `écrire` et `écrireÉcran`.                         |
| `<MSG_CODE>`  | booléen | vrai              | S'il faut activer ou désactiver un code de message spécifique. Les erreurs ne peuvent pas être désactivées.                |
| `doc-head`    | booléen | vrai              | S'il faut générer un en-tête de fichier Doxygen.                                                                           |
| `doc-body`    | booléen | faux              | S'il faut générer des squelettes de documentation Dodxgen pour les fonctions, les procédures, les types et les constantes. |
| `file-brief`  | chaîne  | `{program}`       | Briefing de fichier Doxygen.<br>`{program}`: nom du programme                                                              |
| `file-author` | chaîne  | `{user}`          | Auteur du fichier Doxygen.<br>`{user}`: nom d'utilisateur actuel                                                           |
| `file-date`   | chaîne  | `{today}`         | Date du fichier Doxygen.<br>`{today}`: date système<br>`{modif}`: date de la dernière modification du fichier              |

## Représentation CLI

### Options booléennes

`vrai` et `faux` sont représentés respectivement par `yes` et `no`.

## Représentation JSON

### Options booléennes

`vrai` et `faux` sont représentés respectivement par `true` et `false`.

## Représentation du préprocesseur

todo

## Spécifique au C

todo

Ajouter des blocs pour changer de cas : toujours, lorsque plusieurs instructions sont présentes, uniquement lorsque la variable est présente
