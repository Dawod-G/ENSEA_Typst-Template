// Layout (compared with reference images):
// - a wide company logo, even with a size, is not cropped and stays in the cover page and in the header
// - the box of a short abstract fills the line
// - a glossary term in a heading or a caption does not count as used in the lists
#import "/template-internship.typ": *

#show: internship.with(
  company-logo: image("wide-logo.svg", height: 30mm),
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  title: [Test de la mise en page],
  details: [Détails du stage],
  acknowledgements: [Remerciements],
  abstract: abstract-block(lang: "fr")[Résumé court.],
  references: bibliography("/template/references.bib"),
  appendices: none,
  enable-list-figures: false,
  enable-list-tables: true,
  glossary: yaml("/template/glossary.yaml"),
)

= Glossaire : @ENSEA
Le @MCU est développé ici.
#figure(
  table[x],
  caption: [Le @a:MCU, @ENSEA:short et une citation @horowitz2015art],
)
