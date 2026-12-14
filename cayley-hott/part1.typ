#import "lib.typ": *

= Part 1. symmetries are loops

#problem(title: [composing paths])[
  let $A$ be a type. given $p : x = y$ and $q : y' = z$ with $y$ and $y'$ different points, there is no composite $p dot q$. so a collection of paths, taken as a whole, does not have an everywhere-defined multiplication.

  *(a)* now fix $a : A$ and let $p, q, r : a = a$. show that $refl_a$, $p^(-1)$ and $p dot q$ are all defined and again lie in $a = a$. construct elements of each of the following types:
  - (unit laws) $p dot refl_a = p$ and $refl_a dot p = p$;
  - (associativity) $p dot (q dot r) = (p dot q) dot r$;
  - (inverses) $p^(-1) dot p = refl_a$ and $p dot p^(-1) = refl_a$.

  *(b)* each of these is an element of an identity type _inside_ the type $a = a$. suppose you want to say "the type $a = a$ satisfies the unit law" as a mere property rather than as extra structure. what could go wrong, and what would you want to be true of the type $a = a$ to prevent it?

  #hint(<h-loops>)
] <p-loops>

#problem(title: [when loops are tame])[
  *(a)* show that if $A$ is a set, then $a = a$ is contractible for every $a : A$.

  *(b)* show that if $A$ is a groupoid, then $a = a$ is a set for every $a : A$.

  *(c)* by (a), a set has only the trivial symmetry. give two examples, from chapters 2 and 3, of a pointed type $(A, a)$ with $A$ a groupoid and $a = a$ _not_ contractible.

  #hint(<h-sets>)
] <p-sets>

So far we have looked at symmetries of one point $a$. but a type may contain many points that have nothing to do with $a$.

#problem(title: [the component of a point])[
  let $(A, a)$ be a pointed type. define
  $ A_a :equiv sum_(x : A) norm(a = x), $
  pointed at $(a, lr(|refl_a|))$.

  *(a)* show that $A_a$ is connected.

  *(b)* show that for all $(x, s), (y, t) : A_a$ the first projection induces an equivalence $((x, s) = (y, t)) tilde.eq (x = y)$. conclude that the loops at the base point of $A_a$ are equivalent to the loops $a = a$.

  *(c)* show that if $A$ is a groupoid, so is $A_a$.

  *(d)* show that if $(A, a)$ is already connected, then $pr_1 : A_a -> A$ is an equivalence.

  #hint(<h-comp>)
] <p-comp>

#remark(title: [note])[
  by (b), nothing about the symmetries of $a$ is lost by replacing $A$ with $A_a$, and by (a) and (d) the replacement is harmless when $A$ is connected. the points of $A$ that are not merely equal to $a$ are irrelevant to the symmetries of $a$, so we may as well work with connected types. @p-sets suggests we also want $a = a$ to be a set. the next problem says the two requirements fit together.
]

#problem(title: [groupoid, via one loop type])[
  let $(A, a)$ be a pointed connected type. show that $A$ is a groupoid if and only if $a = a$ is a set.

  #hint(<h-grpd>)
] <p-grpd>

#definition(title: [definition (group)])[
  a *group* $G$ is a pointed connected groupoid. we write $(B G, sh)$ for it: $B G$ is the *classifying type*, its points are the *shapes* of $G$, and $sh$ is the *designated shape*. the elements of $G$ are the *symmetries in $G$* (loops at the designated shape):
  $ U G :equiv (sh = sh). $
  by @p-sets and @p-grpd, $U G$ is a set. by @p-loops, $refl_sh$, inverse and concatenation satisfy the unit, associativity and inverse laws, and each of these laws is a proposition.
]

#remark(title: [remark (a group is a space, not a set with an operation)])[
  the book makes the classifying type the primitive notion: $G$ _is_ $B G$, and $U G$ is a derived set. in particular "the group of integers" is the circle $S^1$ with base point $base$, and $U ZZ equiv (base = base) tilde.eq ZZ$. do not look for a multiplication table in $B G$; the "multiplication" is concatenation of loops. also: nothing in the definition said "abstract group". translating between the two is the subject of chapter 7 of the book and is not needed here.
]

#problem(title: [permutation groups])[
  let $X : Set$. define
  $ Set (X) :equiv sum_(Y : Set) norm(X = Y), $
  pointed at $(X, lr(|refl_X|))$.

  *(a)* show that $Set (X)$ is a pointed connected groupoid. we call the resulting group the *permutation group* $Sigma_X$: $B Sigma_X :equiv Set (X)$.

  *(b)* show that $U Sigma_X tilde.eq (X tilde.eq X)$, and that under this equivalence $refl$ corresponds to the identity, inverses to inverses, and concatenation of loops $p dot q$ to composition of equivalences in the reverse order, $q compose p$.

  *(c)* for the two-element set $X equiv Fin (2)$, list the elements of $U Sigma_2$. how many elements does $U Sigma_3$ have?

  #hint(<h-setaut>)
] <p-setaut>

#problem(title: [products])[
  let $G$ and $H$ be groups. define $B (G times H) :equiv B G times B H$, pointed at $(sh, sh)$.

  *(a)* show that this is a pointed connected groupoid, so $G times H$ is a group.

  *(b)* show that $U (G times H) tilde.eq U G times U H$, with concatenation going to componentwise concatenation.

  #hint(<h-prod>)
] <p-prod>

#problem(title: [the same group seen from another shape])[
  let $G$ be a group and $z : B G$. we have $U G equiv (sh = sh)$, but also the loop type $(z = z)$ of the shape $z$. for $gamma : sh = z$ define
  $ c_gamma : U G -> (z = z), quad c_gamma (p) :equiv gamma^(-1) dot p dot gamma. $

  *(a)* show that $c_gamma$ is an equivalence preserving $refl$, inverses and concatenation.

  *(b)* let $gamma, gamma' : sh = z$. show that there is $u : U G$ with $c_(gamma') (p) = c_gamma (u dot p dot u^(-1))$ for all $p : U G$. (so the identification of $(z = z)$ with $U G$ depends on a choice, but only up to an inner automorphism: conjugation.)

  *(c)* we cannot define an identification of $U G$ with $(z = z)$ _uniformly in $z$_ by appealing to connectedness: we only know $norm(sh = z)$. what, exactly, goes wrong with trying to use R3 to "assume $z equiv sh$" when the goal is to _construct_ the map $c$ rather than to prove a proposition? how does the choice of $gamma$ in the statement circumvent this?

  #hint(<h-shape>)
] <p-shape>

#line(length: 100%, stroke: 0.5pt + grey)
