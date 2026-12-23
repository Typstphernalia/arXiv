// ORCID iDs are checked, and mistakes in the arguments are reported.
#import "/src/orcid.typ": check-digit, parse-orcid
#import "/src/front-matter.typ": author-list, normalize-authors
#import "/src/article.typ": stamp-content, without-footnotes
#import "/src/checks.typ": expect
#import "/src/tables.typ": cmidrule

#assert.eq(parse-orcid("0000-0002-1825-0097"), "0000-0002-1825-0097")
#assert.eq(
  parse-orcid("https://orcid.org/0000-0002-1694-233X"),
  "0000-0002-1694-233X",
)
#assert.eq(parse-orcid("orcid.org/0000-0002-1694-233X/"), "0000-0002-1694-233X")
#assert.eq(parse-orcid("0000-0002-1694-233x"), "0000-0002-1694-233X")
#assert.eq(check-digit("000000021694233"), "X")

#let fails(f, expected) = {
  let message = catch(f)
  assert(message != none, message: "did not fail, expected: " + expected)
  assert(expected in message, message: "unexpected message: " + message)
}

#fails(() => parse-orcid("0000-0002-1825-0098"), "check digit")
#fails(() => parse-orcid("0000-0002-1825"), "is not an ORCID iD")
#fails(() => parse-orcid(97), "must be a string")
#fails(
  () => normalize-authors(((name: "A", mail: "x"),)),
  "unknown key `mail` for author A",
)
#fails(() => normalize-authors((affiliation: "x")), "string `name`")
#fails(
  () => author-list(normalize-authors((name: "A", affiliation: "x")), (a: [A])),
  "unknown affiliation \"x\"",
)
#fails(
  () => author-list(normalize-authors((name: "A", affiliation: "a")), (
    a: [A],
    b: [B],
  )),
  "no author has the affiliation `b`",
)
#fails(() => stamp-content("2601.01234"), "must be a dictionary with an `id`")
#fails(() => stamp-content((id: "2601.01234", cat: "x")), "unknown key `cat`")
#fails(
  () => stamp-content((id: 2601.01234)),
  "`stamp.id` must be str, got 2601.01234",
)
#fails(
  () => normalize-authors((name: "A", email: [x])),
  "`email` must be str or none",
)
#fails(() => author-list((), (a: [A])), "no author has the affiliation `a`")
#fails(
  () => expect("date", 2026, auto, datetime),
  "`date` must be auto or datetime, got 2026",
)
#fails(() => cmidrule(0, 1), "counted from 1")

// `none` and `auto` only pass where they are listed.
#expect("x", none, str, none)
#expect("x", auto, str, auto)
#fails(() => expect("x", none, str, auto), "got none")

// Footnotes are found at any depth, and other content is kept as it is.
#let link-to = link.with("https://typst.app")
#assert.eq(without-footnotes([A _b#footnote[c]_ d]), [A _b_ d])
#assert.eq(without-footnotes(link-to[A#footnote[b]]), link-to[A])
#assert.eq(without-footnotes([A _b_ $c$]), [A _b_ $c$])
