# ENSEA - Typst Lab Template (unofficial)

Unofficial template for lab reports at ENSEA, a French engineering school.

[View this README on GitHub](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-lab-ensea/0.2.1/README.md)

## Usage

Either use this template in the Typst web app:
```typst
#import "@preview/volt-lab-ensea:0.2.1": *
```
or use the command line to initialize a new project based on this template:
```sh
typst init @preview/volt-lab-ensea:0.2.1
```

## Default Values

| Parameter        | Default Value | Description                                          |
|------------------|---------------|------------------------------------------------------|
| `title`          | `none`        | Title of the lab report                              |
| `authors`        | `none`        | Name(s) of the student(s); a single name can be given alone: `"Jean DUPONT"` |
| `student-info`   | `none`        | Information about the student(s)                     |
| `lab-description`| `none`        | Description of the lab objectives                    |
| `lang`           | `"fr"`        | Language of the report: `"fr"` or `"en"` (optional)  |

All fields listed above are **mandatory**, except `lang`.

## Example

```typst
#import "@preview/volt-lab-ensea:0.2.1": *

#show: report.with(
  title: [#lorem(10)],
  authors: (
    "Jean DUPONT",
    "Marie DUBOIS",
  ),
  student-info: [*Élève ingénieur en X#super[e] année* #linebreak()
    Promotion 20XX #linebreak()
    Année 20XX/20XX],
  lab-description: [
    - #lorem(15) #linebreak()
    - #lorem(15) #linebreak()
    - #lorem(15)
  ],
)

= Introduction
#lorem(120)
```

**The report shipped with the template, shown below, is a fictional example:** the people and the measurements are invented. Replace everything with your own content.

<p align="center">
  <img src="./thumbnail/thumbnail-lab-1.png" width="250" alt="Cover page of the fictional lab report" />
  <img src="./thumbnail/thumbnail-lab-2.png" width="250" alt="Page with an equation, a table of measurements, a plot and references" />
</p>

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
#import "@preview/volt-lab-ensea:0.2.1": ensea-logo

#figure(ensea-logo(width: 25%), caption: [Logo de l'ENSEA])
```

## Changelog

See [CHANGELOG.md](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/CHANGELOG.md) (in French).

## Contributions

If you find any issues or have suggestions for improvements, feel free to open an issue or submit a pull request. 

## License

The Typst template is licensed under the [MIT license](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/volt-lab-ensea/v0.2.0/LICENSE.md). This license does not apply to the ENSEA logo (`assets/logo-ENSEA.png`), which remains the property of ENSEA.