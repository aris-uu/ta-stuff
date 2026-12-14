#import "lib.typ": *

#pagebreak()
= appendix: hints

each hint points at the idea without carrying it out. try the problem first.

== part 1

#hintfor(<p-loops>)[(a) path induction on the path; the endpoint is free, so reduce to the case where the path is $refl$. (b) the laws in (a) are elements of identity types inside $a = a$. ask whether two different witnesses of one law could exist, and in what kind of type that cannot happen.] <h-loops>

#hintfor(<p-sets>)[(a) identity types of a set are propositions, so $a = a$ is a proposition; it has the element $refl_a$. (b) this is the definition of groupoid. (c) look at the loop types of $S^1$ (R6) and of $Set (Fin (2))$ (@p-setaut).] <h-sets>

#hintfor(<p-comp>)[(a) by R2, $((a, lr(|refl|)) = (x, s)) tilde.eq (a = x)$, and $norm(a = x)$ is what you are given. (b) R2 again: the second components are propositions. (c) (b) identifies the identity types of $A_a$ with identity types of $A$. (d) for the inverse send $x$ to $(x, c_x)$, with $c_x : norm(a = x)$ coming from connectedness.] <h-comp>

#hintfor(<p-grpd>)[$==>$ is the definition. for $arrow.l.double$: $isSet (x = y)$ is a proposition. apply R3 twice: first in $y$ with $x equiv a$ (the base case is the hypothesis), then in $x$.] <h-grpd>

#hintfor(<p-setaut>)[(a) $Set$ is a groupoid (R2) and $Set (X)$ is the component of $X$ (@p-comp); for connectedness use @p-comp(a). (b) identity types in $Set (X)$ are identity types in $Set$ (R2), and by univalence $(X = X) tilde.eq (X tilde.eq X)$; for composition use $ua (e' compose e) = ua (e) dot ua (e')$. (c) exercise 2.13.3 for two elements; count permutations for three.] <h-setaut>

#hintfor(<p-prod>)[(a) a pair is merely equal to the base pair as soon as each coordinate is merely equal to its base point. identity types of products are products of identity types (R2). (b) the same fact.] <h-prod>

#hintfor(<p-shape>)[(a) use $c_(gamma^(-1))$ as the inverse and path algebra from @p-loops; or do path induction on $gamma$ (the endpoint $z$ is free). (b) take $u :equiv gamma dot gamma'^(-1)$. (c) R3 proves propositions only, and $norm(sh = z)$ is a proposition: you cannot extract $gamma$ from it.] <h-shape>

#line(length: 100%, stroke: 0.5pt + grey)

== part 2

#hintfor(<p-apmap>)[(a) path induction. (b) apply R6 with $A :equiv S^1$ and the loop $loop dot loop$; for the induced map on $ZZ$ use (a). (c) apply R6 with $A :equiv Set (Fin (2))$ and the loop that @p-setaut(b) assigns to the swap; then $loop^n |-> s^n$.] <h-apmap>

#hintfor(<p-omega>)[(a) $phi : b = f (a)$, so $phi^(-1) : f (a) = b$. (b) generalize: for every $b'$ and $phi : b' = f (a)$ define $Omega_phi (p) :equiv phi dot ap_f (p) dot phi^(-1) : b' = b'$, and prove the three laws for all such $phi$. now do path induction on $phi$ (the endpoint $b'$ is free); the case $phi equiv refl$ is @p-apmap(a).] <h-omega>

#hintfor(<p-pointing>)[(a) $ap_(id) (sigma) = sigma$, by path induction. (b) if $(id, refl) = (id, tau)$, apply $U$ to both sides to get $sigma = tau dot sigma dot tau^(-1)$ for all $sigma$, i.e. $sigma dot tau = tau dot sigma$. loops in $B Sigma_3$ are permutations (@p-setaut(b)); pick two transpositions of $Fin (3)$ that do not commute and evaluate at a point. (c) look at @p-shape(b).] <h-pointing>

#hintfor(<p-homset>)[(a) R2 for paths in $Sigma$-types and funext; show by path induction on $h : f = g$ that transport in the family $f |-> (y_0 = f (x_0))$ sends $phi$ to $phi dot happly (h) (x_0)$. (b) $Y$ is a groupoid, and R2. (c) apply R3 to the family $x |-> (h (x) = k (x))$, whose values are propositions by (b). (d) take $(h, e)$ and $(k, e')$ in the fiber over $c$; (c) gives $h = k$, and the remaining identification lives in a set. (e) rewrite the condition in (a) as $h (x_0) = phi^(-1) dot gamma$.] <h-homset>

#hintfor(<p-homz>)[by R6, $(S^1 -> B G) tilde.eq sum_(z : B G) (z = z)$. now $sum_(f) (sh = f (base))$ can be rewritten as $sum_(z) sum_(phi : sh = z) (z = z)$, which collapses to $(sh = sh)$ by R1. finally check that the composite sends $(f, phi)$ to $phi dot ap_f (loop) dot phi^(-1) = U f (loop)$.] <h-homz>

#hintfor(<p-iso>)[(a) R4(4), noting that $U f equiv Omega (B f)$, and that an equivalence of sets is a bijection. (b) do path induction on $q$ (the endpoint $Y$ is free); in the case $q equiv refl$ take the identity; compute $U$ by induction too.] <h-iso>

#line(length: 100%, stroke: 0.5pt + grey)

== part 3

#hintfor(<p-trpid>)[path induction on $p$: the endpoint $x'$ is free, so reduce to $p equiv refl_x$ and use the unit law for $q$.] <h-trpid>

#hintfor(<p-trpaction>)[(a) path induction. (b) apply (a) with $q :equiv p^(-1)$ and use the inverse laws of @p-loops. (c) assemble. the codomain $X (sh) tilde.eq X (sh)$ is $U Sigma_(X (sh))$ by @p-setaut, which needs $X (sh)$ to be a set.] <h-trpaction>

#hintfor(<p-zsets>)[(a) R6 with $A :equiv Set$, then univalence. (b) $trp_X (loop) = idtoeqv (ap_X (loop)) = sigma$, then use @p-trpaction(a) for $loop^n$.] <h-zsets>

#hintfor(<p-LR>)[(a) $B G$ is a groupoid. (b) @p-trpid(a) and (b). (c) inversion is an equivalence $(sh = z) tilde.eq (z = sh)$ for each $z$; use funext and univalence.] <h-LR>

#hintfor(<p-gsethom>)[(a) pointed maps out of a connected type land in the component: from $norm(t = x)$ and $phi : b = f (t)$ get $norm(b = f (x))$, a proposition; the first projection $B_b -> B$ is an embedding because its fibers are propositions. (b) swap the order of summation in $sum_b sum_f (b = f (t))$ and contract $sum_b (b = f (t))$ with R1. (c) take $T :equiv B G$, $B :equiv Set$, and recognize $Set_S$ as $B Sigma_S$ of @p-setaut. (d) $trp_X (g) = idtoeqv (ap_X (g))$, by path induction.] <h-gsethom>

#hintfor(<p-equivar>)[path induction on $p$: the endpoint $z'$ is free. for (b) take $z equiv z' equiv sh$. the reason is naturality: $phi$ is a section of a family of maps, and transport is how families act on paths.] <h-equivar>

#hintfor(<p-transforms>)[$==>$ is immediate from the second component of $isTrans$. for $arrow.l.double$, unpack the mere existence (the goal is a proposition): from $x_0$ with $norm(x_0 star.op g = y)$ for all $y$, given $x, y$ get $g, g'$ with $x_0 star.op g = x$ and $x_0 star.op g' = y$, and use @p-trpaction for $g^(-1) dot g'$. (b) a mere existence has no content to extract; a function would be a section.] <h-transforms>

#hintfor(<p-transtot>)[(a) R2. (b) $==>$: unpack $(z, x)$, use $norm(sh = z)$ and transport $x$ to $X (sh)$. (c) the claim is a proposition about $z, z', x, x'$, so by R3 and truncation we may assume paths $gamma : sh = z$ and $gamma' : sh = z'$; move $x$ and $x'$ back to $X (sh)$ with $gamma^(-1)$, $gamma'^(-1)$, use $isTrans$, and then compose the resulting $p$ with $gamma, gamma'$, computing the transport with @p-trpaction(a). (d) apply connectedness to $(sh, x)$ and $(sh, y)$ and use (a).] <h-transtot>

#hintfor(<p-evinj>)[by funext, $phi = psi$ is $product_(z') product_(x') (phi_(z') (x') = psi_(z') (x'))$, and each factor is an identity type in the set $Y (z')$. given $(z', x')$ use @p-transtot to get merely $p : z = z'$ with $trp_X (p) (x) = x'$; then compute with @p-equivar.] <h-evinj>

#hintfor(<p-Lfree>)[(a) cancel on the left using @p-loops. (b) $Tot (L) = sum_z (sh = z)$ is contractible (R1), hence connected; apply @p-transtot. (c) $R = L$ by @p-LR(c); be careful what it means to transport a property along an identification of $G$-sets.] <h-Lfree>

#line(length: 100%, stroke: 0.5pt + grey)

== part 4

#hintfor(<p-degree>)[(a) $Omega d_n (loop^m) = ap_(d_n) (loop)^m = loop^(n m)$ by @p-apmap(a) and R6. (b) $ap$ of a constant function sends everything to $refl$. (c) send $tt$ to $base$; the loop type of $1$ is contractible.] <h-degree>

#hintfor(<p-mono>)[(a) $c (r) :equiv phi dot r dot phi^(-1)$ is an equivalence; the fiber of $c compose g$ over $u$ is equivalent to the fiber of $g$ over $c^(-1) (u)$. (b) R4(2) with $A :equiv B G$, $a :equiv sh$, $f :equiv B f$, combined with (a). (c) for $arrow.double$, two elements $(a, e), (a', e')$ of one fiber give $u (a) = u (a')$, hence $a = a'$, and the remaining identification is in a set. for $arrow.l.double$ use the fiber over $u (a)$.] <h-mono>

#hintfor(<p-ex-sigma>)[(a) $+ 1$ preserves sets, and $ap_((-) + 1)$ turns $norm(Fin (n) = Y)$ into $norm(Fin (n + 1) = Y + 1)$. (b) by univalence write the equivalence as $idtoeqv (q)$ and do path induction on $q$. (c) apply both sides of $e + id_1 = e' + id_1$ to $inl (x)$ and use that $inl$ is injective, then funext.] <h-ex-sigma>

#hintfor(<p-ex-prod>)[(a) $ap$ along $z |-> (z, sh)$ of $p$ is the pair $(p, refl_sh)$, by path induction on $p$. (b) the fiber over $(z, w)$ is $sum_(z') ((z', sh) = (z, w))$, which is equivalent to $sum_(z') (z' = z) times (sh = w)$; contract with R1.] <h-ex-prod>

#hintfor(<p-ex-triv>)[(a) $(tt = tt)$ is contractible, so there is exactly one fiber of $U !$, and it is equivalent to $U G$. (b) $arrow.l.double$ is easy. for $==>$ show $B G$ is a proposition: for $z, z'$ the type $z = z'$ is merely inhabited, and when inhabited it is equivalent to $U G$ by @p-shape, hence a proposition; a proposition that is merely inhabited is inhabited. (c) try $ZZ$.] <h-ex-triv>

#hintfor(<p-pointing-mono>)[(a) as in @p-omega with $phi :equiv ua (epsilon)$. (b) $subset.eq$: $(sigma + id_1) (inr (tt)) = inr (tt)$. $supset.eq$: if $pi (k) = k$ then $epsilon pi epsilon^(-1)$ fixes $inr (tt)$; case analysis on the coproduct shows that it sends each $inl (x)$ to some $inl (x')$, which defines $sigma$. (c) $Fin (3)$ has decidable equality, so compose $epsilon$ with a transposition to realize any $k$. (d) path induction on the identification in the $Sigma$-type.] <h-pointing-mono>

#hintfor(<p-sub2mono>)[(a) by @p-transtot(a) the identity types of $Tot (X)$ are sums of sets over the set $(z = z')$, and connectedness is @p-transtot. (b) by R5 the fiber of $pr_1$ over $z$ is $X (z)$, then use @p-mono. (c) apply @p-transtot(a) with $(z, x) equiv (z', x') equiv (sh, x)$.] <h-sub2mono>

#hintfor(<p-mono2sub>)[(a) the fibers of a set bundle are sets, which is what @p-mono says about a monomorphism. (b) $Tot (X_i) tilde.eq B H$ by R5, so it is connected; apply @p-transtot. (c) $(sh, phi^(-1))$.] <h-mono2sub>

#hintfor(<p-inverse>)[(a) by R5, $fib_(pr_1) (z) tilde.eq X (z)$ for each $z$; use funext and univalence to identify the families, and follow the point along. (b) R5 gives $Tot (X_i) tilde.eq B H$, under which $pr_1$ corresponds to $B i$; identifications of pointed types and pointed maps come from univalence. (c) put (a) and (b) together.] <h-inverse>

#line(length: 100%, stroke: 0.5pt + grey)

== part 5

#hintfor(<p-torsor>)[(a) as in @p-LR. (b) R3: the statement is a proposition in $z$, and at $z equiv sh$ use $lr(|refl|)$. (c) $isTrans$ and $isFree$ are propositions, so by (b) they transfer from $P_sh = L$, whose properties are @p-Lfree. (d) $GSet$ is a groupoid because $Set$ is (R2); $Torsor_G$ is a subtype. two torsors $X, Y$ satisfy $norm(P_sh = X)$ and $norm(P_sh = Y)$, hence $norm(X = Y)$.] <h-torsor>

#hintfor(<p-yoneda1>)[(a) the inverse sends $t$ to $(w, q) |-> trp_T (q) (t)$. one composite is checked by based path induction (R1), the other by funext. (b) use @p-trpid(a). (c) $q |-> r dot q$ has inverse $q |-> r^(-1) dot q$.] <h-yoneda1>

#hintfor(<p-yoneda2>)[(a) funext, then univalence for sets. (b) combine (a) with @p-yoneda1(c) and the inversion $(z = y) tilde.eq (y = z)$. (c) path induction on $p$ (the endpoint $z$ is free). (d) a function with an equivalence $E$ as left inverse is an equivalence.] <h-yoneda2>

#hintfor(<p-bgtors>)[(a) both types are pointed connected groupoids by @p-comp, @p-grpd and @p-torsor. (b) $Omega P_(-)$ is $ap_P$ followed by the equivalence from @p-comp(b); apply @p-yoneda2.] <h-bgtors>

#hintfor(<p-freetrans>)[$==>$: both properties are propositions and torsors are merely $P_sh = L$; use @p-Lfree. $arrow.l.double$: the goal $norm(P_sh = X)$ is a proposition, so assume $x : X (sh)$. define $theta_z : (sh = z) -> X (z)$ by $q |-> trp_X (q) (x)$. showing $theta_z$ is an equivalence is a proposition, so by R3 reduce to $z equiv sh$, where $theta_sh (g) = x star.op g$ is injective (free) and merely surjective (transitive); an injective map of sets with mere preimages is an equivalence. conclude with funext and univalence.] <h-freetrans>

#line(length: 100%, stroke: 0.5pt + grey)

== part 6

#hintfor(<p-rho>)[(a) $B G$ is a groupoid; for the truncation use R3 (a proposition in $z$; at $z equiv sh$ use $lr(|refl|)$). (c) the homomorphism attached to a $G$-set $X$ is $X$ itself regarded as a pointed map (@p-gsethom); compare with $R$.] <h-rho>

#hintfor(<p-urho>)[$Omega rho (p) = ap_(B rho) (p)$ since the pointing path is $refl$. applying $pr_1$ gives $ap_(z |-> (z = sh)) (p)$, and $idtoeqv$ of that is transport in $z |-> (z = sh)$, computed in @p-trpid(b). use @p-setaut(b) for the identification of loops with equivalences.] <h-urho>

#hintfor(<p-direct>)[evaluate $U rho (p)$ and $U rho (p')$ at $refl_sh$.] <h-direct>

#hintfor(<p-fiber>)[(a) drop the truncation component using R2; the second component of $B rho (z)$ is a proposition. (b) R2 for paths in $Sigma$-types; transport in $z |-> (S_0 = (z = sh))$ along $p$ is concatenation with $ap (p)$, and after $idtoeqv$ this is $p^(-1) dot (-)$ by @p-trpid(b). (c) $isProp$ is a proposition, so the whole family is a family of propositions. (d) the equation of equivalences in (b) is an equation between functions: evaluate it. at the end, the second component is an identification in a set. (e) $isSet (F)$ means all identity types of $F$ are propositions.] <h-fiber>

#hintfor(<p-factor>)[(a) $P_z (sh) equiv (z = sh)$; the truncation component of $ev_sh$ comes from the truncation in $Torsor_G$. (b) the fiber of $g compose e$ for an equivalence $e$ is equivalent to the fiber of $g$. (c) drop the proposition $norm(P_sh = X)$. (d) @p-homset with $X :equiv B G$ connected and $Y :equiv Set$ a groupoid (R2). (e) subtypes of sets are sets.] <h-factor>

#hintfor(<p-image>)[$==>$: associativity of concatenation. $arrow.l.double$: set $q :equiv refl_sh$ to get $pi (r) = pi (refl_sh) dot r$, and recognize this as $U rho (p)$ for $p :equiv pi (refl_sh)^(-1)$.] <h-image>

#hintfor(<p-finite>)[an equivalence $UG tilde.eq Fin (n)$ is, by univalence, a path $q : U G = Fin (n)$. do path induction on $q$ with the right endpoint free: it suffices to give a monomorphism $G -> Sigma_S$ for $S equiv U G$, which is $rho$; for the transport use @p-iso(b).] <h-finite>

#hintfor(<p-faithful>)[(a) $U f_X (g) = trp_X (g)$ by @p-gsethom(d), and @p-mono(c). (b) if $trp_X (g) = trp_X (g')$, evaluate at the point $x$. (c) under @p-gsethom, the $G$-set $St$ corresponds to the pointed map $z |-> (St (z), dots)$, which is the identity of $Set (Fin (3))$ pointed by $refl$. (d) a transposition fixes a point of $Fin (3)$.] <h-faithful>
