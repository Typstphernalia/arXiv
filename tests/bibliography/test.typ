// The bundled citation style, with one entry of each common type.
#import "/src/lib.typ": *

#show: arxiv.with(date: none)

One @k, two @c @g, three or more authors @d, a page @g[p.~5].

#cite(<k>, form: "prose") in a sentence.

#bibliography("refs.bib", full: true)
