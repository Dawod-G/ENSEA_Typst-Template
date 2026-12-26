// FICTIONAL EXAMPLE: the company, the people, the measurements and the results
// of this report are invented. Replace everything with your own content.

#import "@preview/glossy:0.9.2": *
#show: init-glossary.with(yaml("glossary.yaml"), term-links: true)
#import "abstract.typ": *
#import "acknowledgements.typ": *
#import "appendices.typ": *

#import "@preview/volt-internship-ensea:0.3.0": *

#show: internship.with(
  abstract: abstract(),
  acknowledgements: acknowledgements(),
  appendices: annexes(),
  references: bibliography("references.bib"),

  // ============================
  // VARIABLES TO MODIFY
  // ============================

  // Company logo, with a text alternative for accessibility
  company-logo: image("media/logo.png", alt: "Logo de l'entreprise"),

  // Name(s) of the report author(s)
  authors: (
    "Jean DUPONT",
  ),

  // Information about the student(s)
  student-info: [*Élève ingénieur en X#super[e] année* #linebreak()
    Promotion 20XX #linebreak()
    Année 20XX/20XX],

  // Title of the internship report
  title: [Conception d'un capteur de température sans fil basse consommation (exemple fictif)],

  // Company name, location, duration, etc.
  internship-details: [*Rapport fictif donné en exemple : l'entreprise, les personnes, les mesures et les résultats sont inventés.*

    Stage effectué du *JJ/MM/20XX au JJ/MM/20XX*, au sein de la société *TechSolutions*, située à Paris.

    Sous la responsabilité de : #linebreak()
    - M. *Pierre LEFEVRE*, tuteur en entreprise #linebreak()
    - Mme *Marie DUBOIS*, tutrice académique #linebreak()
  ],

  // Optional variable, check the README for a full list
  // https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-internship-ensea/0.3.0/README.md

  // Language of the report: "fr" or "en"
  lang: "fr",
  // Enable the list of figures
  enable-list-figures: true,
  // Enable the list of equations
  enable-list-equations: true,
  // Enable the glossary
  enable-glossary: true,
)

// ============================
// DELETE THE LINES BELOW THIS COMMENT
// Also edit: abstract.typ, acknowledgements.typ, appendices.typ,
// glossary.yaml, references.bib and media/
// ============================

= Introduction

Un bâtiment équipé de centaines de capteurs sans fil demande autant de piles à remplacer. Ce rapport présente la conception d'un capteur de température qui limite cet entretien : la mission, la réalisation, puis les résultats obtenus.

= Entreprise et mission

TechSolutions conçoit des capteurs pour la gestion des bâtiments. J'ai rejoint son équipe électronique, composée de cinq personnes, avec le cahier des charges suivant :
- transmettre la température toutes les 5~minutes ;
- fonctionner au moins 3~ans sur une pile bouton de 220~mAh.

= Réalisation

== Bilan de consommation

// A label, such as <charges>, lets you refer to the table with @charges
Le capteur dort presque tout le temps, et ne se réveille que pour mesurer et émettre. Le @charges donne la charge consommée à chaque phase d'un cycle.

#figure(
  table(
    columns: 4,
    // Header row
    table.header([Phase], [Courant], [Durée], [Charge (µC)]),
    [Veille], [2~µA], [300~s], [600],
    [Mesure], [1~mA], [50~ms], [50],
    [Émission], [15~mA], [100~ms], [1500],
  ),
  caption: [Charge consommée pendant un cycle de 5~minutes],
) <charges>

// @horowitz2015art cites an entry of references.bib
Le courant moyen est la charge totale divisée par la durée du cycle @horowitz2015art :

// Equation, label, then name shown in the list of equations;
// "alt" describes the equation for screen readers
#named-equation(
  math.equation(
    block: true,
    alt: "I moyen égale Q sur T, soit 2150 microcoulombs sur 300 secondes, environ 7,2 microampères",
    $ I_"moy" = Q / T = (2150 "µC") / (300 "s") approx "7,2" "µA" $,
  ),
  <courant-moyen>,
  [Courant moyen],
)

== Programme

// @MCU prints a term of glossary.yaml
Le @code montre la boucle principale du @MCU.

#figure(
  ```c
  while (1) {
      float temperature = read_temperature();
      radio_send(temperature);
      sleep_seconds(300);  // deep sleep
  }
  ```,
  caption: [Boucle principale du capteur],
) <code>

= Résultats

D'après l'@courant-moyen, l'autonomie théorique est de 3,5~ans. La @autonomie montre qu'elle dépend surtout de l'intervalle entre deux mesures.

#figure(
  image(
    "media/autonomie.svg",
    width: 65%,
    alt: "Autonomie en fonction de l'intervalle entre deux mesures : 0,9 an pour 1 minute, 3,5 ans pour 5 minutes, 6,8 ans pour 15 minutes",
  ),
  caption: [Autonomie théorique avec une pile de 220~mAh],
) <autonomie>

Le courant mesuré sur trois prototypes (@releves) est de 7,9~µA, soit 10~% de plus que le calcul, et l'autonomie estimée descend à 3,2~ans. Cette valeur néglige l'autodécharge de la pile et l'effet du froid.

= Conclusion

L'objectif de 3~ans est atteint d'après les mesures, mais avec une marge faible : un essai de longue durée devra le confirmer. La principale difficulté a été de mesurer des courants de quelques microampères. Ce stage m'a permis d'appliquer la formation de l'@ENSEA à un produit complet, du bilan de consommation au prototype.
