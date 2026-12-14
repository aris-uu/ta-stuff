// ---------- colours ----------
#let blue = rgb("#2a6fb0")
#let grey = rgb("#8a8a8a")
#let green = rgb("#3a8f5c")
#let orange = rgb("#d9822b")

// ---------- notation ----------
#let sh = math.sans("sh")
#let refl = math.sans("refl")
#let Set = math.sans("Set")
#let Prop = math.sans("Prop")
#let Grp = math.sans("Group")
#let Torsor = math.sans("Torsor")
#let Sub = math.sans("Sub")
#let Mono = math.sans("Mono")
#let Hom = math.sans("Hom")
#let Aut = math.sans("Aut")
#let Tot = math.sans("Tot")
#let fib = math.sans("fib")
#let trp = math.sans("trp")
#let ap = math.sans("ap")
#let ev = math.sans("ev")
#let Fin = math.sans("Fin")
#let isProp = math.sans("isProp")
#let isSet = math.sans("isSet")
#let isGrpd = math.sans("isGrpd")
#let isConn = math.sans("isConn")
#let isMono = math.sans("isMono")
#let isTrans = math.sans("isTrans")
#let isFree = math.sans("isFree")
#let isContr = math.sans("isContr")
#let GSet = math.sans("G-Set")
#let Ad = math.sans("Ad")
#let inl = math.sans("inl")
#let inr = math.sans("inr")
#let ua = math.sans("ua")
#let happly = math.sans("happly")
#let funext = math.sans("funext")
#let idtoeqv = math.sans("idtoeqv")
#let im = math.sans("im")
#let BG = math.italic("BG")
#let BH = math.italic("BH")
#let BK = math.italic("BK")
#let UG = math.italic("UG")
#let UH = math.italic("UH")
#let UK = math.italic("UK")
#let loop = math.italic("loop")
#let base = math.italic("base")
#let tt = math.sans("tt")

// ---------- boxes ----------
#let callout(title, body, color: blue) = block(
  width: 100%, inset: (x: 12pt, y: 9pt), radius: 2pt, breakable: true,
  fill: color.lighten(93%), stroke: (left: 2.5pt + color),
)[#text(weight: "bold", fill: color.darken(15%))[#title] \ #body]

#let fact(title: [fact], body) = callout(title, body, color: green)
#let definition(title: [definition], body) = callout(title, body, color: blue)
#let recall(title: [recall], body) = callout(title, body, color: grey)
#let remark(title: [remark], body) = callout(title, body, color: orange)

// ---------- problems and hints ----------
#let problem(title: none, body) = figure(
  kind: "problem", supplement: [Problem], numbering: "1",
  caption: if title == none { none } else { title }, body)

#let hint(lbl) = text(size: 9.5pt, fill: blue)[#sym.triangle.filled.r #link(lbl)[hint (appendix)]]

#let hintfor(lbl, body) = block(
  width: 100%, inset: (x: 10pt, y: 6pt), radius: 2pt, breakable: true,
  fill: luma(247), stroke: (left: 1.5pt + blue),
)[#text(size: 10pt)[*Hint for #ref(lbl).* #body]]
#let pr = math.sans("pr")
#let id = math.sans("id")
#let St = math.sans("St")
