#import "@preview/ctheorems:1.1.3": *
#show: thmrules
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#set page(
  paper: "us-letter",
  numbering: "1",
  margin: 1in,
)

#set text(
  size: 12pt,
)

#show link: set text(fill: blue)
#show link: underline

#set heading(numbering: "1.")
#show heading: set block(below: 0.75em)

#set enum(numbering: "(1)")
#show list: it => context {
  it
  v(par.leading, weak: true)
}
#show enum: it => context {
  it
  v(par.leading, weak: true)
}

#set cite(style: "alphanumeric")

#align(center, text(17pt)[
  *Math 631: Measure and Integration*
])
#align(center, text(14pt)[
  Yongyu Qiang
  
  Last updated: #datetime.today().display()
])

#align(center)[
  #text(weight: "bold", size: 12pt)[Abstract]
]

#pad(x: 2em, top: -0.5em, bottom: 0.5em)[
  #set text(size: 12pt)
  #set par(justify: true, leading: 0.65em)
  
  These are notes roughly based on the course
  Math 631: _Measure and Integration_, taught by
  Alexander Kiselev at Duke University in Fall 2026.
]

#outline()

#pagebreak()
#include("01-abstract-measures.typ")

#pagebreak()
#include("02-lebesgue-measure.typ")

#pagebreak()
#include("03-product-measures.typ")

#pagebreak()
#include("04-lp-hilbert-spaces.typ")

// #pagebreak()
// #include("05-real-complex-measures.typ")

// #pagebreak()
// = Fourier Analysis
//
// == Approximations to the Identity
//
// == Fourier Series
//
// == Fourier Transform
//
// #pagebreak()
// = Probability
