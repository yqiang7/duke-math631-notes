#import "@preview/ctheorems:1.1.3": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let scr(it) = text(
  features: ("ss01",),
  box($cal(it)$),
)

#let sf(it) = text(
  $sans(upright(it))$,
)

#let ns = h(-2pt)

// https://designpixie.com/blogs/creative-design-ideas/pastel-color-palettes-with-color-codes
// gelato days |> (fun c -> 0xff - (0xff - c)*3/4)

#let theorem = thmbox("number", "Theorem",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let definition = thmbox("number", "Definition",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let proposition = thmbox("number", "Proposition",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let lemma = thmbox("number", "Lemma",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let corollary = thmbox("number", "Corollary",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let exercise = thmbox("number", "Exercise",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let example = thmbox("number", "Example",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let proof = thmproof("proof", "Proof",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let remark = thmbox("remark", "Remark",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true).with(numbering: none)

#let esssup = math.op($upright("ess") thin upright("sup")$, limits: true)
#let dist = math.op("dist")
#let supp = math.op("supp")
#let vol = math.op("vol")
#let ran = math.op("Ran")
#let re = math.op("Re")
#let im = math.op("Im")
#let Var = math.op("Var")
