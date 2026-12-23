// One block per author, and every element of the body.
#import "/src/lib.typ": *

#show: arxiv.with(
  title: [On the Coupling of _Markov_ Chains],
  short-title: [Coupling of Chains],
  authors: (
    (
      name: "Josiah S. Carberry",
      affiliation: (
        [Department of Psychoceramics],
        [Cranberry-Lemon University],
      ),
      email: "carberry@example.edu",
      orcid: "0000-0002-1825-0097",
      note: [A note.],
    ),
    (name: "Elias D. Striatum", affiliation: [Mount-Sheikh University]),
  ),
  date: datetime(year: 2026, month: 1, day: 5),
  abstract: lorem(60),
  keywords: ("First", "Second"),
)

= First <sec:first>
#lorem(40)#footnote[The first numbered footnote.]
$ e^(i pi) + 1 = 0 $ <eq:euler>
See @sec:first, @eq:euler, @fig:rect, @tab:rules, @app:proofs and #link("https://typst.app")[a link].

== Second
#lorem(20)

=== Third
#lorem(20)

==== Fourth
#lorem(30)

- One
- Two
  + Nested number
  - Nested bullet
+ One
+ Two
  - Nested bullet

#quote(block: true, lorem(30))

#figure(rect(width: 4cm, height: 1.5cm), caption: [Short caption.]) <fig:rect>
#figure(rect(width: 4cm, height: 1.5cm), caption: lorem(30))
#figure(
  table(
    columns: 3,
    toprule,
    table.cell(colspan: 2)[Part], [Size],
    cmidrule(1, 2),
    [A], [B], [C],
    midrule,
    [1], [2], [3],
    bottomrule,
  ),
  caption: [Rules.],
) <tab:rules>

#heading(numbering: none)[Acknowledgments]
#lorem(10)

#show: appendix
= Proofs <app:proofs>
== Details
#lorem(20)
