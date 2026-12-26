# Journal des modifications

Toutes les modifications notables de ce dépôt sont consignées dans ce fichier.

Le format s'appuie sur [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/).
Chaque paquet publié sur [Typst Universe](https://typst.app/universe/) suit son propre
[versionnage sémantique](https://semver.org/lang/fr/), daté du jour de sa publication.

- [volt-internship-ensea](#volt-internship-ensea) : rapports de stage
- [volt-lab-ensea](#volt-lab-ensea) : comptes rendus de TP
- [Dépôt](#depot) : ce qui ne fait partie d'aucun paquet (README, CI)

## volt-internship-ensea

### [0.3.0][internship-0.3.0] - Non publié

#### Ajouté

- Paramètre `lang` : rapport en français (`"fr"`, par défaut) ou en anglais (`"en"`). Tous les textes fixes du template sont traduits (page de garde, « Chapitre », « Annexe », sommaire, listes, glossaire, remerciements, « et », texte alternatif du logo ENSEA).
- Fonction `ensea-logo()`, qui affiche le logo ENSEA fourni par le paquet.
- Conformité **PDF/UA-1** (accessibilité) et PDF/A-2a : sommaire correctement balisé, titre de couverture balisé comme titre du document, texte alternatif par défaut pour `ensea-logo()`, textes alternatifs dans l'exemple, section « Accessibility » dans le README.

#### Modifié

- **Noms** : `internship-details` devient `details`, et `abstract-config(language: …)` devient `abstract-block(lang: …)`, qui n'accepte plus que `"fr"` et `"en"`.
- **Glossaire** : il se donne avec `glossary: yaml("glossary.yaml")`. Le rapport n'importe plus glossy et suit toujours la version du template.
- **Sections** : le résumé, les remerciements, les annexes, la bibliographie et le glossaire s'affichent dès qu'ils sont donnés. Sans `acknowledgements`, la page « Remerciements » vide disparaît, comme la liste des annexes d'un rapport sans annexe.
- Les figures, tableaux et équations des remerciements et du résumé ne sont plus numérotés ni listés, comme d'usage pour les pages liminaires. Un renvoi (`@…`) vers l'un de ces éléments ne compile donc plus : écrire par exemple « la figure ci-dessous ».
- Le pied de page n'affiche le chapitre en cours qu'à partir du corps du rapport.
- Exemple : un court rapport de stage fictif (tableau, équation nommée, code légendé, courbe, citation, glossaire, annexe, renvois) remplace le texte de remplissage. Le titre et la page de garde précisent que tout est inventé.
- Exemple : la bibliographie n'affiche plus que les sources citées (`full: true` retiré).
- Exemple : les deux résumés sont séparés par `#v(1.8em)` au lieu de `#v(1.5em + 1.5em)`, pour garder le même espacement sans le titre invisible.
- Version minimale de Typst : 0.14.0 (PDF balisés, `math.equation(alt:)`).
- Dépendances : hydra 0.6.3 (corrige un plantage possible sous Typst 0.15) et glossy 0.9.2.
- Le résumé anglais est déclaré en anglais britannique (`en-GB`) et non plus `en-FR`.
- Légendes en anglais : « Figure 1.1: … » au lieu de « Figure 1.1 – … », comme d'usage en anglais. Le français garde le tiret, précédé d'une espace insécable.
- En français, les extraits de code légendés s'appellent « Listing 1.1 » au lieu de « Liste 1.1 », comme en anglais. Relire l'article devant les renvois : « le Listing 1 ».
- Glossaire : plus d'espace avant le deux-points en anglais (« ENSEA (…): … ») ; en français, l'espace avant le deux-points devient insécable.
- Liens d'un bleu plus clair, pour mieux les distinguer du texte noir (contraste de 3,8:1 au lieu de 2,2:1).
- Liste des équations : seules les équations créées avec `named-equation()` y figurent. Les autres y apparaissaient sans nom.
- README : l'exemple montre toutes les possibilités du template ; numérotation des sous-figures avec `subpar`, effet de `enable-list-appendices` sur le sommaire.

#### Supprimé

- Copie du logo dans `template/media/logo-ENSEA.png`, remplacée par `ensea-logo()`.
- Titre invisible que `abstract-config()` insérait pour masquer le chapitre du pied de page.
- Paramètres `enable-abstract`, `enable-bibliography`, `enable-appendices` et `enable-glossary`.
- Noms internes : `import *` n'apporte plus que `internship`, `abstract-block`, `named-equation` et `ensea-logo`. Les réglages internes (`ROSE-ENSEA`, `HEADING-LVL-…`) et les fonctions de glossy et d'hydra ne sont plus accessibles.

#### Corrigé

- La numérotation des extraits de code légendés repart à 1 à chaque chapitre et à chaque annexe (« Listing 2.1 » au lieu de « Listing 2.2 »).
- `company-logo` donné comme un simple chemin (`"media/logo.png"`) affichait ce texte sur la couverture et dans les en-têtes. Le template s'arrête maintenant avec un message qui montre la bonne écriture : `image("media/logo.png", alt: "…")`. Le README est corrigé.
- Une figure contenant des sous-figures affichait le numéro de la dernière sous-figure (« Figure 1.3 » au lieu de « Figure 1.1 »), différent de celui des renvois.
- Un tableau ou un extrait de code légendé plus haut qu'une page perdait ses dernières lignes. Il continue maintenant sur la page suivante ; les plus courts restent d'un seul tenant, même avec `#show figure: set block(breakable: true)`. Un tableau ou un code flottant (`placement:`) trop haut est remis dans le texte pour pouvoir être coupé.
- `authors` accepte un nom seul (`"Jean DUPONT"`) : oublier la virgule de `("Jean DUPONT",)` arrêtait la compilation avec un message obscur.
- La description du lien vers une annexe, lue par les lecteurs d'écran, disait « Chapitre Annexe A. » ; elle dit maintenant « Annexe A. ».
- Exemple : « Xe année » et « 1er mars » suivent l'usage typographique, et un terme ajouté à la fin de `glossary.yaml` n'est plus rattaché à « ENSEA ».
- Les messages d'erreur de `student-info` et de `details` demandent un contenu entre crochets `[…]`, et non plus une chaîne.
- `#set figure.caption(separator: …)` était ignoré.
- La note de bas de page d'un tableau légendé pouvait se retrouver sur la page précédant le tableau.
- Après un chapitre non numéroté (`#heading(numbering: none)[Conclusion]`), deux figures pouvaient porter le même numéro. La numérotation continue maintenant celle du chapitre précédent ; dans une introduction non numérotée, « Figure 0.1 » devient « Figure 1 ».
- Un titre dans les remerciements ou le résumé n'est plus numéroté ni listé au sommaire, et ne décale plus les chapitres.
- `#ref(<annexe>, form: "page")` affiche la page de l'annexe au lieu de « Annexe A ».
- Un logo d'entreprise très large ne sort plus de la page de garde ni ne comprime l'en-tête. Le template règle sa taille lui-même, sans le rogner, même si `image()` en précise une.
- Le cadre d'un résumé court occupe toute la largeur de la ligne.
- Un terme du glossaire dans une légende ou un titre n'est plus considéré comme déjà utilisé dans le texte parce qu'il apparaît dans une liste ou au sommaire.

#### Migration depuis la 0.2.1

1. Remplacer `volt-internship-ensea:0.2.1` par `volt-internship-ensea:0.3.0` dans `main-internship.typ` **et** dans `abstract.typ` (un oubli dans `abstract.typ` ne provoque pas d'erreur). La ligne `#import` d'`abstract.typ` nomme aussi `abstract-config`, à remplacer par `abstract-block`.
2. Dans `main-internship.typ`, supprimer les lignes `#import "@preview/glossy:0.8.0": *` et `#show: init-glossary.with(…)`. Si le rapport utilise des termes du glossaire (`@ENSEA`), ajouter `glossary: yaml("glossary.yaml"),` dans `internship.with(…)`, sinon la compilation échoue (`label <ENSEA> does not exist in the document`). La page « Glossaire » s'affiche alors toujours.
3. Adapter les noms :

| 0.2.1 | 0.3.0 |
|---|---|
| `internship-details: […]` | `details: […]` |
| `#abstract-config(language: "FRENCH")[…]` | `#abstract-block(lang: "fr")[…]` |
| `#abstract-config(language: "ENGLISH")[…]` | `#abstract-block(lang: "en")[…]` |
| `enable-glossary: …` | supprimer la ligne, voir l'étape 2 |
| `enable-abstract: false` | supprimer aussi la ligne `abstract:` |
| `enable-bibliography: false` | supprimer aussi la ligne `references:` |
| `enable-appendices: false` | supprimer aussi la ligne `appendices:` |
| `enable-abstract`, `enable-bibliography` ou `enable-appendices` à `true` | supprimer la ligne |

### [0.2.1][internship-0.2.1] - 2026-12-09

#### Modifié

- Dépendance hydra 0.6.3, qui corrige un plantage possible sous Typst 0.15.

#### Corrigé

- Les renvois vers une annexe affichaient « showAppendices Annexe A. » ; ils affichent maintenant « Annexe A » et « Annexe A.1 ».

### [0.2.0][internship-0.2.0] - 2025-10-06

#### Ajouté

- Fonction `named-equation()`.
- Liste des équations et variable `enable-list-equations`.
- Numérotation des équations par chapitre (1.1, 1.2, 2.1…).

#### Modifié

- Numéros d'équation et préfixes de figure en gras, y compris dans les listes des figures et des tableaux.
- Le résumé est placé juste après les remerciements.

#### Corrigé

- Lien du sommaire qui ne fonctionnait pas.
- Annexes de niveau supérieur à 1 dans le sommaire.
- Groupes du glossaire.
- Espacement des titres.

### [0.1.2][internship-0.1.2] - 2025-08-21

#### Corrigé

- Problème d'import.

### [0.1.1][internship-0.1.1] - 2025-08-21

#### Corrigé

- Problème d'import (bibliographie).

### [0.1.0][internship-0.1.0] - 2025-08-19

- Première version.

## volt-lab-ensea

### [0.3.0][lab-0.3.0] - Non publié

#### Modifié

- **Noms** : la fonction `report()` devient `lab()`, et `lab-description` devient `details`, comme dans volt-internship-ensea.
- Exemple : un court compte rendu de TP (équation, tableau de mesures, courbe, code légendé, renvois) remplace le texte de remplissage. La page de garde montre où indiquer le groupe, la date et l'encadrant. Le titre et la page de garde précisent que tout est inventé.
- En français, un renvoi vers un titre affiche « Partie I » au lieu de « Chapitre I ». Relire l'article devant ces renvois : « la Partie I ».
- En français, les extraits de code légendés s'appellent « Listing 1 » au lieu de « Liste 1 », comme en anglais. Relire l'article devant les renvois : « le Listing 1 ».
- Légendes en anglais : « Figure 1: … » au lieu de « Figure 1 – … », comme d'usage en anglais. Le français garde le tiret, précédé d'une espace insécable.
- Liens d'un bleu plus clair, pour mieux les distinguer du texte noir (contraste de 3,8:1 au lieu de 2,2:1).
- README : l'exemple montre toutes les possibilités du template ; ajout d'une bibliographie expliqué.

#### Supprimé

- Noms internes : `import *` n'apporte plus que `lab` et `ensea-logo`.

#### Corrigé

- Une figure contenant des sous-figures affichait le numéro de la dernière sous-figure (« Figure 3 » au lieu de « Figure 1 »), différent de celui des renvois.
- Un tableau ou un extrait de code légendé plus haut qu'une page perdait ses dernières lignes. Il continue maintenant sur la page suivante ; les plus courts restent d'un seul tenant, même avec `#show figure: set block(breakable: true)`. Un tableau ou un code flottant (`placement:`) trop haut est remis dans le texte pour pouvoir être coupé.
- `authors` accepte un nom seul (`"Jean DUPONT"`) : oublier la virgule de `("Jean DUPONT",)` arrêtait la compilation avec un message obscur.
- Les messages d'erreur de `student-info` et de `details` demandent un contenu entre crochets `[…]`, et non plus une chaîne.
- `#set figure.caption(separator: …)` était ignoré.
- La note de bas de page d'un tableau légendé pouvait se retrouver sur la page précédant le tableau.
- Le texte alternatif du logo ENSEA, sur la page de garde et dans les en-têtes, est en anglais dans un compte rendu en anglais.

#### Migration depuis la 0.2.0

| 0.2.0 | 0.3.0 |
|---|---|
| `volt-lab-ensea:0.2.0` | `volt-lab-ensea:0.3.0` |
| `#show: report.with(` | `#show: lab.with(` |
| `lab-description: […]` | `details: […]` |

### [0.2.0][lab-0.2.0] - 2026-12-04

#### Ajouté

- Paramètre `lang` : compte rendu en français (`"fr"`, par défaut) ou en anglais (`"en"`).
- Fonction `ensea-logo()`, qui affiche le logo ENSEA fourni par le paquet.
- Conformité **PDF/UA-1** (accessibilité) et PDF/A-2a : titre de couverture balisé comme titre du document, texte alternatif par défaut pour `ensea-logo()`, section « Accessibility » dans le README.

#### Modifié

- Version minimale de Typst déclarée dans `typst.toml` : 0.14.0 (PDF balisés).

#### Supprimé

- Copie du logo dans `template/media/logo-ENSEA.png`, remplacée par `ensea-logo()`.

### [0.1.1][lab-0.1.1] - 2025-10-06

#### Modifié

- Césure et justification désactivées dans le sommaire.
- Numéros d'équation et préfixes de figure en gras.

#### Corrigé

- Espacement des titres.

### [0.1.0][lab-0.1.0] - 2025-08-19

- Première version.

## <a id="depot"></a>Dépôt

### Non publié

#### Ajouté

- Ce journal des modifications et la procédure de publication dans le README.
- Vignettes générées depuis l'exemple : script `scripts/thumbnails.sh`, lancé à chaque push sur `main` pour les versions sans tag.
- Workflow unique `maintain-main` pour tout ce qui est commité automatiquement sur `main` (formatage typstyle, liens du README, vignettes), en un seul commit. Il remplace `update-README-links`, `thumbnails` et le job de formatage de `typstyle`, qui ne fait plus que vérifier les PR.
- Vérification PDF/A-2a + PDF/UA-1 (accessibilité) des exemples et des tests anglais dans la CI. Les images `abstract-block.png` et `named-equation.png` sont le rendu du code des exemples du README, que le script lit directement dans le README (complété des paramètres obligatoires du template, puis recadré).
- Tests `lang-en`, `front-matter`, `numbering`, `layout`, `errors` et `no-sections` (internship), tests `lang-en` et `errors` (lab) et tests de non-régression `appendix-refs`, `listing-numbering` (internship) et `captions` (internship et lab).

#### Modifié

- La CI compile aussi les tests avec la version minimale de Typst.
- README : liens vers les dernières versions, choix de la langue.
- Les tests vérifient le code du dépôt au lieu de la version publiée.
- typstyle ne formate et ne vérifie plus les versions publiées (celles qui ont un tag).
- `scripts/thumbnails.sh` refuse une version publiée (qui a un tag) ou un dossier inexistant.
- Les tests `lang-en`, `appendix-refs`, `captions`, `layout` et `numbering` sont comparés à des images de référence.
- `typstyle-action` est fixée à la version 1.0.2 (typstyle 0.15.4) au lieu de suivre `main` ; Dependabot propose les mises à jour.

[internship-0.3.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.2.1...HEAD
[internship-0.2.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.2.0...volt-internship-ensea/v0.2.1
[internship-0.2.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.2...volt-internship-ensea/v0.2.0
[internship-0.1.2]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.1...volt-internship-ensea/v0.1.2
[internship-0.1.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.0...volt-internship-ensea/v0.1.1
[internship-0.1.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/releases/tag/volt-internship-ensea/v0.1.0
[lab-0.3.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.2.0...HEAD
[lab-0.2.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.1.1...volt-lab-ensea/v0.2.0
[lab-0.1.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.1.0...volt-lab-ensea/v0.1.1
[lab-0.1.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/releases/tag/volt-lab-ensea/v0.1.0
