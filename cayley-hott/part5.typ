#import "lib.typ": *

= Part 5. torsors and the classifying type

in @p-LR the group acted on itself in two apparently different ways, and the two turned out to be the same $G$-set. there is one more variation to try: vary the point at which the identification starts.

#problem(title: [the family of principal torsors])[
  let $G$ be a group. for $z : B G$ define the family $P_z : B G -> Set$ by $P_z (y) :equiv (z = y)$.

  *(a)* show that $P_z$ is a $G$-set, that $P_sh = L$ (from @p-LR), and that $z |-> P_z (sh)$ is $R$.

  *(b)* show that $norm(P_sh = P_z)$ for every $z : B G$.

  *(c)* conclude that every $P_z$ is free and transitive.

  *(d)* define $Torsor_G :equiv sum_(X : GSet) norm(P_sh = X)$, pointed at $(P_sh, lr(|refl|))$. show that it is a pointed connected groupoid.

  *(e)* use (b) to make $z |-> P_z$ into a pointed map $P_(-) : B G ->_* Torsor_G$ (pointed by $refl$).

  #hint(<h-torsor>)
] <p-torsor>

#remark(title: [note])[
  $Torsor_G$ is a pointed connected groupoid, so it is the classifying type of _some_ group. the next two problems show that the group is $G$ itself, and the argument is the type-theoretic yoneda lemma.
]

#problem(title: [maps out of a based path space])[
  let $A$ be a type and $y : A$.

  *(a)* for a family $T : A -> cal(U)$ show that
  $ product_(w : A) ((y = w) -> T (w)) tilde.eq T (y), quad phi |-> phi_y (refl_y) $
  is an equivalence. describe the inverse.

  *(b)* take $T (w) :equiv (z = w)$ for a given $z : A$, so (a) says $product_(w) ((y = w) -> (z = w)) tilde.eq (z = y)$. show that the family corresponding to $r : z = y$ is $q |-> r dot q$.

  *(c)* conclude that every family in $product_(w) ((y = w) -> (z = w))$ is a family of equivalences, so that $ev : product_(w : A) ((y = w) tilde.eq (z = w)) tilde.eq (z = y)$.

  #hint(<h-yoneda1>)
] <p-yoneda1>

#problem(title: [the yoneda lemma for groups])[
  let $G$ be a group and $y, z : B G$. the map $P_(-)$ acts on paths: $ap_(P) : (y = z) -> (P_y = P_z)$. we show it is an equivalence.

  *(a)* show that $(P_y = P_z) tilde.eq product_(w : B G) ((y = w) tilde.eq (z = w))$.

  *(b)* deduce an equivalence $E : (P_y = P_z) tilde.eq (y = z)$ given by $E (f) :equiv (f_y (refl_y))^(-1)$.

  *(c)* show that $E (ap_P (p)) = p$ for all $p : y = z$.

  *(d)* conclude that $ap_P : (y = z) -> (P_y = P_z)$ is an equivalence.

  #hint(<h-yoneda2>)
] <p-yoneda2>

#problem(title: [the classifying type is the type of torsors])[
  show that $P_(-) : B G ->_* Torsor_G$ is an equivalence.

  *(a)* by R4(4), it suffices to show that $Omega P_(-) : (sh = sh) -> ((P_sh, lr(|refl|)) = (P_sh, lr(|refl|)))$ is an equivalence.

  *(b)* identify $Omega P_(-)$ with the map from @p-yoneda2.

  #hint(<h-bgtors>)
] <p-bgtors>

#fact(title: [fact (theorem 5.5.7)])[
  $P_(-) : B G tilde.eq Torsor_G$. every shape $z$ of $G$ is a torsor $P_z$ ("the point $z$ seen as a twisted copy of $U G$"), and every torsor is merely one of these. the symmetries of the designated torsor $P_sh$ in $Torsor_G$ are the symmetries in $G$.
]

#problem(title: [torsors are free and transitive (optional)])[
  show that a $G$-set $X$ is in $Torsor_G$ if and only if it is free and transitive.

  #hint(<h-freetrans>)
] <p-freetrans>

#line(length: 100%, stroke: 0.5pt + grey)
