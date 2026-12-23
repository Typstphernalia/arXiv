// No argument is required, and `none` removes each default.
#import "/src/lib.typ": *

#[
  #show: arxiv
  Text.
]

#show: arxiv.with(
  title: "A string",
  authors: (name: "One Author"),
  date: none,
  notice: none,
  link-color: none,
)
= Section
#link("https://typst.app")[Not colored.]
#pagebreak()
Text.
