// Regression test: the numbering of code listings restarts at each chapter,
// like figures, tables and equations
#import "/template-internship.typ": *

#show: internship.with(
  company-logo: image("/template/media/logo.png"),
  authors: ("Jean DUPONT",),
  student-info: [Élève ingénieur],
  title: [Test de la numérotation des extraits de code],
  internship-details: [Détails du stage],
  acknowledgements: [Remerciements],
  abstract: none,
  references: none,
  appendices: [
    = Annexe
    #figure(raw("c", block: true), caption: [Annexe]) <listing-appendix>
  ],
)

= Premier chapitre
#figure(raw("a", block: true), caption: [Premier]) <listing-1>
#figure(table[x], caption: [Premier])
$ a $

= Second chapitre
#figure(raw("b", block: true), caption: [Second]) <listing-2>
#figure(table[x], caption: [Second]) <table-2>
$ b $ <equation-2>

#context {
  for lbl in (<listing-1>, <listing-2>, <listing-appendix>, <table-2>) {
    let f = query(lbl).first()
    assert.eq(f.counter.at(f.location()), (1,))
  }
  assert.eq(query(<listing-1>).first().supplement, [Listing])
  assert.eq(counter(math.equation).at(<equation-2>), (1,))
}
