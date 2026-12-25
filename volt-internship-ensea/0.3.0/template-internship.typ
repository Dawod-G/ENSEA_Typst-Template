#import "@preview/glossy:0.9.2": *
#import "@preview/hydra:0.6.3": anchor, hydra, selectors

// Global variables
#let HEADING-LVL-1-SPACING = 1.5em
#let HEADING-LVL-2-SPACING = 1.25em
#let HEADING-LVL-3-SPACING = 1em

#let ROSE-ENSEA = rgb("A6004C")

// ENSEA logo of the package, usable in the report: #ensea-logo(width: 25%)
// (the path is resolved inside the package, so the report needs no copy of it)
#let ensea-logo(alt: "Logo ENSEA", ..args) = image(
  "assets/logo-ENSEA.png",
  alt: alt,
  ..args,
)

// Fixed texts of the template, by language.
// Figure, table, equation and bibliography supplements are translated by Typst.
#let STRINGS = (
  fr: (
    region: "fr",
    last-sep: " et ",
    // French typography: no line break before the dash or the colon
    caption-sep: [~-- ],
    colon-sep: [~: ],
    chapter: "Chapitre",
    section: "Section",
    appendix: "Annexe",
    report: "RAPPORT DE STAGE",
    acknowledgements: "Remerciements",
    contents: "Table des matières",
    list-figures: "Liste des figures",
    list-tables: "Liste des tableaux",
    list-equations: "Liste des équations",
    list-appendices: "Liste des annexes",
    glossary: "Glossaire",
    school-info: [Établissement public, sous tutelle du ministère de l'Enseignement supérieur et de la Recherche #linebreak()
      Habilité par la CTI à délivrer le diplôme d'Ingénieur #linebreak()
      Membre de la Conférence des grandes écoles #linebreak()
      Membre de CY-Alliance],
  ),
  en: (
    region: "gb",
    last-sep: " and ",
    caption-sep: [: ],
    colon-sep: [: ],
    chapter: "Chapter",
    section: "Section",
    appendix: "Appendix",
    report: "INTERNSHIP REPORT",
    acknowledgements: "Acknowledgements",
    contents: "Contents",
    list-figures: "List of Figures",
    list-tables: "List of Tables",
    list-equations: "List of Equations",
    list-appendices: "List of Appendices",
    glossary: "Glossary",
    school-info: [Public institution under the supervision of the French Ministry of Higher Education and Research #linebreak()
      Accredited by the CTI to award the engineering degree #linebreak()
      Member of the Conférence des grandes écoles #linebreak()
      Member of CY-Alliance],
  ),
)

// ============================
// NAMED EQUATIONS
// Adapted from the Typst Discord
// https://discord.com/channels/1054443721975922748/1056574658771681361/1371882238735679508
// ============================

#let names = state("EQUATION-NAMES", (:))

#let named-equation(eq, label, description) = {
  names.update(map => {
    map.insert(str(label), description)
    map
  })
  [#eq#label]
}

// ============================
// ABSTRACT CONFIGURATION
// ============================

#let abstract-config(language: none, doc) = {
  // "FRENCH" and "ENGLISH" are kept for compatibility with versions < 0.3.0
  if language in ("fr", "FRENCH") {
    block(
      fill: none,
      stroke: rgb("CCCCCC"),
      inset: 8pt,
      outset: 5pt,
      radius: 10pt,
      [#set text(lang: "fr", region: "fr")
        #heading(numbering: none, outlined: false)[Résumé]
        #doc],
    )
  } else if language in ("en", "ENGLISH") {
    block(
      fill: rgb("EEEEEE"),
      stroke: rgb("EEEEEE"),
      inset: 8pt,
      outset: 5pt,
      radius: 10pt,
      [#set text(lang: "en", region: "gb")
        #heading(numbering: none, outlined: false)[Abstract]
        #doc],
    )
  } else {
    panic("Language must be either `fr` or `en`")
  }
}

// ============================
// GLOSSARY CONFIGURATION
// ============================

#let my-glossary-theme = (
  // Adapted from theme-basic:
  // Renders the main glossary section as a single column
  // Parameters:
  //   title: The glossary section title
  //   body: Content containing all groups and entries
  section: (title, body) => {
    heading(level: 1, title, numbering: none)
    body
  },
  // Renders a group of related glossary terms
  // Parameters:
  //   name: Group name (empty string for ungrouped terms)
  //   index: Zero-based group index
  //   total: Total number of groups
  //   body: Content containing the group's entries
  group: (name, index, total, body) => {
    if name != "" and total > 1 {
      heading(level: 2, name)
    }
    body
  },
  // Renders a single glossary entry with term, definition, and page references
  // Parameters:
  //   entry: Dictionary containing term data:
  //     - short: Short form of term
  //     - long: Long form of term (optional)
  //     - description: Term description (optional)
  //     - label: Term's dictionary label
  //     - pages: Linked page numbers where term appears
  //   index: Zero-based entry index within group
  //   total: Total entries in group
  entry: (entry, index, total) => {
    // Format the term parts
    let term = text(weight: "bold", entry.short)
    let long-form = if entry.long == none {
      []
    } else {
      [ (#entry.long)]
    }

    // Format the description with the separator of the document language
    let description = if entry.description == none {
      []
    } else {
      context [#STRINGS.at(text.lang).colon-sep#entry.description]
    }

    // Create the complete entry with hanging indent
    block(
      below: 0.5em,
      pad(
        left: 1em,
        bottom: 0.5em,
        block([#term#entry.label#long-form#description]),
      ),
    )
  },
)

#let glossary-config(doc) = {
  set heading(
    numbering: (..nums) => {
      // Get the position of the title in the hierarchy
      let nums = nums.pos()

      let level = nums.len() - 1

      // Define the number to display based on the position in the hierarchy
      let num = nums.last()

      let style = ("I.", "1.", "a.").at(level)

      numbering(style, num)
    },
  )
  doc
}

// ============================
// APPENDIX CONFIGURATION
// ============================

#let appendices-config(doc, lang: "fr") = {
  counter(heading).update(0)

  // Marks the start of the appendices, to split them from the main outline
  [#metadata(none) <volt-appendices>]

  // "Annexe A." for level-1 headings, "A.1." below
  // From https://github.com/typst/typst/discussions/3630
  let title = STRINGS.at(lang).appendix
  set heading(
    numbering: (..nums) => {
      let vals = nums.pos()
      let s = ""
      if vals.len() == 1 {
        s += title + " "
      }
      s += numbering("A.1.", ..vals)
      s
    },
  )
  // The numbering already says "Annexe": without this, the description of the
  // links to an appendix says "Chapitre Annexe A."
  show heading: set heading(supplement: none)
  doc
}

// ============================
// MAIN CONFIGURATION
// ============================

#let internship(
  // Mandatory variables
  company-logo: none,
  authors: none,
  student-info: none,
  title: none,
  internship-details: none,
  // Optional variables
  enable-list-figures: true,
  enable-list-tables: false,
  enable-list-equations: false,
  enable-list-appendices: false,
  enable-glossary: false,
  enable-abstract: true,
  enable-bibliography: true,
  enable-appendices: true,
  lang: "fr", // "fr" or "en"
  // File to import
  abstract: none,
  acknowledgements: none,
  appendices: none,
  references: none,
  body,
) = {
  // Check if all mandatory variables are defined.
  if company-logo == none or type(company-logo) == str {
    panic(
      "The `company-logo` variable must be defined. It should be an image, not a path: `company-logo: image(\"media/logo.png\", alt: \"...\")`.",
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

  if title == none {
    panic(
      "The `title` variable must be defined. It should be a string representing the title of the report.",
    )
  }

  if internship-details == none {
    panic(
      "The `internship-details` variable must be defined. It should be content in square brackets: `internship-details: [...]`.",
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

  // Display links in blue, except in the outline
  show link: it => {
    if type(it.dest) == location {
      it
    } else {
      set text(fill: blue.darken(40%))
      it
    }
  }

  set heading(numbering: "I.1.a.")
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)

  show heading.where(level: 1): set text(fill: ROSE-ENSEA)

  // Config. of the spacing after headings
  show heading.where(level: 1): set block(below: HEADING-LVL-1-SPACING)
  show heading.where(level: 2): set block(below: HEADING-LVL-2-SPACING)
  show heading.where(level: 3): set block(below: HEADING-LVL-3-SPACING)

  // Config. of the spacing after the outline
  show outline: it => {
    show heading: it => it + v(HEADING-LVL-1-SPACING, weak: true)
    it
  }

  show heading: set heading(supplement: t.section)
  show heading.where(level: 1): set heading(supplement: t.chapter)

  show heading: it => [
    #underline()[#it]
  ]

  show underline: set underline(stroke: 1pt, offset: 2pt)

  set list(indent: 15pt, marker: [--]) // config. of lists

  show figure.where(kind: image): set figure(supplement: "Figure")
  // "Listing" in French too, instead of the default "Liste" of Typst
  show figure.where(kind: raw): set figure(supplement: "Listing")

  // The number is read at the figure itself, not at its caption: below
  // subfigures, the counter has already counted them. The location goes through
  // the separator, which the template does not print, so that the caption rules
  // stay outside of this one and a report can still override them.
  show figure: fig => {
    set figure.caption(separator: metadata(fig.location()))
    fig
  }

  show figure.caption: it => if not (it.numbering == none) {
    context {
      let sep = figure.caption.separator
      let in-figure = type(sep) == content and sep.func() == metadata
      let number = it.counter.at(if in-figure { sep.value } else { here() })
      [*#it.supplement #numbering(it.numbering, ..number)*#t.caption-sep#it.body]
    }
  } else {
    context text(
      [#it.body],
    )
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
  // of losing its last lines below the page; shorter ones are kept in one piece
  let long-figure = figure.where(kind: table).or(figure.where(kind: raw))
  show long-figure: set block(breakable: true)
  show long-figure: fig => if fig.placement != none {
    fig
  } else {
    layout(size => {
      let height = measure(fig, width: size.width).height
      if height > size.height { fig } else { block(breakable: false, fig) }
    })
  }
  // A caption placed above a table stays with it
  show figure.caption: set block(sticky: true)

  // Configure the raw block properties
  show raw.where(block: true): set par(justify: false)

  // Adapted from the Typst forum:
  // https://forum.typst.app/t/how-to-change-numbering-in-appendix/1716/5
  // (the heading numbering of the appendices is set in appendices-config)
  let BACKMATTER(content) = {
    counter(heading).update(0)
    state("BACKMATTER").update(true)
    content
  }

  set figure(
    numbering: n => {
      let appx = state("BACKMATTER", false).get()
      let hdr = counter(heading).get()
      let format = if appx {
        "A.1"
      } else {
        "1.1"
      }
      let h = if appx {
        hdr.at(0)
      } else {
        hdr.first()
      }
      numbering(format, h, n)
    },
  )

  set math.equation(
    numbering: n => {
      let appx = state("BACKMATTER", false).get()
      let hdr = counter(heading).get()
      let format = if appx {
        "(A.1)"
      } else {
        "(1.1)"
      }
      let h = if appx {
        hdr.at(0)
      } else {
        hdr.first()
      }
      strong(numbering(format, h, n))
    },
  )

  // References to appendix headings: "Annexe A", "Annexe A.1"
  show ref: it => {
    let el = it.element
    if (
      el != none
        and el.func() == heading
        and state("BACKMATTER", false).at(el.location())
    ) {
      let supplement = if it.supplement == auto {
        t.appendix
      } else {
        it.supplement
      }
      let nums = counter(heading).at(el.location())
      link(el.location(), [#supplement~#numbering("A.1", ..nums)])
    } else {
      it
    }
  }

  // Reset figure, table, listing and equation counters to 0 at each level-1 heading
  show heading.where(level: 1): hdr => {
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    counter(figure.where(kind: raw)).update(0)
    counter(math.equation).update(0)
    hdr
  }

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

    #block(
      text(
        weight: 400,
        size: 14pt,
        t.school-info,
      ),
    )

    #linebreak()
    #set image(height: 40mm)
    #stack(
      dir: ltr, // left-to-right
      spacing: 5em, // space between contents
      ensea-logo(),
      company-logo,
    )

    #linebreak()
    #block(
      text(
        weight: 700,
        size: 22pt,
        t.report,
      ),
    )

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

    #linebreak()
    // Title element: tagged as the document title in the PDF (accessibility)
    // (same look as before: the title's own style and spacing are neutralized)
    #show std.title: set text(weight: 700, size: 20pt)
    #show std.title: set block(spacing: 0pt)
    #block(text(weight: 700, size: 20pt, std.title(title)))
  ]

  linebreak()
  set par(justify: true)
  block(text(weight: 400, size: 12pt, [#internship-details]))

  pagebreak()
  // Definition of the following pages with different margins
  set page(
    margin: (top: 70pt, bottom: 1.5cm),
    numbering: "1/1",
    header-ascent: 10pt,
    footer-descent: 10pt,
    header: context [
      // to use #hydra outside of the page header, an #anchor must be placed
      #anchor()

      #set image(height: 12mm)
      #stack(
        dir: ltr,

        align(left + horizon, ensea-logo()),

        align(center + horizon)[
          #text(size: 8pt)[
            #box(width: 75%)[
              #(
                authors.join(", ", last: t.last-sep)
              ) \
              #title
            ]]
        ],

        align(right + horizon, company-logo),
      )

      #line(length: 100%)
    ],

    footer: context [
      #place(top, dy: -5pt, line(length: 100%))

      #stack(
        dir: ltr,

        align(left + top)[#text(size: 8pt)[
          #box(width: 85%)[
            // Current chapter, from the body only: the front matter
            // (acknowledgements, abstract, outlines, glossary) is skipped
            #if here().page() >= locate(<volt-body>).page() {
              emph(hydra(selectors.custom(
                heading.where(level: 1),
                filter: (ctx, e) => (
                  query(selector(<volt-body>).before(e.location())).len() > 0
                ),
              )))
            }
          ]
        ]],

        align(right + top)[#text(size: 8pt)[
          #box(width: 8%)[
            #counter(page).display(both: true)
          ]
        ]],
      )
    ],
  )

  // From the Typst forum:
  // https://forum.typst.app/t/how-can-i-switch-from-roman-to-arabic-page-numbers-without-breaking-the-total-page-count/4130
  // set page(
  //   numbering: (..n) => context {
  //     numbering("i/i", n.at(0), ..counter(page).at(<LAST-ROMAN-PAGE>))
  //   },
  // )

  // Acknowledgements and abstract (front matter):
  // as usual in academic reports, their figures and equations are not numbered
  // nor listed in the lists of figures, tables and equations
  {
    set figure(numbering: none, outlined: false)
    set math.equation(numbering: none)

    counter(page).update(1)
    heading(numbering: none, outlined: false, t.acknowledgements)
    acknowledgements

    if (enable-abstract) {
      pagebreak()
      abstract
    }
  }

  pagebreak()
  // Contents configuration
  show outline.entry.where(
    level: 1,
  ): it => {
    // make level 1 headings bold
    if it.element.func() == heading {
      v(1em, weak: true)
      // set rule rather than strong(): a Strong tag around the entry
      // would break the outline structure required by PDF/UA
      set text(weight: "bold")
      it
    } // make figure prefix bold
    else if (it.element.func() == figure) {
      v(1em, weak: true)
      link(
        it.element.location(), // make entry linkable
        it.indented(strong(it.prefix()), it.inner()),
      )
    } // make named-equation prefix bold
    else if (
      (it.element.func() == math.equation) and (it.element.has("label"))
    ) {
      v(1em, weak: true)
      let description = names.final().at(str(it.element.label), default: none)
      link(
        it.element.location(), // make entry linkable
        it.indented(strong(it.prefix()), { description + it.inner() }),
      )
    } // make equation prefix bold
    else if (
      (it.element.func() == math.equation) and not (it.element.has("label"))
    ) {
      v(1em, weak: true)
      link(
        it.element.location(), // make entry linkable
        it.indented(strong(it.prefix()), it.inner()),
      )
    } else {
      it
    }
  }

  show outline.entry: set text(hyphenate: false)
  show outline: set par(justify: false)

  if not (enable-list-appendices) {
    outline(
      title: t.contents,
      // indent: 1em,
    )
  } else {
    // Appendices are listed separately, in the "Liste des annexes"
    outline(
      title: t.contents,
      // indent: 1em,
      target: if enable-appendices {
        selector(heading).before(<volt-appendices>, inclusive: false)
      } else {
        heading
      },
    )
  }

  // Figure contents configuration
  if (enable-list-figures) {
    pagebreak()
    heading(numbering: none, t.list-figures)
    v(HEADING-LVL-1-SPACING - 0.5em)
    outline(title: none, target: figure.where(kind: image))
  }

  // Table contents configuration
  if (enable-list-tables) {
    pagebreak()
    heading(numbering: none, t.list-tables)
    v(HEADING-LVL-1-SPACING - 0.5em)
    outline(title: none, target: figure.where(kind: table))
  }

  // Equation contents configuration
  if (enable-list-equations) {
    pagebreak()
    heading(numbering: none, t.list-equations)
    v(HEADING-LVL-1-SPACING - 0.5em)
    outline(title: none, target: math.equation)
  }

  // Appendix contents configuration
  if (enable-list-appendices) and (enable-appendices) {
    pagebreak()
    heading(numbering: none, t.list-appendices)
    v(HEADING-LVL-1-SPACING - 0.5em)
    outline(title: none, target: selector(heading).after(<volt-appendices>))
  }

  if (enable-glossary) {
    pagebreak()
    glossary-config(glossary(
      title: t.glossary,
      theme: my-glossary-theme,
      sort: true,
      ignore-case: false,
      // show-all: true,
    ))
  }

  // From the Typst forum:
  // https://forum.typst.app/t/how-can-i-switch-from-roman-to-arabic-page-numbers-without-breaking-the-total-page-count/4130
  // [#metadata("LAST-ROMAN-PAGE") <LAST-ROMAN-PAGE>]
  pagebreak()
  // counter(page).update(1)
  // set page(numbering: "1/1")

  // Marks the start of the body, from which the footer shows the chapter
  [#metadata(none) <volt-body>]
  body

  // Bibliography configuration
  if (enable-bibliography) {
    pagebreak()
    set par(justify: false)
    show bibliography: set heading(numbering: "I.1.a.")
    references
  }

  // Appendices configuration
  if (enable-appendices) {
    pagebreak()
    show: BACKMATTER // to change numbering style in Appendix
    appendices-config(appendices, lang: lang)
  }
}
