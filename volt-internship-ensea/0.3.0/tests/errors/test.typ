// Error messages of the template (catch() is provided by tytanic)
#import "/template-internship.typ": *

#let args = (
  company-logo: [Logo],
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  title: [Titre],
  details: [Détails du stage],
)
#let check(expected, ..changes) = {
  let message = catch(() => internship(..args, ..changes, []))
  assert.ne(message, none, message: "no error, expected: " + expected)
  assert(message.contains(expected), message: message)
}

#assert.eq(catch(() => internship(..args, [])), none)
#for name in args.keys() {
  check("The `" + name + "` variable must be defined", ..((name): none))
}
#check("not a path", company-logo: "media/logo.png")
#check("not its path", glossary: "glossary.yaml")
#check("`lang` variable must be either", lang: "de")
#assert(
  catch(() => abstract-block(lang: "de")[]).contains(
    "`lang` variable must be either",
  ),
)
