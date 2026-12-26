// English version of the report: every fixed text of the template is translated.
// It is also compiled with --pdf-standard a-2a,ua-1 by the CI.
#import "/lib.typ": *
#import "/lib.typ" as lib

#show: internship.with(
  lang: "en",
  abstract: abstract-block(lang: "en")[#lorem(40)],
  acknowledgements: [#lorem(40)],
  appendices: [
    = An appendix <appendix-a>
    #figure(
      rect(),
      alt: "An empty rectangle",
      caption: [A figure in an appendix],
    )
    == A sub-appendix <appendix-a-1>
  ],
  references: bibliography("/template/references.bib", full: true),
  company-logo: image("/template/media/logo.png", alt: "Company logo"),
  authors: ("Jane DOE", "John SMITH"),
  student-info: [Engineering student],
  title: [English internship report],
  details: [Internship details],
  enable-list-figures: true,
  enable-list-tables: true,
  enable-list-equations: true,
  enable-list-appendices: true,
  glossary: yaml("/template/glossary.yaml"),
)

= Introduction <intro>
#figure(rect(), alt: "An empty rectangle", caption: [A figure])
#figure(
  table(
    columns: 2,
    [@ENSEA], [b],
  ),
  caption: [A table],
)

#named-equation(
  math.equation(
    block: true,
    alt: "P equals I squared times R",
    $ P = I^2 times R $,
  ),
  <joule>,
  [Joule heating],
)

See @intro, @joule, @appendix-a and @appendix-a-1, as in @horowitz2015art.

// The text alternative of the logo does not appear in the reference images
#context for logo in query(image).filter(i => "ENSEA" in i.alt) {
  assert.eq(logo.alt, "ENSEA logo")
}
#context assert(query(image).any(i => i.alt == "ENSEA logo"))

// Only the public functions are exported
#assert.eq(dictionary(lib).keys().sorted(), (
  "abstract-block",
  "ensea-logo",
  "internship",
  "named-equation",
))
