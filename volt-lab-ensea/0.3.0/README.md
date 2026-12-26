# ENSEA - Typst Lab Template (unofficial)

Unofficial template for lab reports at ENSEA, a French engineering school.

[View this README on GitHub](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-lab-ensea/0.3.0/README.md)

## Usage

- **Typst web app**: click *Start from template* and search for `volt-lab-ensea`.
- **On your computer** (VS Code or another editor, or the command line): create the project with the command below, then open the new folder in your editor and edit `main-lab.typ`.
  ```sh
  typst init @preview/volt-lab-ensea:0.3.0
  ```
- **In an existing project**: import the package, then follow the [example](#example).
  ```typst
  #import "@preview/volt-lab-ensea:0.3.0": *
  ```

## Default Values

| Parameter        | Default Value | Description                                          |
|------------------|---------------|------------------------------------------------------|
| `title`          | `none`        | Title of the lab report                              |
| `authors`        | `none`        | Name(s) of the student(s); a single name can be given alone: `"Jean DUPONT"` |
| `student-info`   | `none`        | Information about the student(s)                     |
| `details`        | `none`        | Objectives of the lab, displayed after "Objectifs :" ("Objectives:" in English) |
| `lang`           | `"fr"`        | Language of the report: `"fr"` or `"en"` (optional)  |

All fields listed above are **mandatory**, except `lang`.

## Example

This example uses every parameter of the template. It relies on the files created by `typst init`, and on a `references.bib` file described in [Bibliography](#bibliography):

```typst no-run
#import "@preview/volt-lab-ensea:0.3.0": *

#show: lab.with(
  // Mandatory parameters
  title: [TP n°~1 : étude d'un filtre RC passe-bas],
  authors: (
    "Jean DUPONT",
    "Marie DUBOIS",
  ),
  student-info: [*Élèves ingénieurs en X#super[e] année* #linebreak()
    Promotion 20XX #linebreak()
    Année 20XX/20XX],
  details: [
    - Calculer la fréquence de coupure d'un filtre RC.
    - Mesurer son gain en fonction de la fréquence.
    - Comparer les mesures à la théorie.
  ],

  // Language of the report: "fr" or "en"
  lang: "fr",
)

= Étude théorique <theorie>

Avec _R_ = 10~kΩ et _C_ = 10~nF, la fréquence de coupure du filtre vaut @horowitz2015art :
#math.equation(
  block: true,
  alt: "f c égale 1 sur 2 pi R C, soit environ 1,59 kilohertz",
  $ f_c = 1 / (2 pi R C) approx "1,59" "kHz" $,
) <coupure>

= Mesures

== Gain du filtre

Le @mesures donne le gain mesuré, et la @courbe le gain théorique.

#figure(
  table(
    columns: 3,
    table.header([Fréquence (Hz)], [Tension de sortie (V)], [Gain (dB)]),
    [100], [1,00], [0,0],
    [1590], [0,71], [-3,0],
    [10000], [0,16], [-15,9],
  ),
  caption: [Mesures pour une tension d'entrée de 1~V],
) <mesures>

#figure(
  image("media/gain.svg", width: 65%, alt: "Gain en fonction de la fréquence : constant, puis décroissant"),
  caption: [Gain théorique du filtre],
) <courbe>

== Calcul du gain

Le @code convertit les tensions en décibels.

#figure(
  ```c
  double gain_db(double v_out, double v_in) {
      return 20 * log10(v_out / v_in);
  }
  ```,
  caption: [Calcul du gain en C],
) <code>

= Conclusion

Le gain mesuré vaut -3~dB à la fréquence calculée dans la @theorie, ce qui confirme l'@coupure.

#figure(ensea-logo(width: 25%), caption: [Logo de l'ENSEA])

// Sources cited in the report, see "Bibliography" below
#bibliography("references.bib")
```

**The report shipped with the template, shown below, is a fictional example:** the people and the measurements are invented. Replace everything with your own content.

<p align="center">
  <img src="./thumbnail/thumbnail-lab-1.png" width="250" alt="Cover page of the fictional lab report" />
  <img src="./thumbnail/thumbnail-lab-2.png" width="250" alt="Page with an equation, a table of measurements, a plot and a code listing" />
</p>

## Bibliography

Put your sources in a `references.bib` file next to the report, cite them with `@key`, and add the bibliography at the end of the report. Its title follows `lang`:

```typst no-run
Le filtre RC est décrit dans @horowitz2015art.

#bibliography("references.bib")
```

with, in `references.bib`:

```bib
@book{horowitz2015art,
  title     = {The Art of Electronics},
  author    = {Horowitz, Paul and Hill, Winfield},
  year      = {2015},
  publisher = {Cambridge University Press},
}
```

## Accessibility

The template produces a tagged PDF that complies with **PDF/UA-1** (accessibility) and **PDF/A-2a** (archiving), on condition that your own content does too. Typst checks part of it when you export (0.15 or later; with Typst 0.14, export one standard at a time, for example `--pdf-standard ua-1`):

```sh
typst compile --pdf-standard a-2a,ua-1 main-lab.typ
```

In the web app: *Export* → *PDF* → *PDF standard*. The export fails with an explanation if a text alternative is missing or a heading level is skipped, but Typst cannot check everything, such as table headers or the language. Checklist for your content:
- Give every image a text alternative: `image("plot.png", alt: "…")`. The ENSEA logo already has one (`ensea-logo()`, overridable with `alt:`).
- Give every equation a text alternative: `#math.equation(block: true, alt: "U equals R times I", $ U = R times I $)`. This also applies to equations within the text: `#math.equation(alt: "R", $R$)`.
- In tables, mark the header row with `table.header(…)`.
- Do not skip heading levels (`=` then `===`).
- Keep `lang` consistent with the language of the report.

## Custom function

The function `ensea-logo(..args)` displays the ENSEA logo shipped with the package. It takes the same arguments as `image()`, so the report needs no copy of the logo.

```typst
#import "@preview/volt-lab-ensea:0.3.0": ensea-logo

#figure(ensea-logo(width: 25%), caption: [Logo de l'ENSEA])
```

## Changelog

See [CHANGELOG.md](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/CHANGELOG.md) (in French).

## Contributions

If you find any issues or have suggestions for improvements, feel free to open an issue or submit a pull request. 

## License

The Typst template is licensed under the [MIT license](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/volt-lab-ensea/v0.2.0/LICENSE.md). This license does not apply to the ENSEA logo (`assets/logo-ENSEA.png`), which remains the property of ENSEA.