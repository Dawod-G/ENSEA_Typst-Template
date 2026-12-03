// English version of the lab report: every fixed text of the template is translated
#import "/template-lab.typ": *

#show: report.with(
  lang: "en",
  title: [English lab report],
  authors: ("Jane DOE", "John SMITH"),
  student-info: [Engineering student],
  lab-description: [Measure the response of an RC circuit.],
)

#outline()

= Introduction <intro>
#figure(rect(), caption: [A figure])
$ U = R times I $ <ohm>
See @intro and @ohm.
