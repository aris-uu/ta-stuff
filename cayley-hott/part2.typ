#import "lib.typ": *

= Part 2. homomorphisms are pointed maps

a group is a space with a base point. the natural maps between pointed spaces are pointed functions. what do they do to symmetries?

#problem(title: [functions act on paths])[
  let $f : A -> B$ and $a : A$.

  *(a)* show that $ap_f : (a = a) -> (f (a) = f (a))$ preserves $refl$, inverses and concatenation:
  $ ap_f (refl_a) = refl_(f (a)), quad ap_f (p^(-1)) = (ap_f (p))^(-1), quad ap_f (p dot q) = ap_f (p) dot ap_f (q). $

  *(b)* using R6, define a map $d : S^1 -> S^1$ with $d (base) equiv base$ and $ap_d (loop) = loop dot loop$. what is the induced map $ZZ tilde.eq (base = base) -> (base = base) tilde.eq ZZ$? is it injective? surjective?

  *(c)* using R6, univalence and @p-setaut(c), define $g : S^1 -> Set (Fin (2))$ with $g (base) equiv Fin (2)$ and $ap_g (loop) = ua (s)$, where $s$ is the swap. what is the induced map $ZZ -> U Sigma_2$? injective? surjective? what is its kernel?

  #hint(<h-apmap>)
] <p-apmap>

so a pointed function whose pointing path is $refl$ already gives a map on symmetries with all the structure that a "homomorphism" should preserve. but pointed maps in general are not pointed by $refl$.

#problem(title: [the effect of a pointed map on symmetries])[
  let $(f, phi) : (A, a) ->_* (B, b)$, so $phi : b = f (a)$. define
  $ Omega (f, phi) : (a = a) -> (b = b), quad Omega (f, phi) (p) :equiv phi dot ap_f (p) dot phi^(-1). $

  *(a)* check that this type-checks, and that when $phi equiv refl$ it is just $ap_f$.

  *(b)* show that $Omega (f, phi)$ preserves $refl$, inverses and concatenation.

  #hint(<h-omega>)
] <p-omega>

#definition(title: [definition (homomorphism)])[
  for groups $G$ and $H$, a *homomorphism* $f : Hom (G, H)$ is a pointed map $B f : (B G, sh) ->_* (B H, sh)$. its effect on symmetries is $U f :equiv Omega (B f) : U G -> U H$. by @p-omega, $U f$ preserves $refl$, inverses and concatenation. a homomorphism $f$ is an *isomorphism* if $B f$ is an equivalence.
]

#problem(title: [the pointing path is data])[
  let $tau : U Sigma_3$ and consider $(id, tau) : Hom (Sigma_3, Sigma_3)$, i.e. the identity function of $B Sigma_3 equiv Set (Fin (3))$ with the pointing path $tau : Fin (3) = id (Fin (3))$.

  *(a)* show that $U (id, tau) (sigma) = tau dot sigma dot tau^(-1)$.

  *(b)* show that $(id, refl) = (id, tau)$ is false when $tau$ is a transposition of $Fin (3)$.

  *(c)* two pointed maps with the same underlying function can be different homomorphisms. in what way is this the same phenomenon as in @p-shape?

  #hint(<h-pointing>)
] <p-pointing>

the next problem is the main technical lemma of chapter 4. it will be used again in chapter 5.

#problem(title: [pointed maps out of connected types into groupoids])[
  let $(X, x_0)$ be a pointed _connected_ type and $(Y, y_0)$ a pointed type with $Y$ a _groupoid_. we show that $(X ->_* Y)$ is a set. let $(f, phi), (g, gamma) : X ->_* Y$.

  *(a)* show that
  $ ((f, phi) = (g, gamma)) tilde.eq sum_(h : product_(x : X) (f (x) = g (x))) (phi dot h (x_0) = gamma). $

  *(b)* show that for each $x : X$ the type $f (x) = g (x)$ is a set. conclude that for $h, k : product_(x : X) (f (x) = g (x))$ we have $(h = k) tilde.eq product_(x : X) (h (x) = k (x))$ with every factor a proposition.

  *(c)* show that if $h, k$ are as in (b) and $h (x_0) = k (x_0)$ then $h = k$.

  *(d)* show that the evaluation map $product_(x : X) (f (x) = g (x)) -> (f (x_0) = g (x_0))$, $h |-> h (x_0)$, has propositional fibers.

  *(e)* conclude that $((f, phi) = (g, gamma))$ is a proposition, hence that $(X ->_* Y)$ is a set.

  #hint(<h-homset>)
] <p-homset>

#fact(title: [fact (hom is a set)])[
  if $(X, x_0)$ is pointed connected and $Y$ is a groupoid, then $(X ->_* Y)$ is a set. in particular $Hom (G, H)$ is a set for all groups $G, H$. we will use this lemma again in @p-factor, with $X equiv B G$ and $Y equiv Set$.
]

#problem(title: [homomorphisms out of the integers])[
  let $ZZ equiv (S^1, base)$ be the group of integers and $G$ any group. define
  $ ev : Hom (ZZ, G) -> U G, quad ev (f) :equiv U f (loop). $
  show that $ev$ is an equivalence. so a homomorphism out of $ZZ$ is the same thing as a single symmetry in $G$. (compare: a homomorphism out of a cyclic group is determined by the image of a generator, and any image is allowed.)

  #hint(<h-homz>)
] <p-homz>

#problem(title: [isomorphisms])[
  *(a)* show that a homomorphism $f : Hom (G, H)$ is an isomorphism if and only if $U f : U G -> U H$ is an equivalence (a bijection of sets).

  *(b)* let $X, Y : Set$ and $q : X = Y$. show that there is an isomorphism $Sigma_X -> Sigma_Y$ whose effect on $sigma : X tilde.eq X$ (via @p-setaut) is $idtoeqv (q) compose sigma compose idtoeqv (q)^(-1)$.

  #hint(<h-iso>)
] <p-iso>

#line(length: 100%, stroke: 0.5pt + grey)
