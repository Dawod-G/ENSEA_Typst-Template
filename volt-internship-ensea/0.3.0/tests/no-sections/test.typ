// Without any optional section: no empty page (acknowledgements, list of
// appendices), and the page numbers still start after the cover page
#import "/lib.typ": *

#show: internship.with(
  company-logo: image("/template/media/logo.png"),
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  title: [Test sans section facultative],
  details: [Détails du stage],
  enable-list-figures: false,
  enable-list-appendices: true,
)

= Introduction

#context {
  assert.eq(
    query(heading).map(h => h.body),
    ([Table des matières], [Introduction]),
  )
  let contents = query(outline).first().location()
  assert.eq(contents.page(), 2)
  assert.eq(counter(page).at(contents), (1,))
  assert.eq(here().page(), 3)
  // No empty page after the body
  assert.eq(counter(page).final(), (2,))
}
