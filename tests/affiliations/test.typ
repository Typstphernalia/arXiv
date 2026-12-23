// Shared affiliations, shared notes, a note on the title, subject codes, the
// arXiv stamp, and a title that is too long for one line.
#import "/src/lib.typ": *

#let equal = [Equal contribution.]

#show: arxiv.with(
  title: [A Long Title about Markov Chain Monte Carlo That Needs Two Lines#footnote[Dedicated to nobody.]],
  authors: (
    (
      name: "Ada One",
      affiliation: "a",
      email: "ada@example.edu",
      orcid: "0000-0002-1825-0097",
      note: equal,
    ),
    (
      name: "Bob Two",
      affiliation: ("b", "a"),
      email: "bob@example.edu",
      note: (equal, [Corresponding author.]),
    ),
    (name: "Cyd Three", affiliation: "c"),
    (name: "Dee Four"),
    (name: "Eve Five", affiliation: "c"),
    (name: "Fay Six", affiliation: "b"),
  ),
  affiliations: (
    a: [Department of Statistics, First University],
    b: [Second Institute],
    c: [Third Laboratory],
  ),
  date: [Draft of January 2026],
  abstract: lorem(30),
  keywords: "Only one",
  classification: ("MSC 2020": ("62F15", "65C05"), "ACM": "G.3"),
  notice: [Technical Report],
  paper: "a4",
  stamp: (
    id: "2601.01234v1",
    category: "stat.ML",
    date: datetime(year: 2026, month: 1, day: 5),
  ),
)

= Introduction
The number of this footnote is 1.#footnote[One.]

#pagebreak()

The running head repeats the title without its footnote, and the number of this
footnote is 2.#footnote[Two.]
