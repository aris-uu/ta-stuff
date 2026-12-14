#set document(title: "solutions manual, parts 1 to 3: group actions and cayley's theorem")
#set page(paper: "a4", margin: (x: 2.3cm, y: 2.2cm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true, leading: 0.7em)
#set heading(numbering: none)
#show heading.where(level: 1): set block(above: 2em, below: 1em)
#show heading.where(level: 2): set block(above: 1.6em, below: 0.7em)
#show heading.where(level: 2): set text(size: 11.5pt)

#let blue = rgb("#2a6fb0")
#let grey = rgb("#8a8a8a")

#let qed = [#h(1fr) $square$]
#let Sym = math.op("Sym")
#let ev = math.op("ev")

#let box-note(title, body) = block(
  width: 100%, inset: (x: 12pt, y: 9pt), radius: 2pt,
  fill: blue.lighten(93%), stroke: (left: 2.5pt + blue),
)[#text(weight: "bold", fill: blue.darken(15%))[#title] \ #body]

// restatement of the problem, in a quiet box
#let stmt(body) = block(
  width: 100%, inset: (x: 10pt, y: 6pt), radius: 2pt,
  fill: luma(247), stroke: (left: 1.5pt + grey),
)[#text(size: 10pt)[#body]]

#let problem(n, body) = [
  == Problem #n
  #stmt(body)
]

// ------------------------------------------------------------------
#align(center)[
  #text(size: 20pt, weight: "bold")[solutions manual] \
  #v(2pt)
  #text(size: 12pt, style: "italic")[group actions and cayley's theorem: a guided discovery \ parts 1 to 3 (problems 1 to 26)]
]
#v(8pt)

= how to read this manual

each solution restates the problem in a grey box, then gives a complete argument. a few problems ask for open-ended observations (for example "what do you notice?"); the answer given is the observation, together with a proof that it holds. where a problem leaves a choice (an example to find), one valid choice is given and verified; others work equally well.

*conventions, as in the problem set.* $G$ is a group with identity $e$. $Sym(X)$ is the group of bijections of $X$, with $(sigma tau)(x) = sigma(tau(x))$, so permutations compose right to left. in cycle notation $(1 med 2 med 3)$ means $1 |-> 2 |-> 3 |-> 1$. all actions are left actions, and $g x$ abbreviates $g dot x$ after Problem 5.

*two elementary facts used repeatedly.*

#box-note("fact C (cosets)")[
  for $H <= G$ and $g, h in G$: $g H = h H$ if and only if $g^(-1) h in H$. _proof._ if $g H = h H$ then $h = h e in h H = g H$, so $h = g h_0$ with $h_0 in H$ and $g^(-1) h = h_0 in H$. conversely if $g^(-1) h = h_0 in H$ then $h H = g h_0 H = g H$, because $h_0 H = H$. #qed
]

#v(4pt)
#box-note("fact R (relabeling cycles)")[
  for $sigma, c in S_n$ with $c = (a_1 med a_2 med dots med a_k)$ a cycle, $sigma c sigma^(-1) = (sigma(a_1) med sigma(a_2) med dots med sigma(a_k))$. _proof._ for each $i$, $sigma c sigma^(-1) (sigma(a_i)) = sigma(c(a_i)) = sigma(a_(i+1))$ (indices mod $k$), and a point outside $\{sigma(a_i)\}$ has the form $sigma(b)$ with $b$ outside $\{a_i\}$, so $c$ fixes $b$ and $sigma c sigma^(-1)$ fixes $sigma(b)$. #qed
]

= Part 1. what is an action?

#problem(1)[
  decide whether (A) $e dot x = x$ and (B) $g dot (h dot x) = (g h) dot x$ hold, for the eight maps (a) to (h).
]

*(a)* $S_n$ on $\{1, dots, n\}$, $sigma dot x = sigma(x)$. (A): the identity permutation fixes every point. (B): $sigma dot (tau dot x) = sigma(tau(x)) = (sigma tau)(x)$ by the definition of composition in $S_n$. *both hold.*

*(b)* $ZZ$ on $ZZ$, $n dot x = x + n$. the identity of $(ZZ, +)$ is $0$. (A): $0 dot x = x + 0 = x$. (B): $n dot (m dot x) = (x + m) + n = x + (n + m) = (n + m) dot x$, where the group product of $n$ and $m$ is $n + m$. *both hold.*

*(c)* $n dot x = n x$. the identity of $(ZZ, +)$ is $0$, and $0 dot 1 = 0 != 1$, so (A) fails. also (B) fails: $1 dot (1 dot 1) = 1$ but $(1 + 1) dot 1 = 2$. *neither holds.* (so this is not an action.)

*(d)* $g dot x = g x$ on $X = G$. (A): $e x = x$. (B): $g (h x) = (g h) x$ by associativity. *both hold.*

*(e)* $g dot x = x g$. (A): $x e = x$ holds for every $G$. (B): $g dot (h dot x) = g dot (x h) = (x h) g = x h g$, while $(g h) dot x = x g h$. so (B) holds for all $x$ if and only if $x h g = x g h$ for all $x, g, h$, i.e. (cancel $x$) if and only if $h g = g h$ for all $g, h$. *(A) always holds; (B) holds exactly when $G$ is abelian.*

*(f)* $g dot x = x g^(-1)$. (A): $x e^(-1) = x$. (B): $g dot (h dot x) = (x h^(-1)) g^(-1) = x (h^(-1) g^(-1)) = x (g h)^(-1) = (g h) dot x$. *both hold, for every $G$.*

*(g)* $g dot x = g x g^(-1)$. (A): $e x e^(-1) = x$. (B): $g dot (h dot x) = g (h x h^(-1)) g^(-1) = (g h) x (g h)^(-1) = (g h) dot x$. *both hold.*

*(h)* $g dot x = x$ on an arbitrary set. (A) and (B) are $x = x$. *both hold.* #qed

#problem(2)[
  if $dot$ satisfies (A) and (B), then $lambda_g (x) = g dot x$ is a bijection of $X$ with $lambda_g^(-1) = lambda_(g^(-1))$.
]

by (B), $lambda_g compose lambda_h = lambda_(g h)$ for all $g, h$ (evaluate both sides at $x$: $g dot (h dot x) = (g h) dot x$). by (A), $lambda_e = id_X$. therefore
$ lambda_g compose lambda_(g^(-1)) = lambda_(g g^(-1)) = lambda_e = id_X, quad lambda_(g^(-1)) compose lambda_g = lambda_(g^(-1) g) = lambda_e = id_X. $
so $lambda_g$ has a two-sided inverse, namely $lambda_(g^(-1))$. a function with a two-sided inverse is a bijection. #qed

#problem(3)[
  $g |-> lambda_g$ is a homomorphism $G -> Sym(X)$.
]

by Problem 2 each $lambda_g in Sym(X)$. the identity $lambda_g compose lambda_h = lambda_(g h)$ shown there says exactly $lambda_g lambda_h = lambda_(g h)$ in $Sym(X)$, where the product in $Sym(X)$ is composition. so the map preserves products, hence is a group homomorphism. #qed

#problem(4)[
  for a homomorphism $phi: G -> Sym(X)$, $g dot x := phi(g)(x)$ satisfies (A) and (B).
]

(A): a homomorphism sends the identity to the identity, so $e dot x = phi(e)(x) = id_X (x) = x$. (B): $g dot (h dot x) = phi(g)(phi(h)(x)) = (phi(g) phi(h))(x) = phi(g h)(x) = (g h) dot x$, using that $phi$ is a homomorphism and the product in $Sym(X)$ is composition. #qed

#problem(5)[
  the constructions of Problems 3 and 4 are mutually inverse.
]

let $cal(A)$ be the set of maps $G times X -> X$ satisfying (A) and (B). define $Phi: cal(A) -> "Hom"(G, Sym(X))$ by $Phi(dot) = (g |-> lambda_g)$ (Problem 3) and $Psi: "Hom"(G, Sym(X)) -> cal(A)$ by $Psi(phi)(g, x) = phi(g)(x)$ (Problem 4).

- $Psi(Phi(dot))$ sends $(g, x)$ to $Phi(dot)(g)(x) = lambda_g (x) = g dot x$. so $Psi compose Phi = id$.
- $Phi(Psi(phi))$ sends $g$ to the permutation $x |-> Psi(phi)(g, x) = phi(g)(x)$, which is $phi(g)$. so $Phi compose Psi = id$.

hence $Phi$ is a bijection with inverse $Psi$. #qed

#problem(6)[
  actions of $ZZ$ on $X$ correspond to single permutations $sigma in Sym(X)$. what does $n dot x$ look like?
]

*claim.* for any group $H$ and $h in H$ there is exactly one homomorphism $phi: ZZ -> H$ with $phi(1) = h$, namely $phi(n) = h^n$.

_existence._ define $phi(n) = h^n$, with $h^(-m) := (h^(-1))^m$ for $m > 0$ and $h^0 = e$. the exponent law $h^(m+n) = h^m h^n$ holds for all integers $m, n$ (standard), so $phi(m + n) = phi(m) phi(n)$, and $phi(1) = h$.

_uniqueness._ let $phi$ be any homomorphism with $phi(1) = h$. then $phi(0) = e = h^0$. for $n >= 1$, induction gives $phi(n) = phi(n - 1) phi(1) = h^(n-1) h = h^n$. for $n < 0$, $phi(n) = phi(-n)^(-1) = (h^(-n))^(-1) = h^n$. #qed (claim)

so the map $"Hom"(ZZ, H) -> H$, $phi |-> phi(1)$, is a bijection. take $H = Sym(X)$ and combine with Problem 5: actions of $ZZ$ on $X$ $<->$ $"Hom"(ZZ, Sym(X))$ $<->$ $Sym(X)$. every permutation $sigma$ occurs (surjectivity), and different permutations give different actions (injectivity). the action corresponding to $sigma$ is
$ n dot x = sigma^n (x), $
where $sigma^n$ is the $n$-th power in $Sym(X)$ ($sigma^(-m) = (sigma^(-1))^m$). #qed

#problem(7)[
  actions of $ZZ \/ n ZZ$ on $X$ correspond to $sigma in Sym(X)$ with $sigma^n = id_X$.
]

let $q: ZZ -> ZZ\/n ZZ$ be the quotient map and $H$ any group. we show that $psi |-> psi compose q$ is a bijection from $"Hom"(ZZ\/n ZZ, H)$ onto $\{chi in "Hom"(ZZ, H) : chi(n) = e\}$.

- _well defined into that set._ $psi compose q$ is a homomorphism, and $(psi compose q)(n) = psi([0]) = e$.
- _injective._ $q$ is surjective, so $psi$ is determined by $psi compose q$.
- _surjective._ let $chi$ be a homomorphism $ZZ -> H$ with $chi(n) = e$. then $chi(k n) = chi(n)^k = e$ for all $k in ZZ$, so $n ZZ subset.eq ker chi$. define $psi([m]) := chi(m)$. this is well defined: if $[m] = [m']$ then $m - m' in n ZZ subset.eq ker chi$, so $chi(m) = chi(m')$. it is a homomorphism because $chi$ is, and $psi compose q = chi$.

by Problem 6, $chi |-> chi(1)$ is a bijection $"Hom"(ZZ, H) -> H$, and $chi(n) = chi(1)^n$. therefore $\{chi : chi(n) = e\}$ corresponds to $\{h in H : h^n = e\}$. taking $H = Sym(X)$ and using Problem 5, actions of $ZZ\/n ZZ$ on $X$ correspond to $\{sigma in Sym(X) : sigma^n = id_X\}$, with $[m] dot x = sigma^m (x)$ (well defined because $sigma^n = id$). #qed

#problem(8)[
  the kernel of the action, faithfulness, and which actions of Problem 1 are faithful.
]

*(a)* let $lambda: G -> Sym(X)$ be the homomorphism of Problem 3. then $g in ker lambda$ iff $lambda_g = id_X$ iff $g x = x$ for all $x in X$ iff $g in K$. so $K = ker lambda$, which is a normal subgroup of $G$ as the kernel of a homomorphism.

*(b)* a homomorphism is injective iff its kernel is trivial. so the action is faithful ($K = \{e\}$) iff $lambda$ is injective.

*(c)* among the maps of Problem 1, (c) is not an action, and (e) is an action only when $G$ is abelian. for each action:

- (a) $S_n$ on $\{1, dots, n\}$: $K = \{sigma : sigma(x) = x " for all " x\} = \{id\}$. *faithful.*
- (b) $ZZ$ on $ZZ$: $n dot 0 = n$, so $n in K$ forces $n = 0$. *faithful.*
- (d) $G$ on $G$ by left multiplication: $g dot e = g$, so $g in K$ forces $g = e$. *faithful.*
- (e) ($G$ abelian) $g dot e = g$, so $g in K$ forces $g = e$. *faithful.*
- (f) $g dot e = g^(-1)$, so $g in K$ forces $g = e$. *faithful.*
- (g) conjugation: $K = \{g : g x g^(-1) = x " for all " x\} = Z(G)$, the center. *faithful iff $Z(G) = \{e\}$.*
- (h) trivial action: $K = G$. *faithful iff $G = \{e\}$.* #qed

#problem(9)[
  functions $Y^X$ when $G$ acts on $X$.
]

*(a)* take $(g dot f)(x) := f(g x)$, $G = S_3$, $X = Y = \{1, 2, 3\}$. then $(g dot (h dot f))(x) = (h dot f)(g x) = f(h g x)$, whereas $((g h) dot f)(x) = f(g h x)$. so (B) fails whenever $h g x != g h x$ and $f$ separates these two points. explicitly: $g = (1 med 2)$, $h = (2 med 3)$, $f = id$ (the function $f(x) = x$), $x = 1$. then $g(1) = 2$, $h(2) = 3$, so $(h g)(1) = 3$, while $h(1) = 1$, $g(1) = 2$, so $(g h)(1) = 2$. therefore
$ (g dot (h dot f))(1) = f(3) = 3 != 2 = f(2) = ((g h) dot f)(1). $
so $g dot (h dot f) != (g h) dot f$ and (B) fails.

*(b)* take $(g dot f)(x) := f(g^(-1) x)$. this defines a map $G times Y^X -> Y^X$. (A): $(e dot f)(x) = f(e^(-1) x) = f(x)$. (B): for all $x$,
$ (g dot (h dot f))(x) = (h dot f)(g^(-1) x) = f(h^(-1) (g^(-1) x)) = f((h^(-1) g^(-1)) x) = f((g h)^(-1) x) = ((g h) dot f)(x), $
using (B) for the action on $X$. so this is an action. #qed

#problem(10)[
  the action on subsets and on $k$-subsets.
]

define $g dot A = \{g a : a in A\}$ for $A subset.eq X$.

(A): $e dot A = \{e a : a in A\} = A$. (B): $g dot (h dot A) = \{g b : b in h dot A\} = \{g (h a) : a in A\} = \{(g h) a : a in A\} = (g h) dot A$. so this is an action on $cal(P)(X)$.

for the restriction: by Problem 2, $lambda_g$ is injective, so $lambda_g$ maps $A$ bijectively onto $g dot A$, hence $|g dot A| = |A|$. so the set of $k$-element subsets is closed under the action. the restriction of an action to a subset closed under it satisfies (A) and (B) because they are statements about elements of that subset. (the argument works verbatim for subsets of any cardinality $k$.) #qed

= Part 2. orbits and stabilizers

#problem(11)[
  $x tilde y$ iff $g x = y$ for some $g$, is an equivalence relation.
]

_reflexive:_ $e x = x$. _symmetric:_ if $g x = y$ then $g^(-1) y = g^(-1) (g x) = (g^(-1) g) x = e x = x$. _transitive:_ if $g x = y$ and $h y = z$ then $(h g) x = h (g x) = h y = z$. #qed

#problem(12)[
  find the orbits.
]

*(a)* $ZZ$ on $ZZ$ by $n dot x = x + n$. for any $x, y$, $n = y - x$ gives $n dot x = y$. so there is *one orbit*, namely $ZZ$.

*(b)* $ZZ$ on $ZZ\/6ZZ$ by $n dot [x] = [x + n]$. for $[x], [y]$, $n = y - x$ gives $[y]$. *one orbit*, namely all of $ZZ\/6ZZ$.

*(c)* $ZZ$ acting through $sigma = (1 med 2 med 3)(4 med 5)$, so $n dot x = sigma^n (x)$. the set $\{1, 2, 3\}$ is invariant under $sigma$ and $sigma^(-1)$, hence under every $sigma^n$; on it $sigma$ acts as the 3-cycle $(1 med 2 med 3)$, so $sigma^0 (1), sigma^1 (1), sigma^2 (1) = 1, 2, 3$. thus the orbit of $1$ is $\{1, 2, 3\}$ (and contains $2, 3$). likewise $\{4, 5\}$ is invariant and $sigma$ swaps $4, 5$. *orbits: $\{1, 2, 3\}$ and $\{4, 5\}$.*

*(d)* $S_3$ acting on itself by conjugation, $g dot x = g x g^(-1)$. note that $g x g^(-1)$ has the same order as $x$ because $(g x g^(-1))^k = g x^k g^(-1)$. the elements of $S_3$ by order: $e$ (order 1), three transpositions (order 2), two 3-cycles (order 3). so each orbit lies inside one of these three sets.

- $\{e\}$: $g e g^(-1) = e$, an orbit by itself.
- transpositions: by Fact R, $sigma (a med b) sigma^(-1) = (sigma(a) med sigma(b))$. given any transposition $(c med d)$, there is $sigma in S_3$ with $sigma(a) = c$, $sigma(b) = d$ (extend the injection to a permutation), so all three transpositions form *one orbit*.
- 3-cycles: $(1 med 2) (1 med 2 med 3) (1 med 2)^(-1) = (2 med 1 med 3) = (1 med 3 med 2)$ by Fact R, so $(1 med 2 med 3)$ and $(1 med 3 med 2)$ lie in one orbit, which is therefore *one orbit* of size 2.

*orbits (the conjugacy classes): $\{e\}$, $\{(1 med 2), (1 med 3), (2 med 3)\}$, $\{(1 med 2 med 3), (1 med 3 med 2)\}$.*

*(e)* $D_4 = chevron.l r, s chevron.r$ with $r = (1 med 2 med 3 med 4)$ and $s = (1 med 3)$, acting on 2-element subsets of $\{1,2,3,4\}$.

_the elements of $D_4$._ by Fact R, $s r s^(-1) = (s(1) med s(2) med s(3) med s(4)) = (3 med 2 med 1 med 4) = r^(-1)$. so every element of $chevron.l r, s chevron.r$ has the form $r^i s^j$, giving at most 8 elements. $r$ has order 4 and $s in.not chevron.l r chevron.r$ (every non-identity power of $r$ moves every point, while $s$ fixes $2$), so $|D_4| = 8$. composing right to left:
$ D_4 = \{e, r = (1 med 2 med 3 med 4), r^2 = (1 med 3)(2 med 4), r^3 = (1 med 4 med 3 med 2), s = (1 med 3), r s = (1 med 4)(2 med 3), r^2 s = (2 med 4), r^3 s = (1 med 2)(3 med 4)\}. $
(for instance $r s$: $1 -> 3 -> 4$, $4 -> 4 -> 1$, $2 -> 2 -> 3$, $3 -> 1 -> 2$.)

_the orbits._ the six 2-subsets split into the *edges* $E = \{\{1,2\}, \{2,3\}, \{3,4\}, \{1,4\}\}$ and the *diagonals* $D = \{\{1,3\}, \{2,4\}\}$.

- $r$ maps $\{1,2\} -> \{2,3\} -> \{3,4\} -> \{4,1\}$, so $E$ lies in one orbit.
- $r$ maps $\{1,3\} -> \{2,4\}$, so $D$ lies in one orbit.
- the generators preserve each of $E$ and $D$: $r$ does ($r$ permutes the four edges cyclically and swaps the two diagonals), and $s = (1 med 3)$ maps $\{1,2\} <-> \{3,2\}$, $\{3,4\} <-> \{1,4\}$ (permuting $E$) and fixes $\{1,3\}$ and $\{2,4\}$. the set of $g in D_4$ with $g E = E$ and $g D = D$ is closed under products and contains the generators; since $D_4$ is finite, the inverse of $g$ is a positive power of $g$, so this set is all of $D_4$.

hence no element maps an edge to a diagonal. *orbits: $E$ (size 4) and $D$ (size 2).* #qed

#problem(13)[
  the stabilizer is a subgroup.
]

$e in G_x$ since $e x = x$. if $g, h in G_x$ then $(g h) x = g (h x) = g x = x$, so $g h in G_x$. if $g in G_x$ then $g^(-1) x = g^(-1) (g x) = (g^(-1) g) x = x$, so $g^(-1) in G_x$. #qed

#problem(14)[
  compute stabilizers and orbit sizes for the examples of Problem 12; observe $|G x| dot |G_x|$.
]

*(a)* $ZZ$ on $ZZ$: $G_x = \{n : x + n = x\} = \{0\}$ for all $x$; $G x = ZZ$.

*(b)* $ZZ$ on $ZZ\/6ZZ$: $G_([x]) = \{n : [x + n] = [x]\} = 6 ZZ$ for all $[x]$; $G [x] = ZZ\/6ZZ$, size 6.

*(c)* through $sigma = (1 med 2 med 3)(4 med 5)$: for $x in \{1,2,3\}$, $sigma^n (x) = x$ iff $3 | n$ (the restriction of $sigma$ to $\{1,2,3\}$ is a 3-cycle, of order 3, and a 3-cycle power fixes a point of the cycle only if it is the identity). so $G_x = 3ZZ$ for $x = 1,2,3$. for $x in \{4, 5\}$, $sigma^n (x) = x$ iff $2 | n$, so $G_x = 2ZZ$. orbit sizes: $3$ and $2$.

*(d)* $S_3$ by conjugation.
- $G_e = S_3$ (size 6); orbit size 1.
- $G_((a med b))$: by Fact R, $g (a med b) g^(-1) = (g(a) med g(b))$, which equals $(a med b)$ iff $\{g(a), g(b)\} = \{a, b\}$ iff $g$ fixes the third point $c$. the permutations of $\{1,2,3\}$ fixing $c$ are $e$ and $(a med b)$. so $G_((a med b)) = \{e, (a med b)\}$, of order 2; orbit size 3.
- $G_((1 med 2 med 3))$: $g (1 med 2 med 3) g^(-1) = (g(1) med g(2) med g(3))$, which equals $(1 med 2 med 3)$ iff $(g(1), g(2), g(3))$ is one of the cyclic rotations $(1,2,3), (2,3,1), (3,1,2)$ of $(1,2,3)$. these are $e$, $(1 med 2 med 3)$, $(1 med 3 med 2)$. so the stabilizer is $\{e, (1 med 2 med 3), (1 med 3 med 2)\}$ of order 3. the same holds for $(1 med 3 med 2) = (1 med 2 med 3)^(-1)$, since $g$ commutes with an element iff it commutes with its inverse. orbit size 2.

*(e)* $D_4$ on 2-subsets, using the list of elements from 12(e). for an edge $\{1,2\}$ check all eight: $e$ fixes it; $r$ gives $\{2,3\}$; $r^2$ gives $\{3,4\}$; $r^3$ gives $\{4,1\}$; $s$ gives $\{3,2\}$; $r s$ gives $\{4,3\}$; $r^2 s$ gives $\{1,4\}$; $r^3 s = (1 med 2)(3 med 4)$ gives $\{2,1\}$. so $G_({1,2}) = \{e, (1 med 2)(3 med 4)\}$. the same check gives:
$ G_({3,4}) = \{e, (1 med 2)(3 med 4)\}, quad G_({2,3}) = G_({1,4}) = \{e, (1 med 4)(2 med 3)\}. $
for the diagonal $\{1,3\}$: $e$, $r^2$, $s$, $r^2 s = (2 med 4)$ fix it, while $r, r^3$ send it to $\{2,4\}$ and $r s$, $r^3 s$ send it to $\{4, 2\}$. so
$ G_({1,3}) = G_({2,4}) = \{e, (1 med 3), (2 med 4), (1 med 3)(2 med 4)\} =: K. $
(the second equality: each element of $K$ preserves $\{2,4\}$ as well, since it either fixes both $2, 4$, or swaps them.)

*summary.* in every finite case, $|G x| dot |G_x| = |G|$:

#table(
  columns: (1fr, auto, auto, auto, auto),
  align: (left, center, center, center, center),
  stroke: 0.5pt + grey, inset: 6pt,
  table.header([*example*], [*$|G|$*], [*$|G x|$*], [*$|G_x|$*], [*product*]),
  [(d), $x = e$], [$6$], [$1$], [$6$], [$6$],
  [(d), $x$ a transposition], [$6$], [$3$], [$2$], [$6$],
  [(d), $x$ a 3-cycle], [$6$], [$2$], [$3$], [$6$],
  [(e), $x$ an edge], [$8$], [$4$], [$2$], [$8$],
  [(e), $x$ a diagonal], [$8$], [$2$], [$4$], [$8$],
)

in the infinite cases ($G = ZZ$) the stabilizer is infinite or the group is, so the product of cardinalities is not informative, but the right statement still holds: $|G x| = [G : G_x]$. (a): $[ZZ : \{0\}] = infinity = |ZZ|$. (b): $[ZZ : 6ZZ] = 6 = |ZZ\/6ZZ|$. (c): $[ZZ : 3ZZ] = 3$ and $[ZZ : 2ZZ] = 2$. this is the orbit-stabilizer theorem of Problem 16. #qed

#problem(15)[
  for $x in X$ and $g, h in G$: (i) $g x = h x$, (ii) $g^(-1) h in G_x$, (iii) $g G_x = h G_x$ are equivalent.
]

(i) $==>$ (ii): if $g x = h x$ then $(g^(-1) h) x = g^(-1) (h x) = g^(-1) (g x) = x$.

(ii) $==>$ (i): if $(g^(-1) h) x = x$, apply $g$: $h x = (g g^(-1) h) x = g ((g^(-1) h) x) = g x$.

(ii) $<==>$ (iii) is Fact C with $H = G_x$ (a subgroup by Problem 13). #qed

#problem(16)[
  orbit-stabilizer: $g G_x |-> g x$ is a well-defined bijection $G\/G_x -> G x$.
]

by (iii) $<==>$ (i) of Problem 15, $g G_x = h G_x$ iff $g x = h x$. the "$==>$" direction says the rule is well defined; the "$<==$" direction says it is injective. it is surjective because every element of $G x$ is $g x$ for some $g$, which is the image of $g G_x$. #qed

consequently $|G x| = [G : G_x]$, and for finite $G$, Lagrange's theorem ($|G| = [G : G_x] |G_x|$) gives $|G| = |G x| |G_x|$.

#problem(17)[
  $G_(g x) = g G_x g^(-1)$.
]

for $h in G$: $h (g x) = g x$ iff $g^(-1) (h (g x)) = x$ (apply $g^(-1)$; conversely apply $g$) iff $(g^(-1) h g) x = x$ iff $g^(-1) h g in G_x$ iff $h in g G_x g^(-1)$. so $G_(g x) = g G_x g^(-1)$. if $y$ and $x$ lie in the same orbit then $y = g x$ for some $g$, so $G_y$ is conjugate to $G_x$. #qed

#problem(18)[
  stabilizers in 12(e); for which orbit are they all equal?
]

by 14(e), the edges have stabilizers $\{e, (1 med 2)(3 med 4)\}$ (for $\{1,2\}$ and $\{3,4\}$) and $\{e, (1 med 4)(2 med 3)\}$ (for $\{2,3\}$ and $\{1,4\}$): these differ. the two diagonals both have stabilizer $K = \{e, (1 med 3), (2 med 4), (1 med 3)(2 med 4)\}$. so the stabilizers are all equal exactly on the orbit of *diagonals*.

*what is special about $K$: it is a normal subgroup of $D_4$.* indeed, for any $g in D_4$, $g dot \{1,3\}$ is a diagonal ($D$ is an orbit), so by Problem 17, $g K g^(-1) = G_(g dot {1,3}) = K$, because both diagonals have stabilizer $K$. thus $g K g^(-1) = K$ for all $g$. (it also has index $2$ in $D_4$.) by contrast the stabilizer $\{e, (1 med 2)(3 med 4)\}$ of an edge is not normal: conjugating by $r$ gives, by Fact R, $(r(1) med r(2))(r(3) med r(4)) = (2 med 3)(4 med 1)$, a different subgroup. #qed

#problem(19)[
  fixed and free points.
]

*(a)* if $G_x = G$ then $g x = x$ for all $g$, so $G x = \{x\}$. conversely, if $G x = \{x\}$ then $g x = x$ for all $g$, so $G_x = G$.

*(b)* suppose $G_x = \{e\}$ and $g x = h x$. by Problem 15, $g^(-1) h in G_x = \{e\}$, so $g = h$: the map $g |-> g x$ is injective. conversely, suppose that map is injective and $g in G_x$. then $g x = x = e x$, so $g = e$. thus $G_x = \{e\}$. #qed

#problem(20)[
  $G_x$ acts on $G$ by left multiplication.
]

the left-multiplication action of the subgroup $G_x$ on $G$ is an action: $e g = g$ and $h (h' g) = (h h') g$.

*(a)* the orbit of $g$ is $\{h g : h in G_x\} = G_x g$, the right coset.

*(b)* define $Psi(G_x g) = g^(-1) x$.
- _well defined._ if $G_x g = G_x g'$ then $g' = h g$ for some $h in G_x$, so $g'^(-1) x = g^(-1) h^(-1) x = g^(-1) x$, as $h^(-1) in G_x$.
- _injective._ if $g^(-1) x = g'^(-1) x$ then $(g' g^(-1)) x = g' (g^(-1) x) = g' (g'^(-1) x) = x$, so $g' g^(-1) in G_x$, i.e. $g' in G_x g$, so $G_x g' = G_x g$.
- _surjective._ any point of $G x$ is $k x = Psi(G_x k^(-1))$.

*(c)* right multiplication $h |-> h g$ is a bijection $G_x -> G_x g$ (injective by cancellation, onto by definition), so every right coset has $|G_x|$ elements. the orbits of (a) partition $G$ into $|G x|$ right cosets by (b), each of size $|G_x|$. hence, for finite $G$, $|G| = |G x| dot |G_x|$. in general, $|G x|$ equals the number of right cosets of $G_x$; inversion $g G_x |-> G_x g^(-1)$ is a bijection from left cosets to right cosets (by Fact C: $g G_x = h G_x$ iff $g^(-1) h in G_x$ iff $G_x g^(-1) = G_x h^(-1)$, since $(g^(-1) h)^(-1) = h^(-1) g$ and $G_x a = G_x b$ iff $a b^(-1) in G_x$ with $a = g^(-1)$, $b = h^(-1)$), so $|G x| = [G : G_x]$ again. #qed

= Part 3. transitive $G$-sets

#problem(21)[
  transitivity: equivalent formulations and examples.
]

*(a)* suppose $X$ is transitive. it is nonempty, so it has at least one orbit; for any $x, y in X$ there is $g$ with $g x = y$, i.e. $x tilde y$, so all points lie in one equivalence class: exactly one orbit. conversely, if $X$ has exactly one orbit then $X != emptyset$ (an orbit is nonempty) and any $x, y$ lie in that orbit, so $x tilde y$, i.e. $g x = y$ for some $g$.

*(b)* from Problem 1, taking the maps that are actions:
- (a) $S_n$ on $\{1, dots, n\}$: transitive for $n >= 1$ (given $x, y$ use the transposition $(x med y)$, or $e$ if $x = y$). for $n = 0$ the set is empty, so not transitive.
- (b) $ZZ$ on $ZZ$ by translation: transitive ($n = y - x$).
- (d) left multiplication: transitive ($g = y x^(-1)$).
- (e) ($G$ abelian) $x |-> x g$: transitive ($g = x^(-1) y$).
- (f) $x |-> x g^(-1)$: transitive ($g = y^(-1) x$).
- (g) conjugation: the orbit of $e$ is $\{e\}$, so it is transitive iff $G = \{e\}$.
- (h) trivial action: orbits are singletons, so it is transitive iff $|X| = 1$.

from Problem 12: (a) and (b) are transitive (one orbit each); (c), (d), (e) have $2, 3, 2$ orbits respectively and are not transitive.

*(c)* $S_n$ acts transitively on $\{1, dots, n\}$ for $n >= 1$; for every $n >= 0$, $S_n$ acts transitively on itself by left multiplication (item (d) above). the action of $ZZ$ on the infinite set $ZZ$ by translation is transitive.

*(d)* the empty set has no orbits, so it fails "exactly one orbit" (and the first condition $X != emptyset$ is exactly what fails). if we dropped the condition $X != emptyset$, the clause "for all $x, y in X$ there is $g$..." would hold vacuously, so the empty $G$-set would be "transitive". that would break the equivalence with "exactly one orbit" in (a), and would break Problem 23(c) and the classification to come: every transitive $G$-set is isomorphic to some $G\/H$ (Problem 33), but $G\/H$ always contains the point $e H$, so it is never empty. #qed

#problem(22)[
  transitive $S_3$-sets of sizes $1, 2, 3, 6$; none of sizes $4, 5$.
]

_existence._
- size 1: $S_3$ acts on $\{*\}$ trivially; it is transitive since there is only one point.
- size 2: $S_3$ acts on $\{+1, -1\}$ by $sigma dot s = "sgn"(sigma) s$. this is an action: $e dot s = s$ and $sigma dot (tau dot s) = "sgn"(sigma) "sgn"(tau) s = "sgn"(sigma tau) s$ because $"sgn"$ is a homomorphism. it is transitive: $(1 med 2) dot (+1) = -1$ and $(1 med 2) dot (-1) = +1$, and $e$ fixes each point.
- size 3: $S_3$ on $\{1, 2, 3\}$ (Problem 21(b)).
- size 6: $S_3$ on itself by left multiplication.

_nonexistence._ let $X$ be a transitive $S_3$-set with $|X|$ finite and pick $x in X$. transitivity gives $G x = X$, and by orbit-stabilizer (Problem 16) $|X| = |G x| = [G : G_x] = 6 \/ |G_x|$ which divides $6$ (Lagrange). since $4 divides.not 6$ and $5 divides.not 6$, no transitive $S_3$-set has size $4$ or $5$. #qed

#problem(23)[
  $G$-subsets, orbits, and decomposition.
]

*(a)* the orbit $G x$ is a $G$-subset: if $y = h x in G x$ and $g in G$ then $g y = (g h) x in G x$. it is nonempty ($x = e x$), and transitive: for $y = h x$ and $z = k x$ in $G x$, $(k h^(-1)) y = k x = z$.

*(b)* let $Y subset.eq X$ be a nonempty transitive $G$-subset and fix $y in Y$. since $Y$ is closed under $G$, $G y subset.eq Y$. since $Y$ is transitive, every $z in Y$ equals $g y$ for some $g$, so $Y subset.eq G y$. hence $Y = G y$, an orbit of $X$.

*(c)* the orbits are the equivalence classes of $tilde$ (Problem 11), so they partition $X$: $X$ is the disjoint union of its orbits. each orbit is a $G$-subset and is transitive by (a), and the action of $G$ on $X$ restricts to the action on each. moreover the decomposition is unique: by (b), any partition of $X$ into nonempty transitive $G$-subsets consists of orbits. #qed

#problem(24)[
  $g dot (k H) = (g k) H$ is a well-defined action on $G\/H$.
]

_well defined._ suppose $k H = k' H$. by Fact C, $k' = k h$ for some $h in H$. then $(g k') H = (g k h) H = (g k) H$ because $g k h in (g k) H$ and by Fact C ($(g k)^(-1) (g k h) = h in H$). so the coset $(g k) H$ depends only on $k H$.

_(A):_ $e dot (k H) = (e k) H = k H$. _(B):_ $g dot (g' dot (k H)) = g dot ((g' k) H) = (g g' k) H = (g g') dot (k H)$. #qed

#problem(25)[
  properties of the action on $G\/H$.
]

*(a)* $G\/H$ is nonempty (it contains $e H$). given cosets $k H$ and $k' H$, the element $g = k' k^(-1)$ satisfies $g dot (k H) = (k' k^(-1) k) H = k' H$. so the action is transitive.

*(b)* $g in G_(k H)$ iff $(g k) H = k H$ iff $k^(-1) (g k) in H$ (Fact C applied to the cosets $k H$ and $(g k) H$) iff $g = k h k^(-1)$ for some $h in H$ iff $g in k H k^(-1)$. so $G_(k H) = k H k^(-1)$; for $k = e$, $G_(e H) = H$.

*(c)* if $H = \{e\}$ then $k H k^(-1) = \{e\}$ for every $k$: every point has trivial stabilizer, so the action is free (and $G\/\{e\} = \{\{k\} : k in G\}$ is $G$ with left multiplication). if $H = G$ then $G\/G$ consists of the single coset $G$, and every stabilizer is $G$. #qed

#problem(26)[
  the cosets of $H = chevron.l (1 med 2) chevron.r$ in $S_3$, and the comparison with $\{1,2,3\}$.
]

here $H = \{e, (1 med 2)\}$. the left cosets are $g H = \{g, g (1 med 2)\}$. computing with right-to-left composition:
- $(1 med 3)(1 med 2)$: $1 -> 2 -> 2$, $2 -> 1 -> 3$, $3 -> 3 -> 1$; so it is $(1 med 2 med 3)$.
- $(2 med 3)(1 med 2)$: $1 -> 2 -> 3$, $2 -> 1 -> 1$, $3 -> 3 -> 2$; so it is $(1 med 3 med 2)$.

hence the three left cosets are (they are distinct and cover the six elements of $S_3$)
$ C_1 = H = \{e, (1 med 2)\}, quad C_2 = (1 med 3) H = \{(1 med 3), (1 med 2 med 3)\}, quad C_3 = (2 med 3) H = \{(2 med 3), (1 med 3 med 2)\}. $

*the matching.* $H$ is exactly the set of permutations fixing the point $3$. define
$ Theta: S_3\/H -> \{1,2,3\}, quad g H |-> g(3). $
this is well defined: $g' = g h$ with $h in H$ gives $g'(3) = g(h(3)) = g(3)$. it is equivariant with respect to the action of Problem 24 and the natural action:
$ Theta(g' dot (g H)) = Theta((g' g) H) = (g' g)(3) = g'(g(3)) = g' dot Theta(g H). $
it is a bijection: $Theta(C_1) = 3$, $Theta(C_2) = (1 med 3)(3) = 1$ (and $(1 med 2 med 3)(3) = 1$ too), $Theta(C_3) = (2 med 3)(3) = 2$. so the matching is $C_1 <-> 3$, $C_2 <-> 1$, $C_3 <-> 2$, and under it the two actions correspond.

*how each element permutes the cosets.* since $Theta$ intertwines the actions, $sigma$ acts on $(C_1, C_2, C_3)$ the way it acts on the points $(3, 1, 2)$:

#align(center, table(
  columns: 7,
  align: center,
  stroke: 0.5pt + grey, inset: 6pt,
  table.header([$sigma$], [$e$], [$(1 med 2)$], [$(1 med 3)$], [$(2 med 3)$], [$(1 med 2 med 3)$], [$(1 med 3 med 2)$]),
  [permutation of $(C_1, C_2, C_3)$], [id], [$(C_2 med C_3)$], [$(C_1 med C_2)$], [$(C_1 med C_3)$], [$(C_1 med C_2 med C_3)$], [$(C_1 med C_3 med C_2)$],
))

(check, directly from the definition of the action: $(1 med 2 med 3) dot C_1 = (1 med 2 med 3) H = \{(1 med 2 med 3), (1 med 2 med 3)(1 med 2)\} = \{(1 med 2 med 3), (1 med 3)\} = C_2$, as the table says. and $(1 med 2) dot C_2 = (1 med 2)(1 med 3) H$ with $(1 med 2)(1 med 3) = (1 med 3 med 2)$, which lies in $C_3$, so $C_2 |-> C_3$, as the table says.) #qed
