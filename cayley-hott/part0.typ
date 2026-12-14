#import "lib.typ": *

= how to use this document

almost everything here is a problem. exposition appears only after the problems that force it, so work in order. the target is cayley's theorem as it is stated in _symmetry_ (bezem, buchholtz, cagne, dundas, grayson), theorem 5.6.1: *any symmetry is a symmetry in* $Set$. the route is chapter 4 (groups and homomorphisms) and chapter 5 (group actions, subgroups, torsors), rebuilt from scratch.

hints are in an appendix at the end; each problem that has one carries a link. try a problem without its hint first. there are no solutions, on purpose. when a problem says "call back", name the earlier problem you are using.

this is _not_ the classical theory with a new coat of paint. there is no set-with-a-multiplication anywhere until we have produced one as a _theorem_ (@p-grpd). a group will be a space with one point up to symmetry; its elements will be loops; every "law" will be a path we construct. in particular we never use excluded middle or choice, and we never choose representatives out of an equivalence class: wherever a classical proof says "pick a $g$ with...", the type-theoretic proof will have to do something else, and noticing what it does is part of the exercise.

*what you need to already know.* chapters 1 to 3 of the book, in the form of the recalls below: identity types and path induction, transport and $ap$, $Sigma$ and $Pi$ types, equivalences, function extensionality, the univalence axiom, propositions, sets and groupoids, propositional truncation and connectedness, pointed types and pointed maps, fibers, set bundles, and the circle with $Omega S^1 tilde.eq ZZ$. *not* assumed: anything about groups, group actions, or torsors. no category theory.

== conventions

- $x = y$ is the identity type; $refl_x : x = x$. for $p : x = y$ and $q : y = z$ we write $p dot q : x = z$ (first $p$, then $q$) and $p^(-1) : y = x$. this is the order of the HoTT book. the book _Symmetry_ writes the same path as $q dot p$, so when you compare with it, reverse every concatenation; in particular, transport and $idtoeqv$ turn $p dot q$ into $trp (q) compose trp (p)$, and group actions come out as _right_ actions. we use $trp_P (p) : P (x) -> P (y)$ for transport along $p : x = y$ in a family $P$, and $ap_f (p) : f (x) = f (y)$.
- $isProp (A)$ means any two elements of $A$ are equal; $isSet (A) :equiv product_(x, y : A) isProp (x = y)$; $isGrpd (A) :equiv product_(x, y : A) isSet (x = y)$. $Set :equiv sum_(X : cal(U)) isSet (X)$. a _subtype_ of $A$ is a $sum_(x : A) P (x)$ with each $P (x)$ a proposition.
- $norm(A)$ is the propositional truncation, with constructor $lr(|a|)$. "merely" means "inside a truncation".
- a pointed type is a pair $(A, a)$. a pointed map $(A, a) ->_* (B, b)$ is a pair $(f, phi)$ of a function $f : A -> B$ and a path $phi : b = f (a)$ _from the base point of the codomain to the image of the base point of the domain_ (same direction as the book). so $(A, a) ->_* (B, b) :equiv sum_(f : A -> B) (b = f (a))$.
- a pointed type $(A, a)$ is _connected_ if $product_(x : A) norm(a = x)$. (an arbitrary type is connected if it is merely inhabited and any two of its elements are merely equal. for a pointed type the two definitions agree.)
- for a type $T$, a _family of sets over $T$_ is a function $T -> Set$.

== recalls (from chapters 2 and 3)

#recall(title: [R1. based paths])[
  for $a : A$ the types $sum_(x : A) (a = x)$ and $sum_(x : A) (x = a)$ are contractible. consequently, for any family $B$ over these, $sum_(x : A) sum_(i : a = x) B (x, i) tilde.eq B (a, refl_a)$, and to prove or construct something $product_(x : A) product_(i : a = x) B (x, i)$ it suffices to treat $x equiv a$, $i equiv refl_a$ (_path induction_; the endpoint $x$ is free).
]

#recall(title: [R2. paths in types built from other types])[
  *funext:* $happly : (f = g) tilde.eq product_(x) (f (x) = g (x))$. *univalence:* $idtoeqv : (X = Y) tilde.eq (X tilde.eq Y)$; its inverse is $ua$, and $ua (e' compose e) = ua (e) dot ua (e')$. *$Sigma$-types:* $((x, u) = (y, v)) tilde.eq sum_(p : x = y) (trp (p) (u) = v)$; when every fiber is a proposition this is $tilde.eq (x = y)$, via the first projection. *levels:* identity types of a set are propositions; $sum$, $product$ and subtypes of sets (groupoids) are sets (groupoids); $Set$ is a groupoid; $isProp$, $isSet$, $isGrpd$ are themselves propositions; for sets $X, Y$, the type $X tilde.eq Y$ is a set.
]

#recall(title: [R3. connected induction])[
  let $(A, a)$ be a pointed connected type and $P : A -> Prop$ a family of _propositions_. if $P (a)$ holds, then $product_(x : A) P (x)$. (given $x$ we have $norm(a = x)$; since $P (x)$ is a proposition we may assume a path $a = x$ and transport.) this is how every "without loss of generality $x equiv a$" in this document is justified. it _only_ works for propositions.
]

#recall(title: [R4. corollary 2.17.9])[
  let $(A, a)$ be pointed and connected and let $f : A -> B$.
  (2) all fibers of $f$ are sets if and only if all fibers of $ap_f : (a = a) -> (f (a) = f (a))$ are propositions.
  (4) if $(A, a)$ and $(B, b)$ are pointed connected and $(f, phi) : (A, a) ->_* (B, b)$, then $f$ is an equivalence if and only if the map it induces on loop spaces is an equivalence (the map is defined in @p-omega).
]

#recall(title: [R5. maps versus families (section 2.25)])[
  for a type $B$, sending a map $f : A -> B$ to its family of fibers $b |-> sum_(a : A) (f (a) = b)$ is an equivalence from the type of pairs $(A, f)$ onto $B -> cal(U)$, with inverse $P |-> (sum_(b) P (b), "pr"_1)$. in particular $A tilde.eq sum_(b : B) fib_f (b)$, and $f$ is a _set bundle_ (all fibers are sets) exactly when its family of fibers is a family of sets.
]

#recall(title: [R6. the circle])[
  $S^1$ has a point $base$ and a loop $loop : base = base$. for any type $A$, $(S^1 -> A) tilde.eq sum_(a : A) (a = a)$, by $f |-> (f (base), ap_f (loop))$. also $(base = base) tilde.eq ZZ$, with $n |-> loop^n$, and concatenation corresponding to addition.
]

#line(length: 100%, stroke: 0.5pt + grey)
