# group actions and cayley's theorem: a guided discovery

*in the style of bogart's* combinatorics through guided discovery. *a classical warmup for chapter 5 of the symmetry book.*

## how to use this document

almost everything here is a problem. exposition appears only after the problems that force it, so work in order. the target is cayley's theorem, reached through $G$-sets, orbits and stabilizers, transitive $G$-sets, equivariant maps, and the dictionary between subgroups and pointed transitive $G$-sets.

hints are collapsible. try a problem without the hint first. there are no solutions, on purpose. when a problem says "call back", name the earlier problem you are using.

**what you need to already know.** a first course in abstract algebra: groups, subgroups, homomorphisms, kernels, normal subgroups, left cosets, lagrange's theorem, and the first isomorphism theorem. nothing else is assumed. no type theory, no category theory: every new notion is built from scratch with plain sets and functions.

**conventions.** $G$ is a group with identity $e$. for a set $X$, $\mathrm{Sym}(X)$ is the group of bijections $X \to X$ under composition, $(\sigma\tau)(x) = \sigma(\tau(x))$. for $H \le G$, the left coset of $k \in G$ is $kH = \{kh : h \in H\}$, and $G/H$ is the set of left cosets. all actions are *left* actions.

---

## Part 1. what is an action?

###### Problem 1

let $G$ be a group and $X$ a set, and consider a map $G \times X \to X$, $(g,x) \mapsto g \cdot x$. two properties one might ask of it:

* **(A)** $e \cdot x = x$ for all $x \in X$;
* **(B)** $g \cdot (h \cdot x) = (gh) \cdot x$ for all $g, h \in G$, $x \in X$.

for each map below, decide whether (A) and (B) hold.

**(a)** $G = S_n$, $X = \{1, \dots, n\}$, $\sigma \cdot x = \sigma(x)$.

**(b)** $G = (\mathbb{Z}, +)$, $X = \mathbb{Z}$, $n \cdot x = x + n$.

**(c)** $G = (\mathbb{Z}, +)$, $X = \mathbb{Z}$, $n \cdot x = nx$.

**(d)** $G$ arbitrary, $X = G$, $g \cdot x = gx$.

**(e)** $G$ arbitrary, $X = G$, $g \cdot x = xg$. for which groups $G$ does (B) hold?

**(f)** $G$ arbitrary, $X = G$, $g \cdot x = xg^{-1}$.

**(g)** $G$ arbitrary, $X = G$, $g \cdot x = gxg^{-1}$.

**(h)** $G$ arbitrary, $X$ arbitrary, $g \cdot x = x$.

###### Problem 2

suppose $\cdot$ satisfies (A) and (B). for $g \in G$ define $\lambda_g : X \to X$ by $\lambda_g(x) = g \cdot x$. show that each $\lambda_g$ is a bijection and that $\lambda_g^{-1} = \lambda_{g^{-1}}$.

<details><summary>Hint</summary>
apply (B) to the pair $(g, g^{-1})$ and to the pair $(g^{-1}, g)$, then use (A).
</details>

###### Problem 3

continuing Problem 2, show that $g \mapsto \lambda_g$ is a group homomorphism $G \to \mathrm{Sym}(X)$.

###### Problem 4

conversely, let $\phi : G \to \mathrm{Sym}(X)$ be any homomorphism. define $g \cdot x := \phi(g)(x)$. show that this satisfies (A) and (B).

###### Problem 5

show that the constructions of Problems 3 and 4 are inverse to each other. that is, show that there is a bijection

$$\{\text{maps } G \times X \to X \text{ satisfying (A) and (B)}\} \;\longleftrightarrow\; \mathrm{Hom}(G, \mathrm{Sym}(X)).$$

> a map satisfying (A) and (B) is the same thing as a homomorphism $G \to \mathrm{Sym}(X)$. record this.

**Definition.** an *action* of $G$ on $X$ is a map $G \times X \to X$ satisfying (A) and (B), equivalently a homomorphism $G \to \mathrm{Sym}(X)$. a set $X$ equipped with an action of $G$ is a *$G$-set*. from now on we write $gx$ for $g \cdot x$.

###### Problem 6

let $H$ be any group. show that for each $h \in H$ there is exactly one homomorphism $\phi : \mathbb{Z} \to H$ with $\phi(1) = h$. conclude that an action of $\mathbb{Z}$ on a set $X$ is the same thing as a single permutation $\sigma \in \mathrm{Sym}(X)$, and every permutation arises. what does the action $n \cdot x$ look like in terms of $\sigma$?

###### Problem 7

let $n \ge 1$. show that an action of $\mathbb{Z}/n\mathbb{Z}$ on $X$ is the same thing as a permutation $\sigma \in \mathrm{Sym}(X)$ with $\sigma^n = \mathrm{id}_X$.

<details><summary>Hint</summary>
a homomorphism out of $\mathbb{Z}/n\mathbb{Z}$ is a homomorphism out of $\mathbb{Z}$ that kills $n$. call back Problem 6.
</details>

###### Problem 8

for an action of $G$ on $X$, let $K = \{g \in G : gx = x \text{ for all } x \in X\}$.

**(a)** show that $K$ is the kernel of the homomorphism $G \to \mathrm{Sym}(X)$ from Problem 3. in particular $K \trianglelefteq G$.

**(b)** call the action *faithful* if $K = \{e\}$. show that the action is faithful if and only if $G \to \mathrm{Sym}(X)$ is injective.

**(c)** which of the actions in Problem 1 are faithful?

###### Problem 9

let $G$ act on a set $X$, and let $Y$ be any set. consider the set $Y^X$ of functions $X \to Y$.

**(a)** try $(g \cdot f)(x) := f(gx)$. show by an explicit example, with $G = S_3$ and $X = Y = \{1,2,3\}$, that (B) can fail.

**(b)** try instead $(g \cdot f)(x) := f(g^{-1}x)$. show that this is an action of $G$ on $Y^X$.

###### Problem 10

let $G$ act on $X$. show that $g \cdot A := \{ga : a \in A\}$ defines an action of $G$ on the set $\mathcal{P}(X)$ of subsets of $X$. show that for each $k$ it restricts to an action on the set of $k$-element subsets of $X$.

---

## Part 2. orbits and stabilizers

###### Problem 11

let $G$ act on $X$. define a relation on $X$ by $x \sim y$ if there is $g \in G$ with $gx = y$. show that $\sim$ is an equivalence relation.

**Definition.** the equivalence class of $x$ is the *orbit* $Gx = \{gx : g \in G\}$. the set of orbits is written $X/G$.

###### Problem 12

find the orbits in each of the following.

**(a)** $\mathbb{Z}$ acting on $\mathbb{Z}$ by $n \cdot x = x + n$.

**(b)** $\mathbb{Z}$ acting on $\mathbb{Z}/6\mathbb{Z}$ by $n \cdot [x] = [x + n]$.

**(c)** $\mathbb{Z}$ acting on $\{1,2,3,4,5\}$ through the permutation $\sigma = (1\,2\,3)(4\,5)$, as in Problem 6.

**(d)** $S_3$ acting on itself by conjugation.

**(e)** let $D_4 = \langle (1\,2\,3\,4),\, (1\,3) \rangle \le S_4$ be the symmetries of a square with vertices $1,2,3,4$ in cyclic order. let it act on the six 2-element subsets of $\{1,2,3,4\}$, as in Problem 10.

###### Problem 13

let $G$ act on $X$ and $x \in X$. show that $G_x = \{g \in G : gx = x\}$ is a subgroup of $G$. it is called the *stabilizer* of $x$.

###### Problem 14

for each example in Problem 12 and each point $x$ there, compute $G_x$. when $G$ is finite compute $|Gx|$ and $|G_x|$. what do you notice about the product $|Gx| \cdot |G_x|$? for the infinite cases, what do you notice instead?

###### Problem 15

fix $x \in X$ and $g, h \in G$. show that the following are equivalent:

**(i)** $gx = hx$;

**(ii)** $g^{-1}h \in G_x$;

**(iii)** $gG_x = hG_x$.

###### Problem 16

using Problem 15, show that $gG_x \mapsto gx$ is a well-defined bijection $G/G_x \to Gx$.

> this is the orbit-stabilizer theorem. record it.

**Fact (orbit-stabilizer).** for every $x \in X$ the map $G/G_x \to Gx$, $gG_x \mapsto gx$, is a bijection. in particular $|Gx| = [G : G_x]$, and if $G$ is finite then $|G| = |Gx| \cdot |G_x|$.

###### Problem 17

let $x \in X$ and $g \in G$. show that
$$G_{gx} = g\, G_x\, g^{-1}.$$
conclude that stabilizers of points in the same orbit are conjugate.

###### Problem 18

in Problem 12(e), compute the stabilizers of the four edges and of the two diagonals of the square. for which orbit are the stabilizers of all points in the orbit *equal*? what is special about that subgroup of $D_4$? keep this question in mind; it returns in Problem 35.

###### Problem 19

let $G$ act on $X$.

**(a)** show that $G_x = G$ if and only if $Gx = \{x\}$.

**(b)** show that $G_x = \{e\}$ if and only if the map $G \to X$, $g \mapsto gx$, is injective.

**Definition.** a point $x$ with $G_x = G$ is *fixed*. a point with $G_x = \{e\}$ is *free*. the action is *free* if every point is free.

###### Problem 20

let $G$ act on $X$ and fix $x \in X$. let $G_x$ act on the set $G$ by left multiplication, $h \cdot g = hg$ (this is Problem 1(d) restricted to the subgroup $G_x$).

**(a)** show that the orbits of this action are the right cosets $G_x g$.

**(b)** show that $G_x g \mapsto g^{-1}x$ is a well-defined bijection from the set of right cosets of $G_x$ in $G$ onto the orbit $Gx$.

**(c)** each right coset $G_x g$ has $|G_x|$ elements. deduce orbit-stabilizer once more.

*(note: this is the same count as in Problem 16, organized differently. the book's version of orbit-stabilizer is built this way.)*

---

## Part 3. transitive $G$-sets

###### Problem 21

an action is called *transitive* if $X \neq \emptyset$ and for all $x, y \in X$ there is $g \in G$ with $gx = y$.

**(a)** show that this is equivalent to: $X$ has exactly one orbit.

**(b)** which of the actions in Problems 1 and 12 are transitive?

**(c)** for each $n$, find a transitive action of $S_n$, and a transitive action of $\mathbb{Z}$ on an infinite set.

**(d)** why is the empty $G$-set not transitive? what goes wrong if we drop the condition $X \ne \emptyset$?

###### Problem 22

for $G = S_3$, find a transitive $G$-set of each size $1, 2, 3, 6$. then show that there is no transitive $S_3$-set of size $4$ or $5$.

<details><summary>Hint</summary>
call back the orbit-stabilizer fact from Problem 16, applied to a transitive $X$.
</details>

###### Problem 23

a subset $Y \subseteq X$ of a $G$-set is a *$G$-subset* if $gy \in Y$ for all $g \in G$, $y \in Y$. then $Y$ is itself a $G$-set.

**(a)** show that every orbit is a transitive $G$-subset.

**(b)** show that if $Y \subseteq X$ is a nonempty transitive $G$-subset, then $Y$ is an orbit.

**(c)** conclude that every $G$-set is the disjoint union of its orbits, each of which is a transitive $G$-set.

> transitive $G$-sets are the building blocks of all $G$-sets. so it is worth finding *all* of them.

###### Problem 24

let $H \le G$. define $g \cdot (kH) := (gk)H$ for $g, k \in G$. show that this is well defined and is an action of $G$ on $G/H$.

###### Problem 25

for the action of Problem 24:

**(a)** show that it is transitive.

**(b)** show that the stabilizer of $kH$ is $kHk^{-1}$. in particular the stabilizer of $eH$ is $H$.

**(c)** what are the stabilizers when $H = \{e\}$? when $H = G$?

###### Problem 26

let $G = S_3$ and $H = \langle (1\,2) \rangle$. list the three left cosets of $H$ and write down how each element of $S_3$ permutes them. compare with the natural action of $S_3$ on $\{1,2,3\}$. can you match the cosets with the points so that the two actions correspond?

---

## Part 4. maps between $G$-sets

###### Problem 27

let $X, Y$ be $G$-sets. a function $f : X \to Y$ is *equivariant* if $f(gx) = g f(x)$ for all $g \in G$, $x \in X$. decide which of the following are equivariant.

**(a)** a constant function $X \to Y$ with value $y_0$. (for which $y_0$?)

**(b)** $\pi : G \to G/H$, $g \mapsto gH$, where $G$ acts on $G$ by left multiplication.

**(c)** for $H \le K \le G$, the map $G/H \to G/K$, $gH \mapsto gK$. (first check that it is well defined.)

**(d)** for fixed $k \in G$, the maps $G \to G$ given by $x \mapsto xk$ and by $x \mapsto kx$.

**(e)** $S_3 \to \{1,2,3\}$, $\sigma \mapsto \sigma(1)$.

###### Problem 28

**(a)** show that a composite of equivariant maps is equivariant.

**(b)** show that if an equivariant map $f$ is a bijection then $f^{-1}$ is equivariant.

**Definition.** a bijective equivariant map is an *isomorphism of $G$-sets*. we write $X \cong Y$. write $\mathrm{Hom}_G(X,Y)$ for the set of equivariant maps $X \to Y$.

###### Problem 29

let $f : X \to Y$ be equivariant and $x \in X$.

**(a)** show that $G_x \le G_{f(x)}$.

**(b)** show that $f(Gx) = G f(x)$.

**(c)** show that if $f$ is an isomorphism then $G_x = G_{f(x)}$.

**(d)** find an equivariant map where $G_x \ne G_{f(x)}$.

###### Problem 30

let $X$ be a transitive $G$-set, let $Y$ be any $G$-set, and let $f, f' : X \to Y$ be equivariant. show that if $f(x) = f'(x)$ for *one* point $x \in X$, then $f = f'$.

###### Problem 31

let $X$ be a transitive $G$-set, $Y$ any $G$-set, $x \in X$, $y \in Y$, and suppose $G_x \le G_y$. we will build an equivariant $f : X \to Y$ with $f(x) = y$.

**(a)** every element of $X$ has the form $gx$. define $f(gx) := gy$. show that this is well defined, i.e. if $gx = hx$ then $gy = hy$.

<details><summary>Hint</summary>
call back Problem 15.
</details>

**(b)** show that $f$ is equivariant and $f(x) = y$.

**(c)** show that $f$ is the only equivariant map with $f(x) = y$ (call back Problem 30).

> in Problem 29(a) the condition $G_x \le G_y$ was shown necessary. the ladder above shows it is sufficient.

**Fact.** let $X$ be a transitive $G$-set and $x \in X$. then evaluation
$$\mathrm{ev}_x : \mathrm{Hom}_G(X, Y) \longrightarrow \{ y \in Y : G_x \le G_y \}, \qquad f \mapsto f(x),$$
is a bijection. in particular $\mathrm{ev}_x : \mathrm{Hom}_G(X,Y) \to Y$ is always injective.

###### Problem 32

for $H \le G$ and a $G$-set $Y$, let $Y^H = \{ y \in Y : hy = y \text{ for all } h \in H \}$.

**(a)** show that $\mathrm{Hom}_G(G/H, Y) \to Y^H$, $f \mapsto f(eH)$, is a bijection.

**(b)** take $Y = G/K$. show that $(G/K)^H = \{ kK : H \le kKk^{-1} \}$.

**(c)** with $G = S_3$, $H = \langle(1\,2)\rangle$, $K = \langle (1\,2) \rangle$, compute $\mathrm{Hom}_G(G/H, G/K)$ explicitly.

###### Problem 33

let $X$ be a transitive $G$-set and $x \in X$. show that $gG_x \mapsto gx$ is an isomorphism of $G$-sets $G/G_x \to X$.

<details><summary>Hint</summary>
Problem 16 gives the bijection. you only need to check equivariance.
</details>

> every transitive $G$-set is isomorphic to some $G/H$.

###### Problem 34

let $H, K \le G$. show that $G/H \cong G/K$ as $G$-sets if and only if $H = kKk^{-1}$ for some $k \in G$.

**(a)** ($\Rightarrow$) given an isomorphism $f$, let $f(eH) = kK$. compute the stabilizers on both sides using Problem 25(b) and Problem 29(c).

**(b)** ($\Leftarrow$) given $H = kKk^{-1}$, use Problem 31 to produce an equivariant map $G/H \to G/K$ sending $eH \mapsto kK$ and another $G/K \to G/H$ sending $kK \mapsto eH$. show they are mutually inverse using Problem 30.

**Fact.** isomorphism classes of transitive $G$-sets correspond bijectively to conjugacy classes of subgroups of $G$.

###### Problem 35

let $H \le G$. show that the following are equivalent.

**(i)** all points of $G/H$ have the same stabilizer.

**(ii)** $H \trianglelefteq G$.

**(iii)** the evaluation map $\mathrm{ev}_{eH} : \mathrm{Hom}_G(G/H, G/H) \to G/H$ is surjective.

**(a)** prove (i) $\Leftrightarrow$ (ii).

**(b)** prove (ii) $\Rightarrow$ (iii) using the Fact after Problem 31.

**(c)** prove (iii) $\Rightarrow$ (ii): show that $H \le kHk^{-1}$ for every $k$. then apply this to $k^{-1}$.

<details><summary>Hint</summary>
for (c), the inclusion $H \le k^{-1}Hk$ can be conjugated by $k$.
</details>

> compare with Problem 18.

###### Problem 36 (optional)

let $H \le G$ and let $N_G(H) = \{k \in G : kHk^{-1} = H\}$ be its normalizer. show that $\mathrm{Aut}_G(G/H)$, the group of isomorphisms $G/H \to G/H$ under composition, is isomorphic to $N_G(H)/H$.

<details><summary>Hint</summary>
for $k \in N_G(H)$ define $f_k(gH) = gkH$. compute $f_k \circ f_l$ carefully: the order reverses.
</details>

###### Problem 37

let $X$ and $Y$ be $G$-sets. for $f \in \mathrm{Map}(X,Y)$ define $(g \cdot f)(x) := g\, f(g^{-1}x)$.

**(a)** show that this is an action of $G$ on $\mathrm{Map}(X,Y)$.

**(b)** show that $f$ is a fixed point of this action if and only if $f$ is equivariant.

**(c)** what does Problem 9(b) look like when $G$ acts trivially on $Y$?

---

## Part 5. subgroups as pointed transitive $G$-sets

**Definition.** a *pointed $G$-set* is a pair $(X, x)$ of a $G$-set and a point $x \in X$. an isomorphism $(X,x) \cong (X',x')$ is an isomorphism of $G$-sets $f : X \to X'$ with $f(x) = x'$. call $(X,x)$ *transitive* if $X$ is.

###### Problem 38

for $H \le G$ show that $(G/H, eH)$ is a pointed transitive $G$-set whose stabilizer subgroup is $G_{eH} = H$.

###### Problem 39

let $(X,x)$ be a pointed transitive $G$-set. show that $(X,x) \cong (G/G_x, eG_x)$ as pointed $G$-sets.

###### Problem 40

let $H, K \le G$. show that $(G/H, eH) \cong (G/K, eK)$ as pointed $G$-sets if and only if $H = K$.

<details><summary>Hint</summary>
call back Problem 29(c) for one direction and Problem 31 for the other.
</details>

**Fact.** the maps $H \mapsto (G/H, eH)$ and $(X,x) \mapsto G_x$ are inverse bijections between the set of subgroups of $G$ and the set of isomorphism classes of pointed transitive $G$-sets.

###### Problem 41

let $G = S_3$ act on $X = \{1,2,3\}$.

**(a)** compute the stabilizers of $1, 2, 3$.

**(b)** show that $(X,1)$, $(X,2)$, $(X,3)$ are pairwise *non*-isomorphic as pointed $G$-sets, although the underlying $G$-set is the same.

**(c)** which subgroups of $S_3$ correspond to them under the Fact above?

> the *pointing* matters: the same $G$-set pointed at different elements gives different, though conjugate, subgroups. compare Problem 17.

###### Problem 42

let $H \trianglelefteq G$. show that for every $kH \in G/H$ we have $(G/H, kH) \cong (G/H, eH)$ as pointed $G$-sets. contrast with Problem 41.

###### Problem 43

consider injective homomorphisms $i : H \to G$ and $i' : H' \to G$. call them *equivalent* if there is a group isomorphism $\theta : H \to H'$ with $i' \circ \theta = i$.

**(a)** show that $i$ and $i'$ are equivalent if and only if $i(H) = i'(H')$.

**(b)** deduce that equivalence classes of injective homomorphisms into $G$ correspond bijectively to subgroups of $G$.

**(c)** for a pointed transitive $G$-set $(X,x)$, the inclusion $G_x \hookrightarrow G$ is an injective homomorphism. show that under the bijections of Problem 40 and (b) it corresponds to the same subgroup.

> three descriptions of "a subgroup of $G$": a subset closed under the group operations; a pointed transitive $G$-set up to isomorphism; an injective homomorphism up to equivalence. they carry the same information.

---

## Part 6. free and transitive actions

###### Problem 44

let $X$ be a transitive $G$-set. show that the following are equivalent.

**(i)** the action is free.

**(ii)** for some (equivalently every) $x \in X$ the map $G \to X$, $g \mapsto gx$, is injective.

**(iii)** $X \cong G/\{e\}$.

###### Problem 45

let $G$ act on itself by left multiplication.

**(a)** show that this action is free and transitive.

**(b)** let $X$ be any free transitive $G$-set and $x \in X$. show that $\phi_x : G \to X$, $g \mapsto gx$, is an isomorphism of $G$-sets.

**(c)** conclude that any two free transitive $G$-sets are isomorphic. is there a *canonical* isomorphism, or did you have to choose $x$?

**Definition.** a free transitive $G$-set is a *$G$-torsor*. the $G$-set $G$ with left multiplication is the *principal* $G$-torsor.

###### Problem 46

let $X$ be a $G$-torsor and $x, y \in X$. let $k \in G$ be the unique element with $kx = y$. show that
$$\phi_x^{-1} \circ \phi_y : G \to G, \qquad g \mapsto gk.$$
so the isomorphisms $\phi_x$ differ from each other by right multiplication.

###### Problem 47

let $Y$ be any $G$-set.

**(a)** deduce from Problem 31 that $\mathrm{ev}_e : \mathrm{Hom}_G(G, Y) \to Y$, $f \mapsto f(e)$, is a bijection.

**(b)** describe the inverse explicitly: given $y \in Y$, what is the equivariant map $G \to Y$ sending $e \mapsto y$? verify directly that it is equivariant.

> an equivariant map out of the free transitive $G$-set is the same as a point of the target. this is the shadow of the yoneda lemma.

###### Problem 48

take $Y = G$ (left multiplication) in Problem 47.

**(a)** show that the equivariant maps $G \to G$ are exactly the right multiplications $r_k : x \mapsto xk$, $k \in G$.

**(b)** show that $r_k \circ r_l = r_{lk}$, and that every equivariant map $G \to G$ is a bijection.

**(c)** conclude that $\mathrm{Aut}_G(G) \cong G$ via $k \mapsto r_{k^{-1}}$.

---

## Part 7. cayley's theorem

###### Problem 49 (cayley)

let $G$ act on itself by left multiplication, and let $\lambda : G \to \mathrm{Sym}(G)$, $\lambda_g(x) = gx$, be the associated homomorphism.

**(a)** show directly that $\lambda$ is injective.

**(b)** show it again using Problem 8(b) and the fact (Problem 45(a)) that this action is free.

**Fact (cayley).** every group $G$ is isomorphic to a subgroup of $\mathrm{Sym}(G)$. if $|G| = n$ then $G$ embeds in $S_n$.

###### Problem 50

let $g \in G$, $g \ne e$.

**(a)** show that $\lambda_g$ has no fixed points.

**(b)** if $g$ has finite order $m$, show that every cycle of $\lambda_g$ has length exactly $m$.

**(c)** list the cycle type of each $\lambda_g$ for $G = S_3$ and for $G = \mathbb{Z}/4\mathbb{Z}$. is $\lambda(G)$ all of $\mathrm{Sym}(G)$?

###### Problem 51

which permutations of $G$ are of the form $\lambda_g$? show that $\pi \in \mathrm{Sym}(G)$ lies in $\lambda(G)$ if and only if
$$\pi(xk) = \pi(x)\,k \quad \text{for all } x, k \in G.$$

<details><summary>Hint</summary>
for the converse, set $g = \pi(e)$ and evaluate $\pi(ek)$.
</details>

*(note: this says that $\lambda(G)$ is exactly the set of permutations commuting with all right multiplications. compare Problem 48.)*

###### Problem 52

now let $H \le G$ be arbitrary and let $\varphi : G \to \mathrm{Sym}(G/H)$ be the action of Problem 24.

**(a)** show that $\ker \varphi = \bigcap_{k \in G} kHk^{-1}$. this is the *core* of $H$.

<details><summary>Hint</summary>
call back Problem 8(a) and Problem 25(b).
</details>

**(b)** conclude that $G$ embeds in $\mathrm{Sym}(G/H)$ if and only if the core of $H$ is trivial.

**(c)** where does the construction of Problem 49 sit in this family?

###### Problem 53

**(a)** let $G$ act faithfully and transitively on a set $X$. show that $X \cong G/H$ for some $H \le G$ with trivial core. (call back Problem 33.)

**(b)** let $H = \langle (1\,2) \rangle \le S_3$. show that its core is trivial. conclude that $S_3$ embeds in $\mathrm{Sym}(3)$, which is smaller than the $\mathrm{Sym}(6)$ given by cayley. is this embedding onto?

###### Problem 54 (challenge)

let $Q_8 = \{\pm 1, \pm i, \pm j, \pm k\}$ be the quaternion group. suppose $Q_8$ acts faithfully on a set $X$.

**(a)** show that every nontrivial subgroup of $Q_8$ contains $-1$.

**(b)** show that some point $x \in X$ has trivial stabilizer.

<details><summary>Hint</summary>
if every stabilizer were nontrivial, what would follow for $-1$? call back Problem 8.
</details>

**(c)** conclude that $|X| \ge 8$. so cayley's embedding $Q_8 \hookrightarrow \mathrm{Sym}(8)$ is optimal for $Q_8$, while for $S_3$ it was not (Problem 53).

---

## where this leaves you

you have shown that an action is the same as a homomorphism to $\mathrm{Sym}(X)$ (Problem 5); that orbit-stabilizer identifies each orbit with $G/G_x$ (Problem 16); that transitive $G$-sets are exactly the $G/H$ (Problem 33); that equivariant maps out of a transitive $G$-set are determined by a single value (Problems 30 and 31); that subgroups are the same as pointed transitive $G$-sets (Problem 40) and as injective homomorphisms up to equivalence (Problem 43); and that left multiplication gives an injective $G \to \mathrm{Sym}(G)$ (Problem 49).

in chapter 5 of the symmetry book these reappear as follows: $G$-sets and the evaluation map (section 5.2, lemma 5.2.23, compare Problems 30 and 31); subgroups as pointed transitive $G$-sets and as monomorphisms (section 5.3, lemma 5.3.18, compare Problems 40 and 43); orbits, stabilizers and the orbit-stabilizer theorem (section 5.4, compare Problems 16 and 20); torsors (section 5.5, compare Problems 45 to 48); and cayley's theorem (section 5.6, theorem 5.6.1 and exercise 5.6.4, compare Problems 49 and 51). the book's version of the embedding uses right multiplication by $g^{-1}$ because of its conventions for composing paths, which is the only difference from Problem 49.
