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

- Paramètre `lang` : rapport en français (`"fr"`, par défaut) ou en anglais (`"en"`). Tous les textes fixes du template sont traduits (page de garde, « Chapitre », « Annexe », sommaire, listes, glossaire, remerciements, « et »).
- Fonction `ensea-logo()`, qui affiche le logo ENSEA fourni par le paquet.
- Conformité **PDF/UA-1** (accessibilité) et PDF/A-2a : sommaire correctement balisé, titre de couverture balisé comme titre du document, texte alternatif par défaut pour `ensea-logo()`, textes alternatifs dans l'exemple, section « Accessibility » dans le README.

#### Modifié

- `abstract-config()` accepte `fr` et `en` ; `FRENCH` et `ENGLISH` restent acceptés.
- Les figures, tableaux et équations des remerciements et du résumé ne sont plus numérotés ni listés, comme d'usage pour les pages liminaires. Un renvoi (`@…`) vers l'un de ces éléments ne compile donc plus : écrire par exemple « la figure ci-dessous ».
- Le pied de page n'affiche le chapitre en cours qu'à partir du corps du rapport.
- Exemple : un court rapport de stage fictif (tableau, équation nommée, code légendé, courbe, citation, glossaire, annexe, renvois) remplace le texte de remplissage. Le titre et la page de garde précisent que tout est inventé.
- Exemple : la bibliographie n'affiche plus que les sources citées (`full: true` retiré).
- Exemple : les deux résumés sont séparés par `#v(1.8em)` au lieu de `#v(1.5em + 1.5em)`, pour garder le même espacement sans le titre invisible.
- Version minimale de Typst : 0.14.0 (PDF balisés, `math.equation(alt:)`).
- Dépendances : hydra 0.6.3 (corrige un plantage possible sous Typst 0.15) et glossy 0.9.2. Avec glossy 0.9, un terme affiché en forme courte, longue ou complète (`@terme:short`, `:long`, `:both`) compte désormais comme sa première utilisation.
- **Migration depuis la 0.2.1** : dans `main-internship.typ`, remplacer aussi `@preview/glossy:0.8.0` par `@preview/glossy:0.9.2`. Sinon, la compilation échoue quand le glossaire est activé (`dictionary does not contain key "reference"`).
- Le résumé anglais est déclaré en anglais britannique (`en-GB`) et non plus `en-FR`.
- Légendes en anglais : « Figure 1.1: … » au lieu de « Figure 1.1 – … », comme d'usage en anglais. Le français garde le tiret, précédé d'une espace insécable.
- En français, les extraits de code légendés s'appellent « Listing 1.1 » au lieu de « Liste 1.1 », comme en anglais.
- Glossaire : plus d'espace avant le deux-points en anglais (« ENSEA (…): … ») ; en français, l'espace avant le deux-points devient insécable.

#### Supprimé

- Copie du logo dans `template/media/logo-ENSEA.png`, remplacée par `ensea-logo()`.
- Titre invisible que `abstract-config()` insérait pour masquer le chapitre du pied de page.

#### Corrigé

- La numérotation des extraits de code légendés repart à 1 à chaque chapitre et à chaque annexe (« Listing 2.1 » au lieu de « Listing 2.2 »).
- `company-logo` donné comme un simple chemin (`"media/logo.png"`) affichait ce texte sur la couverture et dans les en-têtes. Le template s'arrête maintenant avec un message qui montre la bonne écriture : `image("media/logo.png", alt: "…")`. Le README est corrigé.
- Une figure contenant des sous-figures affichait le numéro de la dernière sous-figure (« Figure 1.3 » au lieu de « Figure 1.1 »), différent de celui des renvois.
- Un tableau ou un extrait de code légendé plus haut qu'une page perdait ses dernières lignes. Il continue maintenant sur la page suivante ; les plus courts restent d'un seul tenant, même avec `#show figure: set block(breakable: true)`. Limite : un tableau ou un code flottant (`placement:`) n'est toujours pas coupé.
- `authors` accepte un nom seul (`"Jean DUPONT"`) : oublier la virgule de `("Jean DUPONT",)` arrêtait la compilation avec un message obscur.
- La description du lien vers une annexe, lue par les lecteurs d'écran, disait « Chapitre Annexe A. » ; elle dit maintenant « Annexe A. ».
- Exemple : « Xe année » et « 1er mars » suivent l'usage typographique, et un terme ajouté à la fin de `glossary.yaml` n'est plus rattaché à « ENSEA ».
- Les messages d'erreur de `student-info` et `internship-details` demandent un contenu entre crochets `[…]`, et non plus une chaîne.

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

### [0.2.1][lab-0.2.1] - Non publié

#### Modifié

- Exemple : un court compte rendu de TP (équation, tableau de mesures, courbe, code légendé, renvois) remplace le texte de remplissage. La page de garde montre où indiquer le groupe, la date et l'encadrant. Le titre et la page de garde précisent que tout est inventé.
- En français, un renvoi vers un titre affiche « Partie I » au lieu de « Chapitre I ».
- En français, les extraits de code légendés s'appellent « Listing 1 » au lieu de « Liste 1 », comme en anglais.
- Légendes en anglais : « Figure 1: … » au lieu de « Figure 1 – … », comme d'usage en anglais. Le français garde le tiret, précédé d'une espace insécable.

#### Corrigé

- Une figure contenant des sous-figures affichait le numéro de la dernière sous-figure (« Figure 3 » au lieu de « Figure 1 »), différent de celui des renvois.
- Un tableau ou un extrait de code légendé plus haut qu'une page perdait ses dernières lignes. Il continue maintenant sur la page suivante ; les plus courts restent d'un seul tenant, même avec `#show figure: set block(breakable: true)`. Limite : un tableau ou un code flottant (`placement:`) n'est toujours pas coupé.
- `authors` accepte un nom seul (`"Jean DUPONT"`) : oublier la virgule de `("Jean DUPONT",)` arrêtait la compilation avec un message obscur.
- Les messages d'erreur de `student-info` et `lab-description` demandent un contenu entre crochets `[…]`, et non plus une chaîne.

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
- Vérification PDF/A-2a + PDF/UA-1 (accessibilité) des exemples et des tests anglais dans la CI. Les images `abstract-config.png` et `named-equation.png` sont le rendu du code des exemples du README, que le script lit directement dans le README (complété des paramètres obligatoires du template, puis recadré).
- Tests `lang-en` et `front-matter` (internship), test `lang-en` (lab) et tests de non-régression `appendix-refs`, `listing-numbering` (internship) et `captions` (internship et lab).

#### Modifié

- README : liens vers les dernières versions, choix de la langue.
- Les tests vérifient le code du dépôt au lieu de la version publiée.
- typstyle ne formate et ne vérifie plus les versions publiées (celles qui ont un tag).
- `typstyle-action` est fixée à la version 1.0.2 (typstyle 0.15.4) au lieu de suivre `main` ; Dependabot propose les mises à jour.

[internship-0.3.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.2.1...HEAD
[internship-0.2.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.2.0...volt-internship-ensea/v0.2.1
[internship-0.2.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.2...volt-internship-ensea/v0.2.0
[internship-0.1.2]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.1...volt-internship-ensea/v0.1.2
[internship-0.1.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-internship-ensea/v0.1.0...volt-internship-ensea/v0.1.1
[internship-0.1.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/releases/tag/volt-internship-ensea/v0.1.0
[lab-0.2.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.2.0...HEAD
[lab-0.2.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.1.1...volt-lab-ensea/v0.2.0
[lab-0.1.1]: https://github.com/Dawod-G/ENSEA_Typst-Template/compare/volt-lab-ensea/v0.1.0...volt-lab-ensea/v0.1.1
[lab-0.1.0]: https://github.com/Dawod-G/ENSEA_Typst-Template/releases/tag/volt-lab-ensea/v0.1.0
