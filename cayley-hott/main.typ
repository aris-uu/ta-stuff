#import "lib.typ": *

#set document(title: "Cayley's theorem in univalent mathematics: a guided discovery")
#set page(paper: "a4", margin: (x: 2.3cm, y: 2.2cm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true, leading: 0.7em)
#set heading(numbering: none)
#show heading.where(level: 1): set block(above: 2.2em, below: 1em)
#show heading.where(level: 2): set block(above: 1.8em, below: 0.9em)

#show figure.where(kind: "problem"): it => align(left, block(
  width: 100%, breakable: true, above: 1.5em, below: 1em,
  inset: (left: 9pt), stroke: (left: 1.2pt + grey),
)[
  #block(sticky: true, below: 4pt)[#text(weight: "bold")[Problem #it.counter.display(it.numbering)#if it.caption != none [ #sym.dash.en #it.caption.body]]]
  #it.body
])

#align(center)[
  #text(size: 21pt, weight: "bold")[cayley's theorem in univalent mathematics] \
  #v(3pt)
  #text(size: 13pt, style: "italic")[a guided discovery through chapters 4 and 5 of _symmetry_]
]
#v(8pt)

#include "part0.typ"
#include "part1.typ"
#include "part2.typ"
#include "part3.typ"
#include "part4.typ"
#include "part5.typ"
#include "part6.typ"
#include "closing.typ"
#include "hints.typ"
