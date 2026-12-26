// Numbering and references (compared with reference images):
// - unnumbered chapters do not give two figures the same number, nor "Figure 0.1"
// - headings of the front matter are not chapters
// - a page reference to an appendix shows its page
// - figures made with subpar follow the template (code of the README)
// - only the equations with a name are listed
#import "/template-internship.typ": *
#import "@preview/subpar:0.2.2"

#let subfigures(..args) = context subpar.grid(
  numbering: figure.numbering,
  numbering-sub-ref: (n, m) => (figure.numbering)(n) + numbering("a", m),
  supplement: [Figure],
  ..args,
)

#show: internship.with(
  company-logo: image("/template/media/logo.png"),
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  title: [Test de la numérotation],
  internship-details: [Détails du stage],
  acknowledgements: [= Titre dans les remerciements],
  abstract: [= Titre dans le résumé],
  references: none,
  appendices: [
    = Annexe <annexe>
    #subfigures(
      figure(rect(), caption: [Gain]),
      <sub-annexe>,
      caption: [Sous-figures en annexe],
      label: <annexe-fig>,
    )
  ],
  enable-list-equations: true,
)

#heading(numbering: none)[Introduction]
#figure(rect(), caption: [Introduction]) <fig-intro>
$ x = y $

= Premier chapitre <chapitre>
#figure(rect(), caption: [Premier]) <fig-1>
#subfigures(
  figure(rect(), caption: [Gain]),
  <sub-a>,
  figure(rect(), caption: [Phase]),
  <sub-b>,
  columns: 2,
  caption: [Sous-figures],
  label: <sub>,
)
$ a = b $
$ c = d $ <sans-nom>
#named-equation($ U = R I $, <ohm>, [Loi d'Ohm])

#heading(numbering: none)[Conclusion]
#figure(rect(), caption: [Conclusion]) <fig-conclusion>
$ x = y $
Renvois : @fig-intro, @fig-1, @sub, @sub-a, @sub-b, @fig-conclusion, @annexe-fig, @sub-annexe, @annexe, page de l'annexe : #ref(<annexe>, form: "page").

#context assert.eq(counter(heading).at(<chapitre>), (1,))
