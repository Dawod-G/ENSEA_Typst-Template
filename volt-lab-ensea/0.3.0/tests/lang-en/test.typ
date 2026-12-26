// English version of the lab report: every fixed text of the template is translated.
// It is also compiled with --pdf-standard a-2a,ua-1 by the CI.
#import "/lib.typ": *
#import "/lib.typ" as lib

#show: lab.with(
  lang: "en",
  title: [English lab report],
  authors: ("Jane DOE", "John SMITH"),
  student-info: [Engineering student],
  details: [Measure the response of an RC circuit.],
)

#outline()

= Introduction <intro>
#figure(rect(), alt: "An empty rectangle", caption: [A figure])
#math.equation(block: true, alt: "U equals R times I", $ U = R times I $) <ohm>
See @intro and @ohm.

// The text alternative of the logo does not appear in the reference images
#context for logo in query(image).filter(i => "ENSEA" in i.alt) {
  assert.eq(logo.alt, "ENSEA logo")
}
#context assert(query(image).any(i => i.alt == "ENSEA logo"))

// Only the public functions are exported
#assert.eq(dictionary(lib).keys().sorted(), ("ensea-logo", "lab"))
