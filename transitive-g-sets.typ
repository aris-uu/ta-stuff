#import "@preview/cetz:0.4.2": canvas, draw

#set document(title: "transitive G-sets: a motivated explanation")
#set page(paper: "a4", margin: (x: 2.3cm, y: 2.2cm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true, leading: 0.7em)
#set heading(numbering: "1.")
#show heading: set block(above: 1.6em, below: 0.9em)
#show figure.caption: set text(size: 9.5pt)

#let blue = rgb("#2a6fb0")
#let orange = rgb("#d9822b")
#let green = rgb("#3a8f5c")
#let grey = rgb("#8a8a8a")

#let callout(title, body, color: blue) = block(
  width: 100%, inset: (x: 12pt, y: 9pt), radius: 2pt,
  fill: color.lighten(92%), stroke: (left: 2.5pt + color),
)[#text(weight: "bold", fill: color.darken(15%))[#title] \ #body]

#let Stab = $"Stab"$

// ------------------------------------------------------------------
#align(center)[
  #text(size: 20pt, weight: "bold")[transitive $G$-sets] \
  #v(2pt)
  #text(size: 12pt, style: "italic")[why the word, why the cosets, and why one subgroup tells you everything]
]
#v(6pt)

#callout("the idea in one sentence")[
  a transitive $G$-set is a space in which the symmetries can carry you from any point to any other, so no point is special; and the only thing that can distinguish one such space from another is *how much symmetry is left over when you hold one point still*. that leftover is a subgroup $H$, and the space is $G\/H$.
]

#v(4pt)
_who this is for._ you know what a group action is, and you have seen stabilizers and cosets, but "every transitive $G$-set is $G\/H$" still feels like a trick. the aim here is to make that statement feel *forced*: each definition will appear only after we have run into the problem it solves.

= two kinds of point

take the symmetries of a square, the group $G = D_4$ with eight elements: four rotations and four reflections. let $G$ act on the plane. look at nine special points: the four corners, the four midpoints of the sides, and the center.

#figure(
  canvas(length: 1cm, {
    import draw: *
    let s = 2
    rect((-s, -s), (s, s), stroke: 1pt)
    for p in ((-s, -s), (s, -s), (s, s), (-s, s)) {
      circle(p, radius: 0.13, fill: blue, stroke: none)
    }
    for p in ((0, -s), (s, 0), (0, s), (-s, 0)) {
      circle(p, radius: 0.13, fill: orange, stroke: none)
    }
    circle((0, 0), radius: 0.13, fill: grey, stroke: none)
    content((-s - 0.35, -s - 0.35), $1$)
    content((s + 0.35, -s - 0.35), $2$)
    content((s + 0.35, s + 0.35), $3$)
    content((-s - 0.35, s + 0.35), $4$)
    // a rotation carrying corner 1 to corner 2
    arc((0, 0), start: -130deg, stop: -50deg, radius: 3.3, anchor: "origin",
        mark: (end: ">"), stroke: blue)
    content((0, -3.85), text(fill: blue)[rotate by $90 degree$])
    // a corner and a midpoint
    content((5.4, 1.7), box(width: 3.4cm, align(left)[
      #text(fill: blue)[#sym.circle.filled] corners \
      #text(fill: orange)[#sym.circle.filled] side midpoints \
      #text(fill: grey)[#sym.circle.filled] center
    ]))
  }),
  caption: [the nine special points of a square. a symmetry can carry corner $1$ to corner $2$, but never a corner to a midpoint.],
)

*question.* given two of these points, is there a symmetry that carries one to the other?

- corner to corner: yes. rotate or reflect. corner $1$ to corner $3$ takes a half turn.
- midpoint to midpoint: yes, for the same reason.
- corner to midpoint: never. every symmetry fixes the center and preserves distances, and a corner is farther from the center than a midpoint is.
- the center goes only to itself.

so the nine points fall into three *islands* that no symmetry crosses. say $x tilde y$ if some $g in G$ has $g x = y$. this is an equivalence relation: the identity gives $x tilde x$; if $g x = y$ then $g^(-1) y = x$; and if $g x = y$ and $h y = z$ then $(h g) x = z$. the classes are the *orbits*.

now look at what happens _inside_ one island. on the four corners, the group can take you from any corner to any other. nothing distinguishes corner $1$ from corner $3$ as far as $G$ can tell. the corners form a world in which no point is special.

#callout("a name for this", color: green)[
  an action is *transitive* when it has a single orbit: for all points $x, y$ there is some $g$ with $g x = y$ (and the set is non-empty). each island above, taken on its own, is a transitive $D_4$-set.
]

why is this worth singling out? because every $G$-set is a disjoint union of its orbits, and no symmetry mixes the pieces. so to understand all the ways $G$ can act on anything, it is enough to understand how $G$ acts on a single island. *transitive $G$-sets are the atoms.* the rest of this document is about listing the atoms.

= why is it called "transitive"?

the word is doing two jobs, and it helps to separate them.

*job 1: the relation.* in ordinary mathematics a relation $->$ is _transitive_ if $a -> b$ and $b -> c$ together force $a -> c$. our "can be carried to" relation always has this property, for every action whatsoever, because trips compose:

#figure(
  canvas(length: 1cm, {
    import draw: *
    let node(p, lbl) = {
      circle(p, radius: 0.32, stroke: 0.8pt)
      content(p, lbl)
    }
    node((0, 0), $x$)
    node((4, 0), $y$)
    node((8, 0), $z$)
    line((0.4, 0), (3.6, 0), mark: (end: ">"))
    line((4.4, 0), (7.6, 0), mark: (end: ">"))
    content((2, 0.45), $g$)
    content((6, 0.45), $h$)
    bezier((0.15, -0.38), (7.85, -0.38), (2, -2.6), (6, -2.6),
           mark: (end: ">"), stroke: green)
    content((4, -2.75), text(fill: green)[$h g$: one trip instead of two])
  }),
  caption: [if $g$ carries $x$ to $y$ and $h$ carries $y$ to $z$, then the product $h g$ carries $x$ to $z$. this is exactly why "reachable" is a transitive relation.],
)

*job 2: the verb.* "transitive" comes from the latin _transire_, "to go across". a transitive action is one where the group can *go across* from any point to any other. the opposite word, _intransitive_, describes a set that breaks into islands that cannot be crossed.

how the two jobs fit: the relation "reachable" is reflexive, symmetric and transitive for _every_ action, and that is what makes orbits well defined. the action is called transitive when this relation is as large as it can possibly be, relating every pair of points. in short: *reachability is always a transitive relation; the action is transitive when reachability is everything.*

#callout("a caution", color: orange)[
  this is a mnemonic, not a derivation. the term comes from the theory of permutation groups, where a transitive group is one that can send any letter to any other, and the connection to the word for relations is the shared latin root plus the composition argument above. do not look for a formal reduction of one to the other.
]

= can we list all the atoms?

fix a group $G$. we want to know *every* transitive $G$-set. what is the first guess?

*first attempt (wrong).* "a transitive $G$-set is just $G$ itself."

$G$ does act transitively on itself by left multiplication: to get from $x$ to $y$, use $g = y x^(-1)$. but take $G = S_3$ acting on the three-point set $\{1, 2, 3\}$ by permuting the labels. that action is transitive (any label can be moved to any other) and has $3$ points, not $6$. so $G$ alone is not the answer. but it is _close_ to being the answer, and the failure is instructive: the set $\{1,2,3\}$ looks like $G$ with something collapsed.

*second attempt: pin down a point.* let $X$ be any transitive $G$-set. choose a *basepoint* $x_0 in X$ and consider the map

$ phi.alt : G -> X, quad g |-> g x_0. $

this is surjective, because that is exactly what transitivity says. so every point $y in X$ has at least one *address*: a group element $g$ with $g x_0 = y$. (to reach $y$, start at $x_0$ and apply $g$.)

but addresses are not unique. in $S_3$ acting on $\{1,2,3\}$ with $x_0 = 1$, both the identity and the transposition $(2 med 3)$ leave $1$ where it is. so both are addresses for the point $1$.

*when do two addresses agree?* suppose $g x_0 = g' x_0$. apply $g^(-1)$ to both sides: $x_0 = g^(-1) g' x_0$. so $g^(-1) g'$ fixes $x_0$. conversely, if $g^(-1) g'$ fixes $x_0$ then $g x_0 = g' x_0$. so the redundancy is controlled by one set:

#callout("the leftover symmetry", color: green)[
  the *stabilizer* of the basepoint is $H = G_(x_0) = {h in G : h x_0 = x_0}$. it is a subgroup (the identity fixes $x_0$; products and inverses of things that fix $x_0$ fix $x_0$). and
  $ g x_0 = g' x_0 quad <==> quad g' = g h "for some" h in H. $
  in words: two addresses name the same point exactly when they differ by a symmetry that fixes the basepoint.
]

the set ${g h : h in H}$ has a name, the *left coset* $g H$. so "same point" means "same coset", and we have just found that cosets are not an arbitrary construction: they are precisely the groups of addresses that name the same point.

#figure(
  canvas(length: 1cm, {
    import draw: *
    let rows = (
      (($e$, $(2 med 3)$), $H$, $1$),
      (($(1 med 2)$, $(1 med 2 med 3)$), $(1 med 2) H$, $2$),
      (($(1 med 3)$, $(1 med 3 med 2)$), $(1 med 3) H$, $3$),
    )
    content((0, 4.6), [the six elements of $S_3$])
    content((6, 4.6), [the three points])
    for (i, r) in rows.enumerate() {
      let y = 3 - 3 * i
      rect((-1.7, y - 0.85), (1.7, y + 0.85), radius: 0.25, stroke: 0.8pt + blue,
           fill: blue.lighten(93%))
      content((-0.85, y), r.at(0).at(0))
      content((0.85, y), r.at(0).at(1))
      content((-2.2, y), anchor: "east", r.at(1))
      line((1.85, y), (5.55, y), mark: (end: ">"))
      circle((6, y), radius: 0.35, stroke: 0.8pt)
      content((6, y), r.at(2))
      content((3.7, y + 0.4), text(size: 9pt)[$g |-> g dot 1$])
    }
  }),
  caption: [$S_3$ acting on $\{1,2,3\}$ with basepoint $x_0 = 1$. the stabilizer is $H = \{e, (2 med 3)\}$. the map $g |-> g dot 1$ glues the six group elements into three cosets of two elements each, one coset for each point.],
)

now the picture is complete. *a transitive $G$-set is $G$ with the addresses that name the same point glued together.* the gluing is not arbitrary: it is always "multiply on the right by an element of $H$". and the action of $G$ on the glued set is the obvious one.

= the theorem the picture was asking for

#callout("theorem")[
  let $X$ be a transitive $G$-set, $x_0 in X$, and $H = G_(x_0)$. then
  $ G\/H -> X, quad g H |-> g x_0 $
  is a well-defined bijection, and it respects the action: $G$ acts on $G\/H$ by $g' dot (g H) = (g' g) H$, and the bijection carries this to $g' dot (g x_0)$.
]

_the idea of the proof is the computation we already made._

- *well defined and injective.* $g H = g' H$ #sym.arrow.l.r.double $g^(-1) g' in H$ #sym.arrow.l.r.double $g^(-1) g' x_0 = x_0$ #sym.arrow.l.r.double $g x_0 = g' x_0$.
- *surjective.* this is transitivity.
- *respects the action.* $g' dot (g H) = (g' g) H$ maps to $(g' g) x_0 = g'(g x_0)$.

_(the rule $g' dot (g H) = (g' g) H$ is well defined on cosets because $g' (g h) = (g' g) h$ stays in the coset $(g' g) H$.)_

so, up to relabeling the points, a transitive $G$-set is determined by a subgroup $H$ of $G$. we get a counting formula for free: $|X| = [G : H]$. this is why $S_3$ has transitive sets with $6, 3, 2, 1$ points and none with $4$ or $5$: those would need subgroups of index $4$ or $5$, and none exist.

#callout([what $H$ measures])[
  $H$ is the amount of symmetry that survives when you nail down one point. a bigger $H$ means the point is more symmetric, so fewer distinct points, so a smaller space. $H = {e}$ gives the biggest space, $G$ itself. $H = G$ gives a single point.
]

= one group, many atoms: the cube

the same $G$ can act transitively on many different things. take $G$ to be the $24$ rotations of a cube.

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    align: (left, center, left, center),
    stroke: 0.5pt + grey,
    inset: 6pt,
    table.header([*the set*], [*size*], [*stabilizer $H$ of one of its points*], [*$|H|$*]),
    [faces], [$6$], [rotations about the axis through that face: $C_4$], [$4$],
    [vertices], [$8$], [rotations about the axis through that vertex: $C_3$], [$3$],
    [edges], [$12$], [the half turn about the axis through that edge's midpoint: $C_2$], [$2$],
    [the $4$ body diagonals], [$4$], [rotations that preserve one diagonal: $S_3$], [$6$],
    [the $3$ axes through opposite faces], [$3$], [rotations that preserve one axis: $D_4$], [$8$],
    [the rotations themselves], [$24$], [only the identity], [$1$],
  ),
  caption: [every row satisfies $|X| dot |H| = 24$. the bigger the stabilizer, the smaller the set.],
)

none of this required looking at "which permutations occur". each row is simply a choice of subgroup. and the table makes a point worth saying aloud: you should not think of a transitive set as _a_ set; you should think of it as _a way of seeing_ $G$ _through_ $H$.

= the choice we made: which basepoint?

our construction used a basepoint $x_0$. what if we had picked another point $y_0$? since the action is transitive, $y_0 = k x_0$ for some $k$. what is its stabilizer?

#callout("stabilizers move by conjugation")[
  $ G_(k x_0) = k G_(x_0) k^(-1). $
  to see what fixes $k x_0$, walk back to $x_0$ with $k^(-1)$, do something that fixes $x_0$, and walk forward again.
]

check on the triangle: with $S_3$ acting on $\{1,2,3\}$, the stabilizers of $1, 2, 3$ are $chevron.l (2 med 3) chevron.r$, $chevron.l (1 med 3) chevron.r$, $chevron.l (1 med 2) chevron.r$. three different subgroups, but each is conjugate to the others. one set, three descriptions, depending on where you stand.

this is the same phenomenon as choosing an origin in the plane. the plane does not have an origin; coordinates do. so:

- a transitive set *with a chosen point* corresponds to one subgroup $H$ exactly;
- a transitive set *without* a chosen point corresponds to a *conjugacy class* of subgroups.

that is the complete classification of atoms: *transitive $G$-sets up to isomorphism are in bijection with conjugacy classes of subgroups of $G$.* for $S_3$ the classes are ${e}$, the three transpositions' subgroups (one class), $C_3$, and $S_3$, so there are exactly four atoms, of sizes $6, 3, 2, 1$.

*the special case.* when $H$ is normal, conjugation does nothing, so every point of $G\/H$ has the same stabilizer $H$. then $H$ acts trivially on the whole set, the action really comes from the quotient group $G\/H$, and the set is just that group acting on itself. for $S_3$ and $H = C_3$, the two-point set is $S_3\/C_3$, and the transpositions swap the two points while the $3$-cycles fix both.

= maps between atoms: forgetting information

how are the different atoms of one group related? for example, the $6$ faces of the cube and the $3$ axes through them: there is an obvious map, "forget which end of the axis".

this map has an important property. it respects the symmetries: rotate the cube, then forget the end, or forget the end, then rotate. we get the same answer. call a map $f: X -> Y$ between $G$-sets *equivariant* if $f(g x) = g f(x)$ for all $g, x$.

*what constraints does equivariance impose?* suppose $h$ fixes $x$. then
$ h f(x) = f(h x) = f(x), $
so $h$ also fixes $f(x)$. in symbols: $G_x <= G_(f(x))$. an equivariant map can only send a point to a point that is _at least as symmetric_.

#callout("equivariant maps out of an atom")[
  let $X$ be transitive with basepoint $x_0$, and $Y$ any $G$-set. then an equivariant map $f: X -> Y$ is determined by the single value $f(x_0)$ (because $f(g x_0) = g f(x_0)$ and every point has the form $g x_0$), and a point $y in Y$ occurs as $f(x_0)$ for some $f$ *exactly when* $G_(x_0) <= G_y$.
]

the "if" direction is the same calculation as the theorem: define $f(g x_0) := g y$, and it is well defined because $g x_0 = g' x_0$ means $g' = g h$ with $h in G_(x_0) <= G_y$, so $g' y = g h y = g y$.

consequences:

- there is a natural map $G\/H -> G\/K$, $g H |-> g K$, whenever $H <= K$. bigger stabilizer, smaller space, and the map _forgets_ the difference between points that $K$ cannot tell apart.
- so the atoms of $G$ are ordered by "is a coarsening of", and this order is *exactly* the inclusion order on subgroups (up to conjugacy). the subgroup lattice of $G$ is the lattice of homogeneous spaces of $G$.
- an atom has no proper coarsening other than a single point when $H$ is a _maximal_ subgroup. such actions are called _primitive_.
- in particular the map to a point always exists ($K = G$), and the map from the largest atom $G\/{e}$ to everything else always exists too.

#figure(
  canvas(length: 1cm, {
    import draw: *
    let node(p, name, body) = content(p, name: name,
      box(inset: 7pt, radius: 3pt, stroke: 0.8pt + blue, fill: blue.lighten(94%), body))
    node((0, 5), "top", align(center)[$S_3\/{e}$ \ #text(size: 9pt)[$6$ points]])
    node((-3.4, 2.5), "c3", align(center)[$S_3\/C_3$ \ #text(size: 9pt)[$2$ points]])
    node((3.4, 2.5), "c2", align(center)[$S_3\/C_2$ \ #text(size: 9pt)[$3$ points]])
    node((0, 0), "bot", align(center)[$S_3\/S_3$ \ #text(size: 9pt)[$1$ point]])
    for (a, b) in (("top", "c3"), ("top", "c2"), ("c3", "bot"), ("c2", "bot")) {
      line(a + ".south", b + ".north", mark: (end: ">"), stroke: 0.8pt)
    }
    content((-2.4, 3.9), text(size: 9pt, fill: grey)[forget])
    content((2.4, 3.9), text(size: 9pt, fill: grey)[forget])
  }),
  caption: [the four atoms of $S_3$. an arrow $G\/H -> G\/K$ exists exactly when $H$ is contained in a conjugate of $K$. the subgroup lattice ${e} < C_2, C_3 < S_3$ has been turned into a diagram of spaces.],
)

= the extreme case, and cayley

the largest atom is $G\/{e} = G$ itself with left multiplication. here the stabilizer of every point is trivial, so each point has a _unique_ address: no gluing at all. this is called the *free* (or _regular_) transitive $G$-set. every other atom is a coarsening of it, since ${e} <= H$ for every $H$.

this explains cayley's theorem in one line: the action of $G$ on itself is free, and a free action is faithful (an element that fixes every point fixes in particular a point with trivial stabilizer, so it is the identity). therefore $G -> "Sym"(G)$ is injective.

it also explains why Cayley's embedding is not always efficient. the action on $G\/H$ is faithful exactly when no non-trivial normal subgroup of $G$ sits inside $H$. you do not need $H = {e}$, only that the *core* $inter.big_k k H k^(-1)$ is trivial. for $S_3$, $H = C_2$ works, giving $S_3 -> S_3$ instead of $S_3 -> S_6$.

= what to take away

#callout("the dictionary")[
  #table(
    columns: (auto, 1fr),
    stroke: none, inset: (x: 4pt, y: 4pt),
    [*transitive*], [one orbit. the group can go across between any two points.],
    [*stabilizer $G_x$*], [the symmetry left over when $x$ is held still.],
    [*address of $y$*], [a $g$ with $g x_0 = y$. unique up to $g |-> g h$, $h in G_(x_0)$.],
    [*$X tilde.equiv G\/H$*], [choosing a basepoint and recording its stabilizer.],
    [*change of basepoint*], [conjugate $H$.],
    [*normal $H$*], [the basepoint does not matter; $G\/H$ is a group.],
    [*equivariant map*], [a symmetry-respecting map; can only forget, never invent.],
    [*$H <= K$*], [$G\/H$ maps onto $G\/K$.],
    [*free*], [trivial stabilizers; the largest atom, $G$ itself.],
  )
]

the original sentence, now unpacked: _a transitive $G$-set is a space in which the symmetries can carry you from any point to any other; the only thing that distinguishes two such spaces is the leftover symmetry $H$ at a point, and the space is $G\/H$._ changing the point conjugates $H$; passing to a bigger $H$ coarsens the space.

== common mistakes

- *"transitive means one big cycle."* that picture fits cyclic groups. $S_3$ on $\{1,2,3\}$ is transitive, yet the transposition $(1 med 2)$ fixes the point $3$. transitivity is a property of the group _as a whole_, not of any one element.
- *"all points have the same stabilizer."* only if $H$ is normal. in general only the conjugacy class is intrinsic.
- *"$G\/H$ is a group."* only if $H$ is normal. otherwise it is just a set of cosets with a $G$-action.
- *"an equivariant map between atoms is an isomorphism."* it is a coarsening unless the stabilizers match.

== check yourself

try to answer by thinking about subgroups, not by listing permutations.

+ how many transitive $S_4$-sets are there up to isomorphism? (count conjugacy classes of subgroups of $S_4$.) which have $4$, $3$, $2$ points?
+ is there an equivariant map from the $8$ vertices of the cube to the $6$ faces? to the $4$ body diagonals?
+ why does $ZZ$ have infinitely many non-isomorphic finite atoms but exactly one infinite atom?
+ $D_4$ acts on the four corners of a square. is the action faithful? what is the stabilizer of a corner, and what is its core?

#v(0.4cm)
#block(inset: 10pt, stroke: 0.5pt + grey, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[
    *answers.* (1) $11$, since $S_4$ has $11$ conjugacy classes of subgroups; the $4$-point set is $S_4\/S_3$, the $3$-point set is $S_4\/D_4$, and the $2$-point set is $S_4\/A_4$. (2) vertices to faces: no, because the vertex stabilizer $C_3$ has order $3$, and a face stabilizer has order $4$, so $C_3$ cannot sit inside it. vertices to diagonals: yes, since $C_3 <= S_3$ (the rotation about the diagonal through that vertex). (3) the atoms of $ZZ$ are $ZZ\/n ZZ$ for $n >= 1$ (finite, $n$ points) and $ZZ\/0 = ZZ$ (infinite), one for each subgroup $n ZZ$. (4) faithful: yes, since the action on four corners already determines the symmetry. the stabilizer is the order-$2$ subgroup generated by the reflection through the diagonal through that corner; its conjugates are the reflections through the two diagonals, and their intersection is trivial, so the core is trivial.
  ]
]
