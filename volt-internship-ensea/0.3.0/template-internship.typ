#import "@preview/glossy:0.9.2"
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
    logo-alt: "Logo ENSEA",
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
    logo-alt: "ENSEA logo",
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
// ABSTRACT BLOCK
// ============================

#let abstract-block(lang: none, doc) = {
  let (region, title, fill, stroke) = if lang == "fr" {
    ("fr", [Résumé], none, rgb("CCCCCC"))
  } else if lang == "en" {
    ("gb", [Abstract], rgb("EEEEEE"), rgb("EEEEEE"))
  } else {
    panic("The `lang` variable must be either \"fr\" or \"en\".")
  }

  block(
    fill: fill,
    stroke: stroke,
    inset: 8pt,
    outset: 5pt,
    radius: 10pt,
    width: 100%,
    [#set text(lang: lang, region: region)
      #heading(numbering: none, outlined: false, title)
      #doc],
  )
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
  details: none,
  // Optional variables
  enable-list-figures: true,
  enable-list-tables: false,
  enable-list-equations: false,
  enable-list-appendices: false,
  lang: "fr", // "fr" or "en"
  // Optional sections, displayed if they are given
  abstract: none,
  acknowledgements: none,
  appendices: none,
  references: none,
  glossary: none, // yaml("glossary.yaml")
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
      "The `title` variable must be defined. It should be text or content: `title: [...]`.",
    )
  }

  if details == none {
    panic(
      "The `details` variable must be defined. It should be content in square brackets: `details: [...]`.",
    )
  }

  if type(glossary) == str {
    panic(
      "The `glossary` variable must be the content of the file, not its path: `glossary: yaml(\"glossary.yaml\")`.",
    )
  }

  if lang not in STRINGS {
    panic("The `lang` variable must be either \"fr\" or \"en\".")
  }
  let t = STRINGS.at(lang)

  // Terms of the glossary: @MCU, @MCU:pl...
  show: if glossary != none {
    glossy.init-glossary.with(glossary, term-links: true)
  } else {
    it => it
  }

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
  // (contrast of at least 3:1 with the black text and 4.5:1 with the white and
  // grey backgrounds: links are only marked by their colour, WCAG 1.4.1 and 1.4.3)
  show link: it => {
    if type(it.dest) == location {
      it
    } else {
      set text(fill: blue.darken(10%))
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

  // Adapted from the Typst forum:
  // https://forum.typst.app/t/how-to-change-numbering-in-appendix/1716/5
  // (the heading numbering of the appendices is set in appendices-config)
  let BACKMATTER(content) = {
    counter(heading).update(0)
    state("BACKMATTER").update(true)
    content
  }

  // Number of a figure or an equation, after the one of its chapter or appendix
  let chapter-numbering(n) = {
    let format = if state("BACKMATTER", false).get() { "A.1" } else { "1.1" }
    let chapter = counter(heading).get().first()
    // Before the first numbered chapter (unnumbered introduction): "1", not "0.1"
    if chapter == 0 { str(n) } else { numbering(format, chapter, n) }
  }
  set figure(numbering: chapter-numbering)
  set math.equation(numbering: n => strong("(" + chapter-numbering(n) + ")"))

  // References to appendix headings: "Annexe A", "Annexe A.1"
  // (page references, form: "page", are left to Typst)
  show ref: it => {
    let el = it.element
    if (
      it.form == "normal"
        and el != none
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

  // Reset figure, table, listing and equation counters to 0 at each
  // numbered level-1 heading: an unnumbered chapter continues the previous one,
  // otherwise two figures would have the same number
  show heading.where(level: 1): hdr => {
    if hdr.numbering != none {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(figure.where(kind: raw)).update(0)
      counter(math.equation).update(0)
    }
    hdr
  }

  // Logo scaled to the given height, or less if it is wider than the maximum
  // width; its proportions are kept, even if the report gives it a size
  let fit-logo(logo, height, max-width) = context {
    // Large area: relative sizes need one, and a small one would crop the logo
    let size = measure(logo, width: 100cm, height: 100cm)
    let ratio = calc.min(height / size.height, max-width / size.width)
    scale(ratio * 100%, reflow: true, box(..size, logo))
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
    #stack(
      dir: ltr, // left-to-right
      spacing: 5em, // space between contents
      ensea-logo(alt: t.logo-alt, height: 40mm),
      align(horizon, fit-logo(company-logo, 40mm, 100mm)),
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
  block(text(weight: 400, size: 12pt, [#details]))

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

      #stack(
        dir: ltr,

        align(left + horizon, ensea-logo(alt: t.logo-alt, height: 12mm)),

        align(center + horizon)[
          #text(size: 8pt)[
            #box(width: 75%)[
              #(
                authors.join(", ", last: t.last-sep)
              ) \
              #title
            ]]
        ],

        align(right + horizon, fit-logo(company-logo, 12mm, 30mm)),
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

  // Acknowledgements and abstract (front matter):
  // as usual in academic reports, their figures and equations are not numbered
  // nor listed in the lists of figures, tables and equations; their headings are
  // not chapters
  {
    set heading(numbering: none, outlined: false)
    set figure(numbering: none, outlined: false)
    set math.equation(numbering: none)

    counter(page).update(1)
    if acknowledgements != none {
      heading(t.acknowledgements)
      acknowledgements
    }

    if abstract != none {
      pagebreak()
      abstract
    }
  }

  pagebreak()
  // Contents configuration
  show outline.entry.where(level: 1): it => {
    if it.element.func() == heading {
      // make level 1 headings bold
      // set rule rather than strong(): a Strong tag around the entry
      // would break the outline structure required by PDF/UA
      v(1em, weak: true)
      set text(weight: "bold")
      it
    } else {
      // make figure and equation prefixes bold; only the equations defined with
      // named-equation() are listed, since the others have no name to show
      let is-equation = it.element.func() == math.equation
      let label = it.element.at("label", default: none)
      let name = if is-equation and label != none {
        names.final().at(str(label), default: none)
      }
      if not is-equation or name != none {
        v(1em, weak: true)
        link(
          it.element.location(), // make entry linkable
          it.indented(strong(it.prefix()), name + it.inner()),
        )
      }
    }
  }

  // A glossary term in an outline (from a caption or a heading) does not count as
  // its first use, which would leave only the short form in the text.
  // glossy puts a metadata element, labelled with the key, for each term
  show outline: it => {
    show ref: r => {
      let (key, ..modifiers) = str(r.target).split(":")
      // glossy also accepts the article first: @a:MCU
      if lower(key) in ("a", "an") and modifiers.len() > 0 {
        key = modifiers.remove(0)
      }
      let is-term = query(label(key)).any(el => (
        el.func() == metadata and el.value == key
      ))
      // The other modifiers either do not count or cannot be combined
      let counts = modifiers.all(m => (
        lower(m) in ("both", "cap", "pl", "a", "an")
      ))
      if is-term and counts {
        ref(label(str(r.target) + ":nouse"), supplement: r.supplement)
      } else {
        r
      }
    }
    it
  }

  show outline.entry: set text(hyphenate: false)
  show outline: set par(justify: false)

  outline(
    title: t.contents,
    // Appendices are listed separately, in the "Liste des annexes"
    target: if enable-list-appendices and appendices != none {
      selector(heading).before(<volt-appendices>, inclusive: false)
    } else {
      heading
    },
  )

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
  if (enable-list-appendices) and appendices != none {
    pagebreak()
    heading(numbering: none, t.list-appendices)
    v(HEADING-LVL-1-SPACING - 0.5em)
    outline(title: none, target: selector(heading).after(<volt-appendices>))
  }

  if glossary != none {
    pagebreak()
    glossary-config(glossy.glossary(
      title: t.glossary,
      theme: my-glossary-theme,
      sort: true,
      ignore-case: false,
    ))
  }

  pagebreak()
  // Marks the start of the body, from which the footer shows the chapter
  [#metadata(none) <volt-body>]
  body

  // Bibliography configuration
  if references != none {
    pagebreak()
    set par(justify: false)
    show bibliography: set heading(numbering: "I.1.a.")
    references
  }

  // Appendices configuration
  if appendices != none {
    pagebreak()
    show: BACKMATTER // to change numbering style in Appendix
    appendices-config(appendices, lang: lang)
  }
}
