// CI also compiles this file with `--pdf-standard ua-1`.
#import "/src/lib.typ": *

#show: arxiv.with(
  title: [Accessible#footnote[A note on the title.]],
  authors: (
    (
      name: "Ada One",
      affiliation: "a",
      email: "ada@example.edu",
      orcid: "0000-0002-1825-0097",
      note: [A note.],
    ),
    (name: "Bob Two", affiliation: "a"),
  ),
  affiliations: (a: [First University]),
  date: datetime(year: 2026, month: 1, day: 5),
  abstract: [An abstract.],
  keywords: ("One", "Two"),
  stamp: (id: "2601.01234v1"),
)

= Section
== Subsection
=== Subsubsection
Text.

==== Run-in heading
Text after it.

#math.equation(block: true, alt: "x squared", $x^2$)

#figure(rect(), caption: [A figure.], alt: "An empty rectangle")
#figure(
  table(
    columns: 2,
    toprule,
    table.header[A][B],
    midrule, [1],
    [2], bottomrule,
  ),
  caption: [A table.],
)

#pagebreak()
Text.

#show: appendix
= Appendix
Text.
