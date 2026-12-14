#import "lib.typ": *

= Part 6. cayley's theorem

classically: every group embeds in the symmetric group on its own underlying set. in our language "embeds" is "is a monomorphism", the symmetric group on a set $S$ is $Sigma_S$, and the underlying set of $G$ is $U G$. so the statement to aim at is: _there is a monomorphism $G -> Sigma_(U G)$_. we already own the ingredients: the regular $G$-set from @p-LR, the dictionary of @p-gsethom between $G$-sets and homomorphisms into permutation groups, and the three technical results: @p-mono, @p-homset, @p-bgtors.

#problem(title: [the regular representation])[
  let $G$ be a group. recall that $U G$ is a set, so $Sigma_(U G)$ makes sense and $B Sigma_(U G) equiv Set (U G)$.

  *(a)* show that for every $z : B G$ the type $(z = sh)$ is a set and $norm(U G = (z = sh))$ holds.

  *(b)* conclude that $B rho (z) :equiv ((z = sh), lr(|dots|))$ defines a map $B rho : B G -> Set (U G)$. point it by $refl$. the resulting homomorphism $rho : Hom (G, Sigma_(U G))$ is called the *regular representation*.

  *(c)* show that $rho$ is the homomorphism attached to the $G$-set $R$ of @p-LR by @p-gsethom.

  #hint(<h-rho>)
] <p-rho>

#problem(title: [what does $rho$ do to a symmetry?])[
  show that for $p : U G$, under the equivalence $U Sigma_(U G) tilde.eq (U G tilde.eq U G)$ of @p-setaut(b),
  $ U rho (p) = (q |-> p^(-1) dot q). $

  #hint(<h-urho>)
] <p-urho>

#problem(title: [cayley, the direct way])[
  show that $U rho : U G -> U Sigma_(U G)$ is injective. conclude that $rho$ is a monomorphism.

  #hint(<h-direct>)
] <p-direct>

#fact(title: [theorem (cayley)])[
  for every group $G$ the regular representation $rho : Hom (G, Sigma_(U G))$ is a monomorphism. "any symmetry is a symmetry in $Set$": every symmetry in $G$ is, injectively and compatibly with composition, a permutation of the set $U G$ (namely $q |-> p^(-1) dot q$).
]

@p-direct is a perfectly good proof. it computes $U rho$ and reads injectivity off at $refl$. but the book proves the theorem differently, for a reason: the proof that follows works for much more than the regular representation (see @p-faithful), and it is one of the first places where the yoneda lemma does real work. we give both of the book's proofs.

#problem(title: [cayley, via the fibers of $B rho$ (remark 5.6.2)])[
  by @p-mono it suffices to show that $B rho : B G -> Set (U G)$ is a set bundle. let $S :equiv (S_0, s) : Set (U G)$.

  *(a)* show that $fib_(B rho) (S) tilde.eq sum_(z : B G) (S_0 = (z = sh))$.

  *(b)* let $(z_1, phi_1), (z_2, phi_2)$ be two elements of this type. regarding the $phi_i$ as equivalences $S_0 tilde.eq (z_i = sh)$, show that
  $ ((z_1, phi_1) = (z_2, phi_2)) tilde.eq sum_(p : z_1 = z_2) (phi_2 = (p^(-1) dot (-)) compose phi_1). $

  *(c)* show that the family of propositions "$product_(phi_1) product_((z_2, phi_2)) isProp (((z_1, phi_1) = (z_2, phi_2)))$" over $z_1 : B G$ is a family of propositions, so by R3 we may assume $z_1 equiv sh$.

  *(d)* assume $z_1 equiv sh$. evaluate the condition in (b) at $phi_1^(-1) (refl_sh)$ to show $p = (phi_2 (phi_1^(-1) (refl_sh)))^(-1)$. conclude that $((z_1, phi_1) = (z_2, phi_2))$ is a proposition.

  *(e)* conclude that the fibers of $B rho$ are sets.

  #hint(<h-fiber>)
] <p-fiber>

#problem(title: [cayley, via torsors (theorem 5.6.1)])[
  *(a)* define $ev_sh : Torsor_G -> Set (U G)$ by $(X, t) |-> (X (sh), t')$, for a suitable $t'$, pointed by $refl$ (note $P_sh (sh) equiv U G$). show that $B rho = ev_sh compose P_(-)$.

  *(b)* show that $fib_(B rho) (S) tilde.eq fib_(ev_sh) (S)$ for each $S : Set (U G)$. (call back @p-bgtors.)

  *(c)* write $S equiv (S_0, s)$. show that $fib_(ev_sh) (S)$ is a subtype of $(B G ->_* (Set, S_0))$.

  *(d)* show that $(B G ->_* (Set, S_0))$ is a set. (call back @p-homset.)

  *(e)* conclude that $B rho$ is a set bundle, hence $rho$ is a monomorphism.

  #hint(<h-factor>)
] <p-factor>

#problem(title: [what each proof used])[
  for each of the three proofs of cayley's theorem (@p-direct, @p-fiber, @p-factor), list the earlier problems and recalls it uses. where does connectedness of $B G$ enter in each? which proofs compute something explicit, and which prove a property abstractly? which of them adapts to an arbitrary faithful $G$-set (see @p-faithful)?
] <p-compare>

#problem(title: [which permutations are of the form $U rho (p)$?])[
  let $pi : U G tilde.eq U G$. show that $pi$ is in the image of $U rho$ if and only if
  $ pi (q dot r) = pi (q) dot r quad "for all" r, q : U G. $
  (the permutations that commute with all right multiplications. compare: classically these are exactly the left multiplications, and indeed $U rho (p)$ is left multiplication by $p^(-1)$.)

  #hint(<h-image>)
] <p-image>

#problem(title: [finite groups])[
  let $G$ be a group with $U G$ equivalent to $Fin (n)$. show that there is a monomorphism $G -> Sigma_n$.

  #hint(<h-finite>)
] <p-finite>

#problem(title: [cayley is not always the best embedding])[
  *(a)* let $X$ be a $G$-set and $f_X : Hom (G, Sigma_(X (sh)))$ the homomorphism attached to it by @p-gsethom. show that $f_X$ is a monomorphism if and only if the action is *faithful*: $g |-> trp_X (g)$ is injective.

  *(b)* show that a free $G$-set (with $X (sh)$ inhabited) is faithful. deduce yet another proof of cayley's theorem from @p-Lfree and @p-LR.

  *(c)* let $G equiv Sigma_3$ and let $St : B Sigma_3 -> Set$ be the first projection $Set (Fin (3)) -> Set$. show that $f_(St)$ is the identity homomorphism of $Sigma_3$; so $Sigma_3$ is a subgroup of $Sigma_3$ in a way that uses a $3$-element set, whereas cayley's embedding uses a $6$-element set.

  *(d)* which hypothesis of (b) does $St$ fail?

  #hint(<h-faithful>)
] <p-faithful>

#line(length: 100%, stroke: 0.5pt + grey)
