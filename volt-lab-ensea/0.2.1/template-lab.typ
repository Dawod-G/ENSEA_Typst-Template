// Global variables
#let HEADING-LVL-1-SPACING = 1.5em
#let HEADING-LVL-2-SPACING = 1.25em
#let HEADING-LVL-3-SPACING = 1em

// Fixed texts of the template, by language
#let STRINGS = (
  fr: (
    region: "fr",
    logo-alt: "Logo ENSEA",
    last-sep: " et ",
    // French typography: no line break before the dash
    caption-sep: [~-- ],
    part: "Partie",
    objectives: "Objectifs",
    colon: " : ",
  ),
  en: (
    region: "gb",
    logo-alt: "ENSEA logo",
    last-sep: " and ",
    caption-sep: [: ],
    part: "Section",
    objectives: "Objectives",
    colon: ": ",
  ),
)

// ENSEA logo of the package, usable in the report: #ensea-logo(width: 25%)
// (the path is resolved inside the package, so the report needs no copy of it)
#let ensea-logo(alt: "Logo ENSEA", ..args) = image(
  "assets/logo-ENSEA.png",
  alt: alt,
  ..args,
)

// ============================
// MAIN CONFIGURATION
// ============================

#let report(
  title: none,
  authors: none,
  student-info: none,
  lab-description: none,
  lang: "fr", // "fr" or "en"
  body,
) = {
  // Check if all mandatory variables are defined.
  if title == none {
    panic(
      "The `title` variable must be defined. It should be a string representing the title of the report.",
    )
  }

  if authors == none {
    panic(
      "The `authors` variable must be defined. It should be a list of strings representing the authors of the report.",
    )
  }
  // A single author can be given alone: "Jean DUPONT" or ("Jean DUPONT")
  let authors = if type(authors) == str { (authors,) } else { authors }

  if student-info == none {
    panic(
      "The `student-info` variable must be defined. It should be content in square brackets: `student-info: [...]`.",
    )
  }

  if lab-description == none {
    panic(
      "The `lab-description` variable must be defined. It should be content in square brackets: `lab-description: [...]`.",
    )
  }

  if lang not in STRINGS {
    panic("The `lang` variable must be either \"fr\" or \"en\".")
  }
  let t = STRINGS.at(lang)

  set document(author: authors, title: title)

  set page(paper: "a4", margin: auto)

  // if "weak: true", the page break is skipped if the current page is already empty
  set pagebreak(weak: true)

  set text(
    font: "New Computer Modern",
    size: 10pt,
    lang: lang,
    region: t.region,
  )

  // Display links in blue
  // (contrast of at least 3:1 with the black text and 4.5:1 with the white
  // background: links are only marked by their colour, WCAG 1.4.1 and 1.4.3)
  show link: set text(fill: blue.darken(10%))

  set heading(numbering: "I.1.a.", supplement: t.part)
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)

  // Config. of the spacing after headings
  show heading.where(level: 1): set block(below: HEADING-LVL-1-SPACING)
  show heading.where(level: 2): set block(below: HEADING-LVL-2-SPACING)
  show heading.where(level: 3): set block(below: HEADING-LVL-3-SPACING)

  // Config. of the spacing after the outline
  show outline: it => {
    show heading: it => it + v(HEADING-LVL-1-SPACING, weak: true)
    it
  }

  show heading: it => [
    #underline()[#it]
  ]

  show underline: set underline(stroke: 1pt, offset: 2pt)

  set list(indent: 15pt, marker: [--]) // config. of lists

  set math.equation(
    numbering: n => { strong(numbering("(1)", n)) },
  )

  show figure.where(kind: image): set figure(supplement: "Figure")
  // "Listing" in French too, instead of the default "Liste" of Typst
  show figure.where(kind: raw): set figure(supplement: "Listing")

  // The number is read at the figure itself, not at its caption: below
  // subfigures, the counter has already counted them. The location goes through
  // the separator, with the one chosen in the report, if any, so that the caption
  // rules stay outside of this one and a report can still override them.
  set figure.caption(separator: t.caption-sep)
  show figure: fig => context {
    let sep = figure.caption.separator
    // In a subfigure, the separator is already the one of the parent figure
    if type(sep) == content and sep.func() == metadata { sep = sep.value.sep }
    set figure.caption(separator: metadata((loc: fig.location(), sep: sep)))
    fig
  }

  show figure.caption: it => if not (it.numbering == none) {
    context {
      let is-data(sep) = type(sep) == content and sep.func() == metadata
      let data = figure.caption.separator
      let number = it.counter.at(if is-data(data) {
        data.value.loc
      } else {
        here()
      })
      let sep = if is-data(it.separator) {
        it.separator.value.sep
      } else {
        it.separator
      }
      [*#it.supplement #numbering(it.numbering, ..number)*#sep#it.body]
    }
  } else {
    it.body
  }

  // Configure the figure caption alignment:
  // if figure caption has more than one line,
  // it makes it left-aligned
  show figure.caption: it => {
    layout(size => [
      #let text-size = measure(it.supplement + it.separator + it.body)
      #let my-align
      #if text-size.width < size.width {
        my-align = center
      } else {
        my-align = left
      }
      #align(my-align, text(size: 8pt)[#it])
    ])
  }

  // A table or a listing higher than a page continues on the next one, instead
  // of losing its last lines below the page; shorter ones are kept in one piece.
  // The height is measured outside of the flow: a block returned by layout()
  // could not move to the next page together with its footnotes
  let long-figure = figure.where(kind: table).or(figure.where(kind: raw))
  let too-high = state("volt-too-high", false)
  show long-figure: set block(breakable: true)
  show long-figure: fig => {
    place(layout(size => too-high.update(
      measure(fig, width: size.width).height > size.height,
    )))
    context if too-high.get() {
      // A floating figure cannot be split: it goes back to the flow
      show place.where(float: true): it => it.body
      fig
    } else if fig.placement != none {
      fig
    } else {
      block(breakable: false, fig)
    }
  }
  // A caption placed above a table stays with it
  show figure.caption: set block(sticky: true)

  // Configure the raw block properties
  show raw.where(block: true): set par(justify: false)

  // Contents configuration
  show outline.entry.where(level: 1): it => {
    v(1em, weak: true)
    // make level 1 headings bold
    // set rule rather than strong(): a Strong tag around the entry
    // would break the outline structure required by PDF/UA
    set text(weight: "bold") if it.element.func() == heading
    it
  }

  show outline.entry: set text(hyphenate: false)
  show outline: set par(justify: false)

  // First page configuration
  align(center + horizon)[
    #block(text(weight: 700, size: 22pt, [*ENSEA*]))

    #block(
      text(
        weight: 700,
        size: 16pt,
        [*École Nationale Supérieure de l'Électronique et de ses Applications*],
      ),
    )

    #linebreak()
    #block(ensea-logo(alt: t.logo-alt, height: 40mm))

    #linebreak()
    // Title element: tagged as the document title in the PDF (accessibility)
    // (same look as before: the title's own style and spacing are neutralized)
    #show std.title: set text(weight: 700, size: 22pt)
    #show std.title: set block(spacing: 0pt)
    #block(text(weight: 700, size: 22pt, std.title(title)))

    #linebreak()
    #block(
      text(
        weight: 700,
        size: 16pt,
        [#(
          authors.map(strong).join(", ", last: t.last-sep)
        )],
      ),
    )

    #block(text(weight: 400, size: 14pt, student-info))

    #align(left)[
      #linebreak()
      #block(
        text(
          weight: 400,
          size: 12pt,
          [#underline[*#t.objectives*]#t.colon#lab-description],
        ),
      )
    ]
  ]

  pagebreak()
  set par(justify: true)

  // Definition of the following pages with different margins
  set page(
    margin: (top: 70pt, bottom: 1.5cm),
    numbering: "1/1",
    header-ascent: 10pt,
    footer-descent: 10pt,
    header: context [
      #stack(
        dir: ltr,

        align(left + horizon, ensea-logo(alt: t.logo-alt, height: 12mm)),

        align(right + bottom)[
          #text(size: 8pt)[
            #box(width: 88%)[
              #title
            ]]
        ],
      )
      #line(length: 100%)
    ],

    footer: context [
      #place(top, dy: -5pt, line(length: 100%))
      #stack(
        dir: ltr,

        align(left + top)[#text(size: 8pt)[
          #box(width: 85%)[#(
            authors.join(", ", last: t.last-sep)
          )]]],

        align(right + top)[#text(size: 8pt)[
          #box(width: 8%)[
            #counter(page).display(both: true)
          ]
        ]],
      )
    ],
  )
  counter(page).update(1)
  body
}
