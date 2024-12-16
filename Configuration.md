# Configuration

| Name          | Type    | Default value | description                                                                                         |
| ------------- | ------- | ------------- | --------------------------------------------------------------------------------------------------- |
| `ecrire-nl`   | booléen | vrai          | Whether to append a newline to format strings passed to `écrire` and `écrireÉcran`.                 |
| `<MSG_CODE>`  | booléen | vrai          | Whether to enable or disable a specific message code. Errors cannot be disabled.                    |
| `doc-head`    | booléen | vrai          | Whether to generate a Doxygen file header.                                                          |
| `doc-body`    | booléen | faux          | Whether to generate Dodxgen documentation skeletons for functions, procedures, types and constants. |
| `file-brief`  | chaîne  | `{program}`   | Doxygen file brief.<br>`{program}`: program name                                                    |
| `file-author` | chaîne  | `{user}`      | Doxygen file author.<br>`{user}`: current username                                                  |
| `file-date`   | chaîne  | `{today}`     | Doxygen file date.<br>`{today}`: system date<br>`{modif}`: date of file's last modification         |

## CLI representation

### Boolean options

`vrai` and `faux` are represented by `yes` and `no` respectively.

## JSON representation

### Boolean options

`vrai` and `faux` are represented by `true` and `false` respectively.

## Preprocessor representation

todo

## C-specific

todo

Add blocks to switch cases: always, when multiple statements, only when variable
