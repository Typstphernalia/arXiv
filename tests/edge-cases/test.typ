// Things that were broken once.
#import "/src/lib.typ": *

#show: arxiv.with(
  title: [Foo _emph#footnote[A note inside emphasis.]_ Bar],
  authors: (name: "Ada One", note: [A note.]),
  date: none,
  abstract: [Short, with a centered equation. $ E = m c^2 $ The note is number
    1.#footnote[One.]],
)

// Rows of an equation do not touch. The note is number 2.
Text.#footnote[Two.]
$
  x & = 1 / 2 + sum_(i = 1)^n i \
    & = 1 / 3 \
  y & = 2
$

// Blocks in a figure keep their usual distance.
#figure(
  {
    block(fill: luma(90%), inset: 4pt)[One]
    block(fill: luma(90%), inset: 4pt)[Two]
  },
  caption: [Two blocks.],
)
#figure(
  grid(
    columns: 2,
    column-gutter: 1em,
    figure(rect(), caption: [Left.], numbering: none),
    figure(rect(), caption: [Right.], numbering: none),
  ),
  caption: [Two figures in one.],
)
#figure(rect(), caption: [Floats to the top.], placement: top)

#pagebreak()

// The running head has no footnote mark, and the note is number 3.
Text.#footnote[Three.]

// Headings follow the text size.
#[
  #set text(12pt)
  = First
  == Second
  === Third
  ==== Fourth
  Text.
]

// The page number follows the numbering, and a title that needs more than two
// lines is left out of the running head.
#show: arxiv.with(title: lorem(45), date: none)
#set page(numbering: "i")
Text.
