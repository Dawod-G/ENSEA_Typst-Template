// English version of the lab report: every fixed text of the template is translated.
// It is also compiled with --pdf-standard a-2a,ua-1 by the CI.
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
#figure(rect(), alt: "An empty rectangle", caption: [A figure])
#math.equation(block: true, alt: "U equals R times I", $ U = R times I $) <ohm>
See @intro and @ohm.
