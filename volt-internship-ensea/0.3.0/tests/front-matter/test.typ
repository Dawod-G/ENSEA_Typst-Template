// Front matter (acknowledgements, abstract): figures and equations are not
// numbered nor listed; the numbering of the body is not affected
#import "/template-internship.typ": *

#show: internship.with(
  company-logo: image("/template/media/logo.png"),
  authors: ("Jean DUPONT",),
  student-info: [Élève ingénieur],
  title: [Test des pages liminaires],
  internship-details: [Détails du stage],
  acknowledgements: [
    #figure(rect(), caption: [Figure des remerciements]) <fig-ack>
    $ a = b $ <eq-ack>
  ],
  abstract: abstract-config(language: "fr")[
    #figure(table[x], caption: [Tableau du résumé]) <tab-abstract>
  ],
  references: none,
  appendices: none,
  enable-list-tables: true,
  enable-list-equations: true,
)

= Introduction
#figure(rect(), caption: [Première figure du corps]) <fig-body>
$ c = d $ <eq-body>

#context {
  for lbl in (<fig-ack>, <tab-abstract>) {
    let f = query(lbl).first()
    assert.eq(f.numbering, none, message: "front-matter figure is numbered")
    assert.eq(f.outlined, false, message: "front-matter figure is listed")
  }
  assert.eq(query(<eq-ack>).first().numbering, none)

  let body = query(<fig-body>).first()
  assert.eq(body.counter.at(body.location()), (1,))
  assert.ne(query(<eq-body>).first().numbering, none)
}
