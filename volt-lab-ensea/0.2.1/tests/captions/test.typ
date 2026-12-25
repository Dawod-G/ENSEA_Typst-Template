// Regression test (compared with reference images):
// - the caption of a figure with subfigures shows the same number as its references
// - a table higher than a page continues on the next one, a shorter one is not split
// - a reference to a heading says "Partie"
// - a single author can be given without a trailing comma
#import "/template-lab.typ": *

#show: report.with(
  title: [Test des légendes],
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  lab-description: [Objectifs du TP],
)

= Sous-figures <sous-figures>
#figure(
  grid(
    columns: 2,
    gutter: 1em,
    [#figure(rect(), caption: [Gain]) <gain>],
    [#figure(rect(), caption: [Phase]) <phase>],
  ),
  caption: [Diagramme de Bode],
) <bode>
Renvois : @bode, @gain, @phase et @sous-figures.

= Tableaux
#v(20cm)
#figure(
  table(
    columns: 2,
    table.header[f][G],
    ..range(20).map(i => [#i]),
  ),
  caption: [Tableau court],
)
#figure(
  table(
    columns: 2,
    table.header[f][G],
    ..range(120).map(i => [#i]),
  ),
  caption: [Tableau long],
)
