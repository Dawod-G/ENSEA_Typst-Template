# ENSEA - Typst Internship Template (unofficial)

Unofficial template for internship reports at ENSEA, a French engineering school.

[View this README on GitHub](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-internship-ensea/0.3.0/README.md)

## Usage

- **Typst web app**: click *Start from template* and search for `volt-internship-ensea`.
- **On your computer** (VS Code or another editor, or the command line): create the project with the command below, then open the new folder in your editor and edit `main-internship.typ`.
  ```sh
  typst init @preview/volt-internship-ensea:0.3.0
  ```
- **In an existing project**: import the package, then follow the [example](#example).
  ```typst
  #import "@preview/volt-internship-ensea:0.3.0": *
  ```

## Default Values

| Parameter                 | Default Value  | Description                             | Mandatory |
|---------------------------|----------------|-----------------------------------------|-----------|
| `company-logo`            | `none`         | Company logo, as an image: `image("media/logo.png", alt: "…")` | ✅        |
| `authors`                 | `none`         | Name(s) of the report author(s); a single name can be given alone: `"Jean DUPONT"` | ✅        |
| `student-info`            | `none`         | Information about the student(s)        | ✅        |
| `title`                   | `none`         | Title of the internship report          | ✅        |
| `details`                 | `none`         | Company name, location, duration, etc.  | ✅        |
| `abstract`                | `none`         | Abstract, see [`abstract-block()`](#abstract-block) | ❌        |
| `acknowledgements`        | `none`         | Acknowledgements                        | ❌        |
| `appendices`              | `none`         | Appendices                              | ❌        |
| `references`              | `none`         | Bibliography: `bibliography("references.bib")` | ❌        |
| `glossary`                | `none`         | Glossary: `yaml("glossary.yaml")`, see [Glossary](#glossary) | ❌        |
| `lang`                    | `"fr"`         | Language of the report: `"fr"` or `"en"` | ❌        |
| `enable-list-figures`     | `true`         | Enable the list of figures              | ❌        |
| `enable-list-tables`      | `false`        | Enable the list of tables               | ❌        |
| `enable-list-equations`   | `false`        | Enable the list of equations: only those defined with [`named-equation()`](#named-equation) are listed | ❌        |
| `enable-list-appendices`  | `false`        | Enable the list of appendices; they are then removed from the table of contents | ❌        |

The abstract, the acknowledgements, the appendices, the bibliography and the glossary are displayed when they are given. To hide one of them, remove its line or put `//` in front of it. Also remove the `@…` references that point to it (glossary terms, appendix labels, citations), otherwise the compilation fails.

Figures, tables and equations placed in the acknowledgements or the abstract (front matter) are not numbered nor listed, as usual in academic reports.

In an unnumbered chapter (`#heading(numbering: none)[Conclusion]`), figures, tables and equations continue the numbering of the previous chapter; before the first numbered chapter, they are numbered 1, 2, 3…

## Example

This example uses every parameter of the template. It relies on the files created by `typst init` (`abstract.typ`, `glossary.yaml`, `references.bib`…):

```typst no-run
#import "@preview/volt-internship-ensea:0.3.0": *
#import "abstract.typ": *
#import "acknowledgements.typ": *
#import "appendices.typ": *

#show: internship.with(
  // Mandatory parameters
  company-logo: image("media/logo.png", alt: "Logo de l'entreprise"),
  authors: ("Jean DUPONT",),
  student-info: [*Élève ingénieur en X#super[e] année* #linebreak()
    Promotion 20XX #linebreak()
    Année 20XX/20XX],
  title: [Conception d'un capteur de température sans fil],
  details: [Stage effectué du *1#super[er] mars au 30 août 20XX*, au sein de la société *TechSolutions*, située à Paris.

    Sous la responsabilité de : #linebreak()
    - M. *Pierre LEFEVRE*, tuteur en entreprise #linebreak()
    - Mme *Marie DUBOIS*, tutrice académique #linebreak()
  ],

  // Optional sections: remove a line to hide its section
  acknowledgements: acknowledgements(),
  abstract: abstract(),
  glossary: yaml("glossary.yaml"),
  references: bibliography("references.bib"),
  appendices: annexes(),

  // Lists displayed after the table of contents
  enable-list-figures: true,
  enable-list-tables: true,
  enable-list-equations: true,
  enable-list-appendices: true,

  // Language of the report: "fr" or "en"
  lang: "fr",
)

= Introduction <introduction>
Ce stage de l'@ENSEA porte sur un capteur piloté par un @MCU.  // terms of glossary.yaml

= Réalisation
== Bilan de consommation
Le @charges donne la charge consommée, et l'@courant-moyen le courant moyen @horowitz2015art.

#figure(
  table(
    columns: 2,
    table.header([Phase], [Charge (µC)]),
    [Veille], [600],
    [Mesure et émission], [1550],
  ),
  caption: [Charge consommée pendant un cycle de 5~minutes],
) <charges>

// Equation, label, then name shown in the list of equations
#named-equation(
  math.equation(
    block: true,
    alt: "I moyen égale Q sur T, environ 7,2 microampères",
    $ I_"moy" = Q / T approx "7,2" "µA" $,
  ),
  <courant-moyen>,
  [Courant moyen],
)

== Programme
Le @code met le capteur en veille entre deux mesures.

#figure(
  ```c
  while (1) {
      radio_send(read_temperature());
      sleep_seconds(300);
  }
  ```,
  caption: [Boucle principale du capteur],
) <code>

= Résultats
La @autonomie donne l'autonomie calculée ; les relevés sont dans l'@releves.

#figure(
  image("media/autonomie.svg", width: 65%, alt: "Autonomie en fonction de l'intervalle entre deux mesures"),
  caption: [Autonomie théorique],
) <autonomie>

// Unnumbered chapter
#heading(numbering: none)[Conclusion]
L'objectif annoncé dans le @introduction est atteint.

#figure(ensea-logo(width: 25%), caption: [Logo de l'ENSEA])
```

**The report shipped with the template, shown below, is a fictional example:** the company, the people, the measurements and the results are invented. Replace everything with your own content.

<p align="center">
  <img src="./thumbnail/thumbnail-internship-1.png" width="250" alt="Cover page of the fictional internship report" />
  <img src="./thumbnail/thumbnail-internship-2.png" width="250" alt="Acknowledgements page" />
  <br/>
  <img src="./thumbnail/thumbnail-internship-3.png" width="250" alt="French and English abstracts" />
  <img src="./thumbnail/thumbnail-internship-4.png" width="250" alt="Table of contents" />
    <br/>
  <img src="./thumbnail/thumbnail-internship-5.png" width="250" alt="First page of the body, with a table, a named equation and a code listing" />
  <img src="./thumbnail/thumbnail-internship-6.png" width="250" alt="Appendix with a table" />
</p>

## Accessibility

The template produces a tagged PDF that complies with **PDF/UA-1** (accessibility) and **PDF/A-2a** (archiving), on condition that your own content does too. Typst checks part of it when you export (0.15 or later; with Typst 0.14, export one standard at a time, for example `--pdf-standard ua-1`):

```sh
typst compile --pdf-standard a-2a,ua-1 main-internship.typ
```

In the web app: *Export* → *PDF* → *PDF standard*. The export fails with an explanation if a text alternative is missing or a heading level is skipped, but Typst cannot check everything, such as table headers or the language. Checklist for your content:
- Give every image a text alternative: `image("plot.png", alt: "…")`. The ENSEA logo already has one (`ensea-logo()`, overridable with `alt:`).
- Give the company logo a text alternative: `company-logo: image("logo.png", alt: "Logo of …")`.
- Give every equation a text alternative: `#math.equation(block: true, alt: "U equals R times I", $ U = R times I $)`. This also applies to equations within the text: `#math.equation(alt: "R", $R$)`.
- In tables, mark the header row with `table.header(…)`.
- Do not skip heading levels (`=` then `===`).
- Keep `lang` consistent with the language of the report.

## Custom functions
### `named-equation()`

The function `named-equation(equation, label, name)` associates a description and a label with an equation, allowing its name to be displayed in the list of equations.

In a report using the template with `enable-list-equations: true`, the name appears in the list of equations. Equations without a name are numbered but not listed:

```typst no-run
#import "@preview/volt-internship-ensea:0.3.0": *

#show: internship.with(
  // ... (see Example above)
  enable-list-equations: true,
)

= Introduction
Avec `named-equation` :
#named-equation(
  math.equation(
    block: true,
    alt: "P égale I au carré fois R",
    $ P = I^2 times R $,
  ),
  <Effet-Joule>,
  [Effet Joule],
)

Sans `named-equation` :
#math.equation(block: true, alt: "U égale R fois I", $ U = R times I $)
```

<!-- crop: 4 2.3cm 2.5cm; 5 2.3cm 4cm -->
<p align="center">
  <img src="./thumbnail/named-equation.png" width="500" alt="List of equations showing the name of a named equation, and the two equations in the text" />
</p>

### `ensea-logo()`

The function `ensea-logo(..args)` displays the ENSEA logo shipped with the package. It takes the same arguments as `image()`, so the report needs no copy of the logo.

```typst
#import "@preview/volt-internship-ensea:0.3.0": ensea-logo

#figure(ensea-logo(width: 25%), caption: [Logo de l'ENSEA])
```

### `abstract-block()`

The function `abstract-block(lang: …, doc)` displays an abstract in a box with its title. The `lang` parameter, `"fr"` or `"en"`, sets the title, the hyphenation, the border and the background.

```typst no-run
#import "@preview/volt-internship-ensea:0.3.0": *

#show: internship.with(
  // ... (see Example above)
  abstract: [
    #abstract-block(lang: "fr")[
      #lorem(25)
    ]

    #v(1.8em)

    #abstract-block(lang: "en")[
      #lorem(25)
    ]
  ],
)
```

<!-- crop: 3 2.2cm 6.6cm -->
<p align="center">
  <img src="./thumbnail/abstract-block.png" width="500" alt="French abstract in a bordered box and English abstract in a grey box" />
</p>

## Glossary

Describe the terms in a `glossary.yaml` file and give it to the template with `glossary: yaml("glossary.yaml")`:

```yaml
MCU:
  short: "MCU"
  long: "microcontrôleur"
  description: "Circuit intégré qui réunit un processeur, de la mémoire et des périphériques."
```

Then write `@MCU` in the text: the first use prints "microcontrôleur (MCU)", the next ones "MCU". Modifiers change the form, for example `@MCU:pl` (plural) or `@MCU:long`. The terms used are listed in the glossary, after the table of contents.

The template relies on the [glossy](https://typst.app/universe/package/glossy/0.9.2) package, whose documentation lists all the fields and modifiers. The report does not need to import it.

## Subfigures with `subpar`

The [subpar](https://typst.app/universe/package/subpar) package uses its own numbering ("Fig. 1"). To number its figures by chapter like the others ("Figure 3.1", and "Figure 3.1a" in references), define this function in the file where you use it, and call it instead of `subpar.grid`:

```typst no-run
#import "@preview/subpar:0.2.2"

#let subfigures(..args) = context subpar.grid(
  numbering: figure.numbering,
  numbering-sub-ref: (n, m) => (figure.numbering)(n) + numbering("a", m),
  supplement: [Figure],
  ..args,
)

#subfigures(
  figure(image("gain.png", alt: "…"), caption: [Gain]), <gain>,
  figure(image("phase.png", alt: "…"), caption: [Phase]), <phase>,
  columns: 2,
  caption: [Diagramme de Bode],
  label: <bode>,
)
```

## Changelog

See [CHANGELOG.md](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/CHANGELOG.md) (in French).

## Contributions

If you find any issues or have suggestions for improvements, feel free to open an issue or submit a pull request. 

## License

The Typst template is licensed under the [MIT license](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/volt-internship-ensea/v0.2.1/LICENSE.md). This license does not apply to the ENSEA logo (`assets/logo-ENSEA.png`), which remains the property of ENSEA.