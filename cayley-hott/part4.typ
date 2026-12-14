#import "lib.typ": *

= Part 4. subgroups and monomorphisms

what is a subgroup of $ZZ$? the circle suggests an answer.

#problem(title: [maps from circles to the circle])[
  for $n >= 1$ let $d_n : S^1 -> S^1$ be given by R6 with $d_n (base) equiv base$ and $ap_(d_n) (loop) = loop^n$ (the $n$-fold concatenation of $loop$).

  *(a)* show that $U d_n : ZZ -> ZZ$ is multiplication by $n$. is it injective? what is its image?

  *(b)* for $n = 0$ the same recipe gives the constant map. what is $U d_0$? is it injective?

  *(c)* let $1$ denote the unit type, pointed at $tt$; it is a pointed connected groupoid (the *trivial group*). find a homomorphism $1 -> ZZ$ whose $U$ is injective with image $\{refl_base\}$.

  #hint(<h-degree>)
] <p-degree>

so the symmetries "$n ZZ$" are picked out by an _injective_ homomorphism, and so is the subgroup $\{0\}$ (but the latter by a homomorphism from the trivial group, not from $ZZ$).

#problem(title: [injective on symmetries versus set bundle])[
  let $f : Hom (G, H)$, with classifying map $B f : B G -> B H$.

  *(a)* show that $U f = c compose ap_(B f)$ for an equivalence $c$, and hence that the fibers of $U f$ are equivalent to the fibers of $ap_(B f) : (sh = sh) -> (B f (sh) = B f (sh))$.

  *(b)* show that all fibers of $U f$ are propositions if and only if all fibers of $B f$ are sets.

  *(c)* for a function $u : A -> B$ between _sets_, show that all fibers of $u$ are propositions if and only if $u$ is injective, in the sense $u (a) = u (a') -> a = a'$.

  #hint(<h-mono>)
] <p-mono>

#definition(title: [definition (monomorphism)])[
  a homomorphism $f : Hom (G, H)$ is a *monomorphism*, $isMono (f)$, if $U f$ is injective (all fibers of $U f$ are propositions). by @p-mono this holds exactly when $B f : B G -> B H$ is a set bundle. the type of monomorphisms into $G$ is
  $ Mono (G) :equiv sum_(H : Grp) sum_(i : Hom (H, G)) isMono (i). $
  by "a subgroup of $G$" we will mean a monomorphism $H -> G$; the next problems show this agrees with the other natural meaning.
]

#problem(title: [permutation groups include into bigger ones])[
  let $n : NN$ and $Fin (n + 1) equiv Fin (n) + 1$. define $B i : Set (Fin (n)) -> Set (Fin (n + 1))$ by $(Y, t) |-> (Y + 1, t')$ (here $t'$ is obtained from $t$ by applying $(-) + 1$ inside the truncation), pointed by $refl$.

  *(a)* check that $B i$ is well defined.

  *(b)* show that for $e : Y tilde.eq Y'$ we have $ap_((-) + 1) (ua (e)) = ua (e + id_1)$. conclude that, under @p-setaut(b), $U i (sigma) = sigma + id_1$.

  *(c)* show that $U i$ is injective, so $i : Sigma_n -> Sigma_(n+1)$ is a monomorphism.

  #hint(<h-ex-sigma>)
] <p-ex-sigma>

#problem(title: [the first inclusion into a product])[
  let $G, H$ be groups and $B i : B G -> B G times B H$, $B i (z) :equiv (z, sh)$, pointed by $refl$.

  *(a)* show that under @p-prod(b), $U i (p) = (p, refl_sh)$, and conclude that $i$ is a monomorphism.

  *(b)* second proof: compute the fiber of $B i$ over $(z, w) : B G times B H$ and show it is a set, without using @p-mono.

  #hint(<h-ex-prod>)
] <p-ex-prod>

#problem(title: [a homomorphism that is not a monomorphism])[
  let $G$ be a group and $B ! : B G -> 1$ the constant map, pointed by the unique path $tt = tt$.

  *(a)* show that $!$ is a monomorphism if and only if $U G$ is contractible.

  *(b)* show that $U G$ is contractible if and only if $B G$ is contractible. (we then call $G$ *trivial*.)

  *(c)* find a nontrivial group $G$ and say what is the fiber of $B !$ over $tt$ in that case.

  #hint(<h-ex-triv>)
] <p-ex-triv>

#problem(title: [the pointing path decides which subgroup])[
  keep the notation of @p-ex-sigma. for an equivalence $epsilon : Fin (n + 1) tilde.eq Fin (n) + 1$ the path $ua (epsilon) : Fin (n + 1) = B i (Fin (n))$ points $B i$, giving a homomorphism $i_epsilon :equiv (B i, ua (epsilon)) : Hom (Sigma_n, Sigma_(n+1))$.

  *(a)* show that $U i_epsilon (sigma) = epsilon^(-1) compose (sigma + id_1) compose epsilon$.

  *(b)* let $k :equiv epsilon^(-1) (inr (tt))$. show that the image of $U i_epsilon$ is exactly the set of permutations $pi$ of $Fin (n + 1)$ with $pi (k) = k$.

  *(c)* let $n = 2$. show that the three possible values of $k$ occur, and that the three images are three different two-element subsets of $U Sigma_3$.

  *(d)* show that if $(H, i) = (H', i')$ in $Mono (G)$, then $U i$ and $U i'$ have the same image in $U G$. conclude that the three monomorphisms $(Sigma_2, i_epsilon)$ of (c) are pairwise different elements of $Mono (Sigma_3)$, although they have the same underlying function $B i$.

  #hint(<h-pointing-mono>)
] <p-pointing-mono>

#line(length: 100%, stroke: 0.5pt + grey)

now we show that a monomorphism into $G$ is the same thing as a pointed transitive $G$-set. let
$ Sub (G) :equiv sum_(X : GSet) X (sh) times isTrans (X). $

#problem(title: [from a pointed transitive $G$-set to a monomorphism])[
  let $(X, x, t) : Sub (G)$.

  *(a)* show that $(Tot (X), (sh, x))$ is a pointed connected groupoid. call the corresponding group $H_X$.

  *(b)* the first projection $pr_1 : Tot (X) -> B G$ with pointing path $refl_sh$ is a homomorphism $i_X : Hom (H_X, G)$. show that it is a monomorphism.

  *(c)* show that $U H_X tilde.eq sum_(g : U G) (x star.op g = x)$ and that $U i_X$ is the first projection. so the image of $U i_X$ is "the symmetries that fix $x$".

  #hint(<h-sub2mono>)
] <p-sub2mono>

#problem(title: [from a monomorphism to a pointed transitive $G$-set])[
  let $(H, i) : Mono (G)$, with pointing path $phi : sh = B i (sh)$. define $X_i (z) :equiv fib_(B i) (z) equiv sum_(w : B H) (B i (w) = z)$.

  *(a)* show that $X_i$ is a $G$-set.

  *(b)* show that $X_i$ is transitive.

  *(c)* find a point $x_i : X_i (sh)$ built from $phi$.

  #hint(<h-mono2sub>)
] <p-mono2sub>

#problem(title: [the two constructions are inverse])[
  *(a)* let $(X, x, t) : Sub (G)$. show that $X_(i_X) = X$ as $G$-sets, and that under this identification $x_(i_X)$ corresponds to $x$.

  *(b)* let $(H, i) : Mono (G)$. show that $(H_(X_i), i_(X_i)) = (H, i)$ in $Mono (G)$.

  *(c)* conclude that $Sub (G) tilde.eq Mono (G)$.

  #hint(<h-inverse>)
] <p-inverse>

#fact(title: [fact (subgroups)])[
  $Sub (G) tilde.eq Mono (G)$. a pointed transitive $G$-set $(X, x)$ and the monomorphism $H_X -> G$ carry the same information; the underlying group $H_X$ is the group of symmetries of $G$ that fix $x$. both are what the book calls a *subgroup* of $G$. (this is lemma 5.3.18.)
]

#line(length: 100%, stroke: 0.5pt + grey)
