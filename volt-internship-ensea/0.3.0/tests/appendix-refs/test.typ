// Regression test: references to appendix headings
// must read "Annexe A" / "Annexe A.1", not "showAppendices Annexe A."
#import "/template-internship.typ": *

#show: internship.with(
  company-logo: image("../../template/media/logo.png"),
  authors: ("Jean DUPONT", "Marie DUBOIS"),
  student-info: [Élève ingénieur],
  title: [Test des renvois vers les annexes],
  internship-details: [Détails du stage],
  acknowledgements: [Remerciements],
  abstract: none,
  references: none,
  enable-list-figures: false,
  enable-list-appendices: true,
  appendices: [
    = Première annexe <annexe-a>
    == Sous-annexe <annexe-a-1>
    $ a = b $
  ],
)

= Introduction <intro>
== Contexte <contexte>
Voir @intro, @contexte, @annexe-a, @annexe-a-1 et @annexe-a[Appendix].

#context {
  // The supplement is printed in references: it must not be used as a tag
  for h in query(heading) {
    assert(h.supplement != [showAppendices], message: "leftover tag")
  }

  // Appendices are split from the main outline by the <volt-appendices> marker
  let main = query(
    selector(heading).before(<volt-appendices>, inclusive: false),
  )
  let appendices = query(selector(heading).after(<volt-appendices>))
  assert.eq(appendices.map(h => h.label), (<annexe-a>, <annexe-a-1>))
  assert(main.all(h => h.at("label", default: none) != <annexe-a>))
}
