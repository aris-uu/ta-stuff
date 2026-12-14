# transitive $G$-sets: a classical primer

*companion to the guided discovery on group actions and cayley's theorem. this is exposition, not problems: the point is the intuition behind Part 3 onward. problem numbers refer to that document.*

---

## 0. the one-sentence version

a transitive $G$-set is **a space in which every point looks the same from $G$'s point of view**. the theorem you proved (Problem 33) says every such space is just $G$ with some redundancy quotiented out, and the redundancy is a subgroup $H$. so:

$$\text{homogeneous space} \;=\; G/H \;=\; \text{"$G$, remembering only where the point goes, not how it got there"}.$$

everything else (stabilizers, conjugacy, equivariant maps, cayley) is unpacking that sentence.

---

## 1. what an action is for

forget the axioms for a moment. a group is a bag of *symmetry operations*. an action says: here is a concrete thing $X$ that those operations act on. $X$ might be

* the vertices of a square, acted on by the 8 symmetries of the square;
* the 52 cards of a deck, acted on by shuffles;
* the plane, acted on by rotations and translations;
* the set of colorings of a necklace, acted on by rotating it.

Problem 5 says this is the same as a homomorphism $G \to \mathrm{Sym}(X)$: *a way of representing the abstract group as honest permutations*. the same abstract $G$ can act on many different $X$, like one actor playing different roles. the question "what are all the $X$'s?" is the question "what are all the ways $G$ can show up as permutations?".

that question is too big to attack head on. so we cut $X$ into pieces.

---

## 2. orbits: cutting a $G$-set into atoms

if you can get from $x$ to $y$ by some symmetry, they are "the same kind of point". Problem 11: this is an equivalence relation, its classes are the **orbits**.

* the square's vertices form one orbit; its edge midpoints form another; the center is an orbit by itself.
* in a deck acted on by "cut the deck" shuffles, each cyclic arrangement is one orbit.

two facts (Problem 23):

1. each orbit is closed under the action, so it is a $G$-set in its own right;
2. $X$ is the disjoint union of its orbits, and no symmetry ever moves a point from one orbit to another.

so the pieces don't interact. studying $G$ acting on $X$ is studying $G$ acting on each orbit separately. an orbit is a $G$-set with exactly one orbit, which is the definition of **transitive**.

> transitive $G$-sets are to $G$-sets what atoms are to molecules, or what irreducible representations are to representations, or what prime numbers are to integers. every $G$-set is built (by disjoint union, i.e. coproduct) from them, and nothing smaller is available. that is the whole reason they get their own name.

so the classification problem becomes: **what are all the atoms?**

---

## 3. why the atoms are $G/H$: the "address" argument

take a transitive $G$-set $X$ and *choose a basepoint* $x_0 \in X$. now:

* transitive means: every $y \in X$ is $g x_0$ for some $g$. so $g$ is an **address** for $y$: "to reach $y$, start at $x_0$ and apply $g$."
* but addresses are not unique. $g$ and $g'$ both reach $y$ exactly when $g^{-1}g'$ fixes $x_0$ (Problem 15). that is, when $g' = g h$ with $h \in H := G_{x_0}$, the stabilizer.
* "$g$ and $gh$ are the same address up to an $H$-wobble" is the definition of the left coset $gH$.

so **points of $X$ $\leftrightarrow$ cosets $gH$**. the map $gH \mapsto g x_0$ is a bijection $G/H \to X$ (orbit-stabilizer, Problem 16), and it respects the action (Problem 33):

$$g' \cdot (gH) = (g'g)H \quad\longleftrightarrow\quad g' \cdot (g x_0) = (g'g)x_0.$$

the picture to keep in your head:

```
        G  ──────────────►  X          g ↦ g·x₀    (surjective: transitivity)
        │                   ▲
        │ quotient by H     │
        ▼                   │
       G/H ═════════════════╝           (bijective: H is exactly the ambiguity)
```

**what $H$ measures.** $H$ is "how much symmetry is left over when you pin down one point". a bigger $H$ means the point is more symmetric, so there are fewer distinct points, so $X$ is smaller. at the extremes:

| $H$ | $X = G/H$ | meaning |
|---|---|---|
| $\{e\}$ | $G$ itself | no leftover symmetry; $X$ is as big as possible |
| $G$ | one point | everything leftover; $X$ is as small as possible |

and in general $|X| = [G:H]$, which is why $S_3$ has no transitive set of size 4 or 5 (Problem 22): there is no subgroup of index 4 or 5.

---

## 4. the examples to carry around

**$S_n$ on $\{1,\dots,n\}$.** the stabilizer of the point $n$ is $S_{n-1}$ (permute everything else freely). so $\{1,\dots,n\} \cong S_n / S_{n-1}$. the point "$k$" is the coset of permutations sending $n \mapsto k$. this is Problem 26 for $n=3$.

**$\mathbb{Z}$ on $\mathbb{Z}/n$ by $x \mapsto x+1$.** stabilizer of $0$ is $n\mathbb{Z}$, so $\mathbb{Z}/n\mathbb{Z}$ is literally $\mathbb{Z}/H$ with $H = n\mathbb{Z}$. the transitive $\mathbb{Z}$-sets are exactly the cycles $\mathbb{Z}/n$ (finite) and $\mathbb{Z}$ (infinite). a "permutation of one big cycle" is the same thing as a transitive $\mathbb{Z}$-set (Problem 6).

**rotation group of the cube** ($|G| = 24$). it acts transitively on several different things, and each is a different quotient:

| the set | size | stabilizer $H$ | $\lvert H \rvert$ |
|---|---|---|---|
| faces | 6 | rotations about the axis through that face: $C_4$ | 4 |
| vertices | 8 | rotations about the axis through that vertex: $C_3$ | 3 |
| edges | 12 | the 180° flip about the axis through that edge's midpoint: $C_2$ | 2 |
| the 4 body diagonals | 4 | everything that preserves a diagonal: $D_3 \cong S_3$ | 6 |
| the 3 axes through opposite faces | 3 | $D_4$ | 8 |
| the cube's symmetries themselves | 24 | $\{e\}$ | 1 |

check: each row satisfies $|X|\cdot|H| = 24$. notice how "bigger stabilizer $\Rightarrow$ smaller set" shows up. also note: the action on the 4 body diagonals gives $G \to S_4$, and here it turns out to be an isomorphism. this is how one proves the rotation group of the cube is $S_4$.

**$GL_n(\mathbb{R})$ on nonzero vectors** is transitive, with stabilizer = matrices fixing a given vector. on lines through the origin it is also transitive, with a bigger stabilizer (the vector may only be rescaled). on *flags* it is transitive with a smaller one. geometry is full of this.

> **klein's erlangen idea.** a "geometry" is a transitive $G$-set $G/H$: euclidean geometry is (isometries)/(isometries fixing a point), projective geometry is $PGL/\text{(stabilizer of a point)}$, and so on. the properties you study are the ones $G$ preserves.

---

## 5. changing the basepoint: why conjugacy appears

the construction in §3 depended on a choice of $x_0$. choose a different point $y_0 = k x_0$. the new stabilizer is

$$G_{y_0} = k\,G_{x_0}\,k^{-1} \qquad\text{(Problem 17)}.$$

intuition: to see what fixes $y_0$, walk back to $x_0$ with $k^{-1}$, do something that fixes $x_0$, then walk forward again. this is conjugation.

this is the same phenomenon as choosing an origin for the plane. different origins give different-looking coordinates, but they describe the same plane. here:

* **a pointed transitive $G$-set** $(X, x_0)$ $\leftrightarrow$ a subgroup $H$ (Problem 40). the point is part of the data, so you get exactly $H$.
* **an unpointed transitive $G$-set** $X$ $\leftrightarrow$ a conjugacy class of subgroups (Problem 34). forgetting the basepoint forgets which conjugate you picked.

in particular two transitive actions $G/H$ and $G/K$ can be "the same" even if $H \ne K$, as long as they are conjugate. for $S_3$ acting on $\{1,2,3\}$, the stabilizers of $1, 2, 3$ are three different subgroups of order 2, but they are conjugate, and give one single $G$-set (Problem 41).

---

## 6. the normal case: when the basepoint doesn't matter

if $H \trianglelefteq G$, conjugating changes nothing, so **all points of $G/H$ have the same stabilizer $H$** (Problem 35). then:

* everything that fixes one point fixes all of them, so $H$ acts trivially and the action secretly comes from the quotient group $G/H$;
* $G/H$ is a *group*, and the $G$-set structure is "$G/H$ acting on itself by translation";
* the symmetries of the $G$-set (equivariant bijections, Problem 36) are as large as possible: $N_G(H)/H = G/H$.

non-normal $H$ is the more interesting, more "geometric" case: the points are genuinely distinguishable by their stabilizers, so the space has more structure than a group. $\{1,2,3\}$ with $S_3$ is the standard example: you cannot make the three points into a group compatible with the action.

---

## 7. maps between atoms: forgetting information

an equivariant map $f : X \to Y$ is a function that commutes with symmetry: $f(gx) = g f(x)$. think of it as a **structure-preserving "forgetting"** or "coarsening".

the key rigidity (Problems 30, 31): if $X$ is transitive then

> $f$ is determined by where it sends *one* point, and it can send $x_0$ to $y$ **iff $G_{x_0} \le G_y$**.

why the condition? a symmetry that fixes $x_0$ must also fix $f(x_0)$, since $f$ cannot break symmetry:

$$h x_0 = x_0 \;\Rightarrow\; h f(x_0) = f(h x_0) = f(x_0).$$

so **the image point must be at least as symmetric as the source point.** equivariant maps can only lose information, never invent distinctions. conversely, once the condition holds, the rule $f(gx_0) = gy$ is well defined, so there is no other obstruction.

consequences:

* maps $G/H \to G/K$ with $H \le K$ exist and are the natural projections. picture: the 6 faces of a cube map to the 3 axes ("forget which end"), since $C_4 \le D_4$. the set of all faces, then all axes, then one point is a tower of coarsenings, $G/\{e\} \to G/H \to G/K \to G/G$.
* so **subgroups ordered by inclusion $\leftrightarrow$ transitive $G$-sets ordered by "is a quotient of"**. the lattice of subgroups of $G$ *is* the lattice of homogeneous spaces. this is why people study subgroup lattices at all.
* a $G$-set is called **primitive** if it admits no proper coarsening other than a single point. these are the transitive sets $G/H$ with $H$ a *maximal* subgroup. they are the atoms of the atoms.
* maps *into* $G/H$ from any $G$-set $X$ with a chosen point are the same as points of $X$ fixed by $H$: $\mathrm{Hom}_G(G/H, Y) = Y^H$ (Problem 32). a transitive set is "the universal thing generated by an $H$-fixed point". this is the first glimpse of yoneda.

---

## 8. the biggest atom, and cayley

the largest transitive $G$-set is $G/\{e\}= G$ with left multiplication (Problem 45). every other transitive $G$-set is a quotient of it, because $\{e\} \le H$ for all $H$. it is the *free* transitive one: no leftover symmetry, so $gx_0 = g'x_0$ only if $g = g'$. it is also called the (principal) **torsor**: $G$ with the identity element forgotten, a space that is "a copy of $G$ with no preferred origin".

the other end of Cayley's theorem (Problem 49) is now immediate. the action on $G$ is faithful because it is free, so $G \hookrightarrow \mathrm{Sym}(G)$. no more cleverness than that.

and it also explains why Cayley is not optimal in general (Problems 52, 53): a transitive action $G/H$ is faithful exactly when the **core** $\bigcap_k kHk^{-1}$ is trivial. you don't need $H = \{e\}$, just that no non-trivial normal subgroup of $G$ hides inside $H$. for $S_3$, $H$ of order 2 has trivial core, giving $S_3 \hookrightarrow S_3$ instead of $S_3 \hookrightarrow S_6$.

this also gives the right way to think about **representing a group as permutations**: choose a subgroup $H$ with trivial core and small index; the smaller the index, the smaller the permutation representation.

---

## 9. dictionary

| you say | you mean |
|---|---|
| $G$-set $X$ | $G$ acts on $X$ by permutations; a homomorphism $G \to \mathrm{Sym}(X)$ |
| orbit $Gx$ | all points that look like $x$ to $G$ |
| transitive | one orbit; $G$ can move any point to any other; "homogeneous" |
| stabilizer $G_x$ | symmetries that leave $x$ alone; "the leftover symmetry at $x$" |
| orbit-stabilizer | $|X| = [G:G_x]$: points $\leftrightarrow$ cosets, because the stabilizer is the exact ambiguity in "which $g$ gets me to $y$" |
| $X \cong G/H$ | choose a basepoint; $H$ is its stabilizer |
| change of basepoint | conjugate $H$ |
| normal $H$ | basepoint is irrelevant; $G/H$ is a group |
| equivariant map | symmetry-respecting map; can only forget, not invent |
| $H \le K$ | $G/H$ maps onto $G/K$; $G/K$ is a coarsening of $G/H$ |
| free | stabilizers trivial; the maximal atom $G$ |
| faithful transitive | $H$ has trivial core |

---

## 10. mistakes to avoid

* **"transitive" does not mean "one big cycle".** that is only the picture for $G = \mathbb{Z}$ (or any cyclic group). $S_3$ acting on $\{1,2,3\}$ is transitive, but the transposition $(1\,2)$ fixes a point; what matters is that the group *as a whole* connects every pair, not that one element does.
* **the stabilizer depends on the point**, and different points can have different stabilizers. only their conjugacy class is intrinsic. (they agree exactly when $H$ is normal.)
* **$G/H$ is a set of cosets, not a group**, unless $H$ is normal. the action is by left multiplication, and that is well defined with no assumption on $H$ (Problem 24).
* **left vs right.** with a left action of $G$ on $G/H$ of *left* cosets, equivariant self-maps look like *right* multiplication by an element of $N_G(H)$, and compose in the opposite order (Problems 36, 48). when the $k\mapsto f_k$ comparison looks wrong, this is why.
* **not every stabilizer-compatible pair gives a bijection.** $G_x \le G_y$ gives a map $X \to Y$; it's an isomorphism only if the stabilizers are equal.

---

## 11. a way to check you understand

try to predict, before computing:

1. how many transitive $S_4$-sets are there up to isomorphism? (hint: count conjugacy classes of subgroups of $S_4$; there are 11.) which has size 4? size 6? size 3?
2. for the cube's rotation group, which of the sets in §4 are quotients of which? draw the arrows (they come from inclusions of the stabilizers $C_4 \le D_4$, $C_3 \le S_3$, ...).
3. why does $\mathbb{Z}$ have infinitely many non-isomorphic *finite* transitive sets but only one infinite one?
4. $D_4$ acts on the 4 vertices of a square. is the action faithful? what is the stabilizer, and what is its core?

if you can answer these by looking at subgroups rather than at permutations, you have the intuition.
