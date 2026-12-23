// ORCID iDs are checked, and mistakes in the arguments are reported.
#import "/src/orcid.typ": check-digit, parse-orcid
#import "/src/front-matter.typ": author-list, normalize-authors
#import "/src/article.typ": stamp-content

#assert.eq(parse-orcid("0000-0002-1825-0097"), "0000-0002-1825-0097")
#assert.eq(
  parse-orcid("https://orcid.org/0000-0002-1694-233X"),
  "0000-0002-1694-233X",
)
#assert.eq(parse-orcid("orcid.org/0000-0002-1694-233X/"), "0000-0002-1694-233X")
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
