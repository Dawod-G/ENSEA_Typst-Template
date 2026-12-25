// Regression test (compared with reference images):
// - the caption of a figure with subfigures shows the same number as its references
// - the caption rules of the report and of subpar override the template
// - a table or a listing higher than a page continues on the next one, a shorter one is not split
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
    table.header[f][G],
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
