// FICTIONAL EXAMPLE: the people and the measurements of this report are invented.
// Replace everything with your own content.

#import "@preview/volt-lab-ensea:0.3.0": *

// ============================
// VARIABLES TO MODIFY
// ============================

#show: lab.with(
  // Title of the lab report
  title: [TP n°~1 : étude d'un filtre RC passe-bas (exemple fictif)],

  // Name(s) of the student(s) contributing to the report
  authors: (
    "Jean DUPONT",
    "Marie DUBOIS",
  ),

  // Information about the student(s) and the lab session
  student-info: [*Élèves ingénieurs en X#super[e] année*, groupe X #linebreak()
    Promotion 20XX, année 20XX/20XX #linebreak()
    Électronique, séance du JJ/MM/AAAA #linebreak()
    Encadrant : M. *Pierre LEFEVRE*

    *Compte rendu fictif donné en exemple : les noms et les mesures sont inventés.*],

  // Language of the report: "fr" or "en"
  lang: "fr",

  // Description of the lab objectives
  details: [
    - Calculer la fréquence de coupure d'un filtre RC.
    - Mesurer son gain en fonction de la fréquence.
    - Comparer les mesures à la théorie.
  ],
)

// To cite sources, see "Bibliography" in the README:
// https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-lab-ensea/0.3.0/README.md#bibliography

// ============================
// DELETE THE LINES BELOW THIS COMMENT
// ============================

= Étude théorique <theorie>

// "alt" describes the equation for screen readers;
// the quotes avoid a space after the decimal comma
Avec _R_ = 10~kΩ et _C_ = 10~nF, la fréquence de coupure du filtre vaut :
#math.equation(
  block: true,
  alt: "f c égale 1 sur 2 pi R C, soit environ 1,59 kilohertz",
  $ f_c = 1 / (2 pi R C) approx "1,59" "kHz" $,
) <coupure>

= Mesures

== Gain du filtre

// A label, such as <mesures>, lets you refer to the table with @mesures
Le @mesures donne le gain mesuré, et la @courbe le gain théorique.

#figure(
  table(
    columns: 3,
    // Header row
    table.header([Fréquence (Hz)], [Tension de sortie (V)], [Gain (dB)]),
    [100], [1,00], [0,0],
    [1000], [0,85], [-1,4],
    [1590], [0,71], [-3,0],
    [5000], [0,30], [-10,5],
    [10000], [0,16], [-15,9],
  ),
  caption: [Mesures pour une tension d'entrée de 1~V],
) <mesures>

#figure(
  image(
    "media/gain.svg",
    width: 65%,
    alt: "Gain en fonction de la fréquence : constant jusqu'à 1 kHz, puis décroissant",
  ),
  caption: [Gain théorique du filtre],
) <courbe>

== Calcul du gain

#figure(
  ```c
  // Gain in dB
  double gain_db(double v_out, double v_in) {
      return 20 * log10(v_out / v_in);
  }
  ```,
  caption: [Calcul du gain en C],
) <code>

= Conclusion

Le gain mesuré vaut -3~dB à la fréquence calculée dans la @theorie, ce qui confirme l'@coupure.
