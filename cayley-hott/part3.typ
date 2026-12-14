#import "lib.typ": *

= Part 3. group actions

a group $G$ is a space $B G$ whose loops are the symmetries. to let the symmetries _act_ on a set $S$ we need to attach to every point of $B G$ a copy of $S$, and to move the copy along paths. that is what a type family does.

in this part, we write $x star.op g$ for the action (introduced below) and keep $dot$ for concatenation of paths; when both are in play the types tell them apart.

#problem(title: [transport in identity types])[
  let $A$ be a type, $c : A$ and $p : x = x'$. compute the transport $trp (p)$ in each of the following families, by path induction on $p$:

  *(a)* $z |-> (c = z)$: for $q : c = x$, show $trp (p) (q) = q dot p$.

  *(b)* $z |-> (z = c)$: for $q : x = c$, show $trp (p) (q) = p^(-1) dot q$.

  *(c)* $z |-> (z = z)$: for $q : x = x$, show $trp (p) (q) = p^(-1) dot q dot p$.

  #hint(<h-trpid>)
] <p-trpid>

#problem(title: [transport is an action])[
  let $G$ be a group and $X : B G -> Set$. for $g : U G$ we have the transport $trp_X (g) : X (sh) -> X (sh)$.

  *(a)* show that $trp_X (refl_sh) = id$, and that for paths $p : z = z'$ and $q : z' = z''$ in $B G$, $trp_X (p dot q) = trp_X (q) compose trp_X (p)$. (note the order.)

  *(b)* show that $trp_X (p)$ is an equivalence with inverse $trp_X (p^(-1))$.

  *(c)* deduce that $g |-> trp_X (g)$ is a map $U G -> (X (sh) tilde.eq X (sh))$ taking $refl$ to $id$, inverses to inverses and concatenation to composition in the reverse order. (why did we ask $X$ to take values in $Set$?)

  #hint(<h-trpaction>)
] <p-trpaction>

#definition(title: [definition (G-set)])[
  a *$G$-set* is a function $X : B G -> Set$. its *underlying set* is $X (sh)$. for $g : U G$ and $x : X (sh)$ we write
  $ x star.op g :equiv trp_X (g) (x). $
  by @p-trpaction, $x star.op refl = x$ and $x star.op (p dot q) = (x star.op p) star.op q$: with paths composed in diagrammatic order, a $G$-set is a _right_ action. (in the book, with the opposite order, it is a left action $g dot x$.) the type of $G$-sets is $GSet :equiv (B G -> Set)$.
]

the circle gives a quick test of the definition.

#problem(title: [actions of the integers])[
  *(a)* show that $GSet$ for $G equiv ZZ$, i.e. $(S^1 -> Set)$, is equivalent to $sum_(X : Set) (X tilde.eq X)$.

  *(b)* let $(X, sigma)$ correspond to a $ZZ$-set. show that $x star.op loop^n = sigma^n (x)$ for $n : ZZ$, where negative powers mean powers of $sigma^(-1)$.

  *(c)* what does this say about $G$-sets when $G$ is a cyclic group?

  #hint(<h-zsets>)
] <p-zsets>

#problem(title: [the regular $G$-sets])[
  let $G$ be a group. define two $G$-sets with the same underlying set $U G$:
  $ L (z) :equiv (sh = z), quad R (z) :equiv (z = sh). $

  *(a)* show that $L$ and $R$ are $G$-sets, i.e. that their values are sets.

  *(b)* show that for $p, q : U G$ we have $q star.op_L p = q dot p$ and $q star.op_R p = p^(-1) dot q$.

  *(c)* show that $L = R$ in $GSet$.

  *(d)* so a group acts on its own set of symmetries in two ways: by right multiplication and by left multiplication with the inverse. why are these not two different $G$-sets? where did the inversion come from?

  #hint(<h-LR>)
] <p-LR>

#problem(title: [G-sets are sets with an action])[
  let $G$ be a group.

  *(a)* let $(T, t)$ be a pointed connected type and $(B, b)$ a pointed type. show that composition with the first projection gives an equivalence
  $ ((T, t) ->_* (B_b, (b, lr(|refl_b|)))) tilde.eq ((T, t) ->_* (B, b)), $
  where $B_b$ is the component of $b$ from @p-comp.

  *(b)* let $(T, t)$ be any pointed type and $B$ any type. show that $(T -> B) tilde.eq sum_(b : B) ((T, t) ->_* (B, b))$.

  *(c)* conclude that $GSet tilde.eq sum_(S : Set) Hom (G, Sigma_S)$. (so a $G$-set is a set $S$ together with a homomorphism from $G$ to the permutation group of $S$.)

  *(d)* show that the homomorphism attached to a $G$-set $X$ sends $g : U G$ to the permutation $trp_X (g)$ of $X (sh)$ (modulo the equivalence of @p-setaut(b)).

  #hint(<h-gsethom>)
] <p-gsethom>

#remark(title: [note])[
  the classical statement "a group action is a homomorphism $G -> "Sym" (X)$" is, in this setting, a _theorem_ (@p-gsethom), and a very cheap one. the definition of a $G$-set as a family over $B G$ is the one that keeps working when there are no sets underneath.
]

#problem(title: [equivariance is automatic])[
  let $X, Y$ be $G$-sets. a *map of $G$-sets* is an element of $Hom_G (X, Y) :equiv product_(z : B G) (X (z) -> Y (z))$.

  *(a)* let $phi : Hom_G (X, Y)$. show that for every path $p : z = z'$ in $B G$ and $x : X (z)$,
  $ phi_(z') (trp_X (p) (x)) = trp_Y (p) (phi_z (x)). $

  *(b)* in particular, $phi_sh (x star.op g) = phi_sh (x) star.op g$ for $g : U G$. in classical algebra "equivariant" is a condition that a function $X -> Y$ may or may not satisfy. here there is nothing to check. why?

  #hint(<h-equivar>)
] <p-equivar>

#problem(title: [what "transitive" should mean])[
  call a $G$-set $X$ *transitive* if
  $ isTrans (X) :equiv norm(X (sh)) times product_(x, y : X (sh)) norm(sum_(g : U G) (x star.op g = y)). $

  *(a)* show that the following is equivalent: _there merely exists $x : X (sh)$ such that for every $y : X (sh)$ there merely exists $g : U G$ with $x star.op g = y$._ (this is the definition used in the book.)

  *(b)* why is it important that both the existence of $x$ and the existence of $g$ are only _mere_ existences? could we ask for a function choosing $g$ from $(x, y)$?

  #hint(<h-transforms>)
] <p-transforms>

#problem(title: [transitive means one connected piece])[
  for a $G$-set $X$ let $Tot (X) :equiv sum_(z : B G) X (z)$ be its total space. show that $X$ is transitive if and only if $Tot (X)$ is connected.

  *(a)* show that $((z, x) = (z', x')) tilde.eq sum_(p : z = z') (trp_X (p) (x) = x')$.

  *(b)* show that $norm(Tot (X))$ holds iff $norm(X (sh))$ holds.

  *(c)* suppose $isTrans (X)$. let $(z, x), (z', x') : Tot (X)$. prove $norm((z, x) = (z', x'))$.

  *(d)* suppose $Tot (X)$ is connected. prove $isTrans (X)$.

  #hint(<h-transtot>)
] <p-transtot>

and now the lemma that makes transitive $G$-sets rigid.

#problem(title: [a map out of a transitive $G$-set is determined by one value])[
  let $X$ be a transitive $G$-set, $Y$ any $G$-set, $z : B G$ and $x : X (z)$. show that
  $ ev_x : Hom_G (X, Y) -> Y (z), quad phi |-> phi_z (x) $
  is injective, i.e. has propositional fibers.

  #hint(<h-evinj>)
] <p-evinj>

#problem(title: [free and transitive])[
  call a $G$-set $X$ *free* if for every $x : X (sh)$ the map $U G -> X (sh)$, $g |-> x star.op g$, is injective.

  *(a)* show that $L$ from @p-LR is free.

  *(b)* show that $L$ is transitive.

  *(c)* is $R$ free and transitive too?

  #hint(<h-Lfree>)
] <p-Lfree>

#line(length: 100%, stroke: 0.5pt + grey)
