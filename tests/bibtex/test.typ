// `bibtex` adds the address to entries that would lose it, and only to those.
#import "/src/lib.typ": *
#import "/src/bibtex.typ": fix-entries

#show: arxiv.with(date: none)

// The same authors before and after somebody else, who must keep their name.
@old-arxiv-export @Maldacena:1997re
#cite(label("DBLP:journals/corr/KingmaB14"))

#bibliography(bibtex("refs.bib"), full: true)

#let source = read("refs.bib")
#let result = fix-entries(source)
#assert.eq(result.split("\n").len(), source.split("\n").len())
#assert.eq(result.matches("url = {").len(), 4)
#for url in (
  "arxiv-export, url = {https://arxiv.org/abs/1412.6980},",
  "KingmaB14, url = {https://arxiv.org/abs/1412.6980},",
  "1997re, url = {https://arxiv.org/abs/hep-th/9711200},",
  "one-line, url = {https://arxiv.org/abs/2001.00002v3},",
  "url={https://example.org/a_b}, note",
  "url={https://example.org}, year=2024",
) { assert(url in result, message: url) }

#assert("\\url" not in result)

// Nothing to do: empty files, Hayagriva files, and what has been done already.
#assert.eq(fix-entries(""), "")
#assert.eq(fix-entries("key:\n  type: misc\n"), "key:\n  type: misc\n")
#assert.eq(fix-entries(result), result)
#assert.eq(bibtex(bytes(source)), bibtex("refs.bib"))
