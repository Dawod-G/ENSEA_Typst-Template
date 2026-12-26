// Error messages of the template (catch() is provided by tytanic)
#import "/template-lab.typ": *

#let args = (
  title: [Titre],
  authors: "Jean DUPONT",
  student-info: [Élève ingénieur],
  lab-description: [Objectifs du TP],
)
#let check(expected, ..changes) = {
  let message = catch(() => report(..args, ..changes, []))
  assert.ne(message, none, message: "no error, expected: " + expected)
  assert(message.contains(expected), message: message)
}

#assert.eq(catch(() => report(..args, [])), none)
#for name in args.keys() {
  check("The `" + name + "` variable must be defined", ..((name): none))
}
#check("`lang` variable must be either", lang: "de")
