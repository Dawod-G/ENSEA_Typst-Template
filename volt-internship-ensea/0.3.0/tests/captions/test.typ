// Regression test (compared with reference images):
// - the caption of a figure with subfigures shows the same number as its references
// - the caption rules of the report and of subpar override the template
// - a table or a listing higher than a page continues on the next one, a shorter one is not split
// - the separator of the captions can be changed in the report
// - a footnote stays on the page of its table
// - a floating table or listing higher than a page is not cut off
// - an element placed in a long table keeps its position
// - a single author can be given without a trailing comma
#import "/template-internship.typ": *
#import "@preview/subpar:0.2.2"

#show: internship.with(
  company-logo: image("/template/media/logo.png"),
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  title: [Test des légendes],
  internship-details: [Détails du stage],
  acknowledgements: [Remerciements],
  abstract: none,
  references: none,
  appendices: none,
)

= Sous-figures
#figure(
  grid(
    columns: 2,
    gutter: 1em,
    [#figure(rect(), caption: [Gain]) <gain>],
    [#figure(rect(), caption: [Phase]) <phase>],
  ),
  caption: [Diagramme de Bode],
) <bode>
Renvois : @bode, @gain et @phase.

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
    table.header[f][G#place(dx: 3cm)[placé]],
    ..range(120).map(i => [#i]),
  ),
  caption: [Tableau long],
)

= Règles du rapport
#subpar.grid(
  figure(rect(), caption: [Gain]), <sub-a>,
  figure(rect(), caption: [Phase]), <sub-b>,
  columns: 2,
  caption: [Sous-figures avec subpar],
  label: <sub>,
)
Renvois : @sub, @sub-a et @sub-b.
#[
  #show figure.caption: emph
  #figure(rect(), caption: [Légende en italique])
]

= Code
#figure(
  raw(range(1, 91).map(i => "ligne " + str(i)).join("\n"), block: true),
  caption: [Listing plus haut qu'une page],
)

= Légende en haut
// The caption must follow the table on the next page
#v(23cm)
Texte
#[
  #show figure.where(kind: table): set figure.caption(position: top)
  #figure(
    table(
      columns: 1,
      ..range(80).map(i => [#i])
    ),
    caption: [Légende au-dessus],
  )
]

= Séparateur
#[
  #set figure.caption(separator: [ : ])
  #figure(
    grid(
      columns: 2,
      gutter: 1em,
      figure(rect(), caption: [Gain]), figure(rect(), caption: [Phase]),
    ),
    caption: [Séparateur du rapport],
  )
  #figure(
    rect(),
    caption: figure.caption(separator: [ | ])[Séparateur de la figure],
  )
]

= Note de bas de page
#pagebreak()
#v(23.2cm)
#figure(
  table(
    columns: 1,
    [a#footnote[Note du tableau]],
    [b],
    [c],
  ),
  caption: [Tableau avec une note],
)

= Tableau flottant
#figure(
  placement: auto,
  table(
    columns: 1,
    ..range(80).map(i => [#i])
  ),
  caption: [Tableau flottant long],
)
#figure(
  placement: bottom,
  table[x],
  caption: [Tableau flottant court],
)

= Listing flottant
#figure(
  placement: auto,
  raw(range(1, 91).map(i => "ligne " + str(i)).join("\n"), block: true),
  caption: [Listing flottant long],
)
