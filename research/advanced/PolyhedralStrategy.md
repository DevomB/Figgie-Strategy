# Polyhedral geometry of strategic beliefs

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A player's belief is a point $\mu$ in the simplex $\Delta_\Omega$ over admissible worlds $\omega$; the worlds of the [parameterized model](../../Figgie.md#parameters-and-admissibility) carry the deck, the opponents' allocations and any hidden mechanism state. Actions are a finite set $\mathcal A$ — end with $q$ more cards of a suit, or pass — and the payoff of action $a$ in world $\omega$ is $u(a,\omega)$. The expected payoff is
$$
U_a(\mu)=\sum_{\omega}\mu_\omega u(a,\omega)=\langle u_a,\mu\rangle ,
$$
affine in the belief. Every statement below is a statement about this affine map; it uses no property of the official deck beyond finiteness of $\Omega$.

## 1. Three belief layers and their dimensions

The previous version wrote "$\dim\Delta_\Omega=m-1=3$" for the belief over worlds while also declaring $\omega$ to carry the deck, the allocations and the hidden state. Those are three different objects and only one of them has dimension three.

| layer | carrier | dimension | cardinality |
|---|---|---|---|
| deck composition | $d=(d_S,d_C,d_H,d_D)$, a permutation of $(12,8,10,10)$ | $3$ (affine hyperplane $\sum_s d_s=40$) | $12$ points, spanning a $3$-simplex |
| deck configuration belief | $\nu\in\Delta_{\{12\text{ decks}\}}$ | $11$ | $12$ atoms |
| complete hidden-world belief | $\mu\in\Delta_\Omega$ over $($deck, hands$)$ | $\lvert\Omega\rvert-1$ | $12\cdot 40!/(10!)^4\approx5.6\times10^{22}$ |
| goal-suit marginal | $\gamma_s=\mathbb P(\text{goal}=s)$ | $3$ | all of $\Delta_3$ |

$\lvert\Omega\rvert$ counts ordered deals of the $40$ cards into four hands of ten, one per deck configuration. The goal-suit marginal is a *push-forward* of the deck belief through $s\mapsto\operatorname{mate}(s)$, not the normalised expected composition: under the point mass at the deck with $S$ long, $\gamma_C=1$ while $\mathbb E[d_C]/40=8/40=0.2$. The two agree only under the uniform deck law, by symmetry.

The distinction is not pedantic, because the payoff separates along it:
$$
U_a(\mu)=10\sum_sK_{as}\,\gamma_s\;+\;B\,\mathbb E_\mu\bigl[\alpha_a\bigr],\qquad \alpha_a(\omega)=\frac{\mathbf 1\{i\in M(x)\}}{\lvert M(x)\rvert},
$$
so the redemption term depends only on the goal-suit marginal $\gamma\in\Delta_3$ while the bonus term depends on the joint law of all four holdings. A belief that fixes $\gamma$ leaves the bonus term free: the goal-suit marginal is not a sufficient statistic for the value of an action that can win the split.

## 2. Chambers, boundaries and strict optimality

**Theorem 1 (chambers are polytopes).** For each $a$ the set
$$
\mathcal C_a=\{\mu\in\Delta_\Omega:\ \langle u_a-u_b,\mu\rangle\ge0\ \text{for all }b\in\mathcal A\}
$$
is a closed convex polytope and $\{\mathcal C_a\}_{a\in\mathcal A}$ covers $\Delta_\Omega$.

*Proof.* Each constraint is a closed half-space, $\Delta_\Omega$ is a polytope, and a finite intersection of polytopes is a polytope. Optimality is the definition of the constraints. $\square$

**Theorem 2 (strict optimality, exact).** Action $a$ is the *unique* maximiser at $\mu$ iff every constraint is strict:
$$
\mu\in\mathcal C_a^{\circ}:=\{\mu\in\Delta_\Omega:\ \langle u_a-u_b,\mu\rangle>0\ \ \forall b\ne a\}.
$$
$\mathcal C_a^{\circ}$ is open in $\mathbb R^\Omega$, is contained in $\operatorname{ri}\mathcal C_a$, and is nonempty iff $a$ is not dominated in the sense of Theorem 4.

*Proof.* Uniqueness is exactly strictness of all comparisons. A finite intersection of open half-spaces is open, and $\mathcal C_a^\circ\subseteq\mathcal C_a$ is open with $\mathcal C_a$ convex, hence $\mathcal C_a^\circ\subseteq\operatorname{ri}\mathcal C_a$ in $\operatorname{aff}\Delta_\Omega$. The final claim is Theorem 4. $\square$

The previous version's statement — "on its relative interior $a$ is strictly optimal unless two constraints are simultaneously tight" — is wrong in the direction that matters, and right only accidentally. Containment goes $\mathcal C_a^\circ\subseteq\operatorname{ri}\mathcal C_a$, not the reverse: a point of $\operatorname{ri}\mathcal C_a$ at which one action constraint is tight is a *tie*, and such points exist in the relative interior whenever $\mathcal C_a$ has a facet cut out by an action rather than by the simplex. What is true is the useful converse: strict optimality is a property of the *margins*, independent of whether $\mu$ lies on the boundary of the simplex. A posterior that assigns zero probability to most worlds lies on a face of $\Delta_\Omega$ and can still be a strict maximiser — indeed that is the generic case for a belief supported on finitely many signals.

## 3. Normal cones, with the simplex term

**Theorem 3 (full normal cone).** At $\mu\in\mathcal C_a$ let $B(\mu)=\{b\ne a:\langle u_a-u_b,\mu\rangle=0\}$ be the set of tying actions. Then
$$
N_{\mathcal C_a}(\mu)=\Bigl\{\sum_{b\in B(\mu)}\lambda_b\,(u_b-u_a)+y\ :\ \lambda_b\ge0,\ \ y\in N_{\Delta_\Omega}(\mu)\Bigr\},
$$
where the *simplex normal cone* is
$$
N_{\Delta_\Omega}(\mu)=\bigl\{y:\ y_\omega=c\ \text{for all }\omega\in\operatorname{supp}\mu,\ \ y_\omega\le c\ \text{otherwise}\bigr\}
=\bigl\{y:\ y_\omega=\max_{\omega'}y_{\omega'}\ \ \forall\omega\in\operatorname{supp}\mu\bigr\}.
$$

*Proof.* $\mathcal C_a=\Delta_\Omega\cap\bigcap_{b}H_b^+$ with $H_b^+=\{\mu:\langle u_b-u_a,\mu\rangle\le0\}$, and $N_{H_b^+}(\mu)=\mathbb R_{\ge0}(u_b-u_a)$ at a tight constraint, $\{0\}$ otherwise. For polyhedra the normal cone of an intersection is the sum of the normal cones *provided the intersection is transversal at $\mu$*; here the multiplier system is the KKT system of $\max\langle u_a,\mu\rangle$ over $\Delta_\Omega$ with the equality $\sum_\omega\mu_\omega=1$ and $\mu\ge0$, whose multipliers are exactly the displayed $y$ (a constant $c$ on the support and non-positive slacks elsewhere). For the simplex cone: $y\in N_\Delta(\mu)$ iff $\langle y,e_\omega-\mu\rangle\le0$ for all $\omega$, i.e. $y_\omega\le\langle y,\mu\rangle$ for all $\omega$ with equality on $\operatorname{supp}\mu$. $\square$

The simplex term is not decoration. At a posterior supported on a proper subset — every belief obtained from finitely many signals — the cone contains directions that *stay inside* the simplex, and dropping $N_\Delta$ produces the false statement that $a$ can only be displaced by moving towards an outside world. Concretely, with $\Omega=\{1,2\}$ and $\mu=e_1$, the vector $y=(0,-1)$ lies in $N_\Delta(e_1)$: it pushes mass from world $2$ to world $1$ and stays in the simplex. The transversal-intersection caveat matters too: for $\mathcal C_a=\Delta\cap H$ with $H$ a single half-space the sum formula can fail when the constraint is tangent to a face of $\Delta$, and in that case the normal cone is the *sum of the summands plus the recession directions of the face*, which is why the statement is given in KKT form rather than asserted as a bare sum.

One consequence is the first-order reading: $v\notin N_{\mathcal C_a}(\mu)$ iff some direction of $v$ increases $\langle u_a,\mu\rangle$ relative to every tying action, i.e. iff $a$ is not a local maximiser in direction $v$.

## 4. Dominated actions

**Theorem 4 (exact domination criterion).** Action $a$ is never the unique maximiser on $\Delta_\Omega$ iff there is a probability vector $\lambda$ on $\mathcal A\setminus\{a\}$ with
$$
\sum_{b\ne a}\lambda_b\,u_b\ \ge\ u_a\quad\text{coordinatewise.}
$$

*Proof.* The LP $\max t$ subject to $\langle u_a-u_b,\mu\rangle\ge t$ for $b\ne a$, $\sum_\omega\mu_\omega=1$, $\mu\ge0$ has value $t^\ast=\min_{\lambda}\max_\omega\sum_b\lambda_b(u_a-u_b)_\omega$ by strong duality. Strict optimality somewhere means $t^\ast>0$; $t^\ast\le0$ means some $\lambda$ has $\sum_b\lambda_b(u_a-u_b)\le0$ coordinatewise, i.e. $\sum_b\lambda_bu_b\ge u_a$. $\square$

The gap $t^\ast$ is the *domination margin*: $t^\ast>0$ is exactly the value of Theorem 2's open set, and $t^\ast$ measures how much of the simplex is lost. Coordinatewise domination is strictly weaker than $u_a\in\operatorname{conv}\{u_b\}_{b\ne a}$: with $u_a=(-1,-1)$, $u_b=(0,0)$ the single action $b$ dominates coordinatewise while $u_a$ is not a convex combination of other payoff vectors — because the simplex, not the whole space, is the domain.

**Corollary 5 (number of chambers).** With $n_A=\lvert\mathcal A\rvert$ and $N=\lvert\Omega\rvert$, the arrangement of the $\binom{n_A}{2}$ hyperplanes $H_{ab}$ cuts $\Delta_\Omega$ into $O(n_A^{N})$ cells, and at most that many distinct optimal actions occur.

## 5. Exact distances to strategy boundaries

**Theorem 6 (distance inside the belief simplex).** Let $\bar u=\frac1N\sum_\omega u_\omega$ and $\tilde u=u-\bar u\mathbf 1$ be the projection onto $\{\sum_\omega x_\omega=0\}$. For $\mu\in\Delta_\Omega$ with $\langle u_a-u_b,\mu\rangle>0$,
$$
d_{\operatorname{aff}\Delta}(\mu,H_{ab})=\frac{\langle u_a-u_b,\mu\rangle}{\lVert\widetilde{u_a-u_b}\rVert_2},
\qquad
d_{\mathbb R^\Omega}(\mu,H_{ab})=\frac{\langle u_a-u_b,\mu\rangle}{\lVert u_a-u_b\rVert_2}.
$$
The two differ, and only the first is the distance a belief-holder can actually travel; the second is attained by leaving the simplex when $u_a-u_b$ has a nonzero mean.

*Proof.* Minimise $\lVert x-\mu\rVert_2$ over $x\in\operatorname{aff}\Delta\cap H_{ab}$. On $\operatorname{aff}\Delta$ the functional $\langle u_a-u_b,x\rangle$ equals $\langle\widetilde{u_a-u_b},x\rangle$, so the constrained minimisation is the standard distance to a hyperplane with normal $\tilde u=\widetilde{u_a-u_b}$, giving the first formula; the unconstrained one gives the second. $\square$

**Theorem 7 (sharp robustness radii).** Let $m=\min_{b\ne a}\langle u_a-u_b,\mu\rangle>0$ and let $\delta$ be a belief perturbation. Then $a$ remains the unique maximiser at $\mu+\delta$ for every perturbation with

- $\lVert\delta\rVert_1\le\epsilon$ iff $\epsilon< m/\lVert u_a-u_b\rVert_\infty$ for all $b$;
- $\lVert\delta\rVert_2\le\epsilon$ iff $\epsilon< m/\lVert u_a-u_b\rVert_2$ for all $b$;
- $\lVert\delta\rVert_\infty\le\epsilon$ iff $\epsilon< m/\lVert u_a-u_b\rVert_1$ for all $b$.

Each threshold is attained: at equality there is a perturbation of the stated norm that makes the margin zero, so no larger radius is possible.

*Proof.* $\sup_{\lVert\delta\rVert_1\le\epsilon}\lvert\langle\Delta u,\delta\rangle\rvert=\epsilon\lVert\Delta u\rVert_\infty$ by Hölder, attained at $\delta=\epsilon\,\mathrm{sign}(\Delta u_j)e_j$ where $\lvert\Delta u_j\rvert=\lVert\Delta u\rVert_\infty$; the other two pairings are the dual-norm identities. $\square$

The previous version offered $\epsilon\le m/(2\max_b\lVert u_a-u_b\rVert_\infty)$ and defended its "sharpness" by scale invariance. Scale invariance shows only that the bound is *homogeneous*, not that it is attained; the factor $2$ is exactly the loss from keeping the margin at $m/2$ instead of $m$, and the sharp $\ell_1$ radius is twice as large as claimed. Both the sharp radius and the conservative one are now stated, and the conservative one should be labelled as such: it guarantees strict optimality with margin $m/2$, which is what a stability argument needs, while the sharp radius only guarantees positivity of the margin.

## 6. The Figgie instantiation

Fix a player, a suit $s$ and a target quantity $q$; the action is "end with $K_{is}+q$ cards of $s$", and $u_q(D)$ is the settlement value of the [settlement rule](../../Figgie.md#settlement-and-objective).

1. **Chambers are deck-space polytopes, of two ranks.** On the $3$-dimensional composition simplex the redemption term is linear, $10\langle K_a,\gamma\rangle$, while the bonus term $\mathbb E_\mu[\alpha_a]$ depends on the joint holding law. A chamber that separates two quantities with the same bonus status is cut out by redemption hyperplanes only and is a polygon in $\Delta_3$; a chamber boundary that crosses a bonus threshold is a level set of a sum of $\binom{30}{10}$-scale combinatorial probabilities and has no closed form, though it is still a hyperplane in the *full* belief $\mu\in\Delta_\Omega$ by Theorem 1.
2. **Break-even price.** Theorem 6 gives $p^\ast(q,q+1,\mu)=\langle u_{q+1}-u_q,\mu\rangle$, affine in the belief. Because the map $\mu\mapsto U_a(\mu)$ is linear, a trader who prices by the posterior mean behaves exactly like a risk-neutral trader with a deterministic value: ambiguity about the deck alone cannot create a bid-ask spread without a risk or inventory term. This is the same observation as [HilbertSpaces](HilbertSpaces.md) Theorem 6, in geometric form.
3. **Distance to the pivotal boundary.** The bonus threshold is a hyperplane in $\Delta_\Omega$ and an unknown curved set in $\Delta_3$; Theorem 6 measures the distance in the full belief, and Theorem 7 converts estimation error into a radius. Along $\Delta_3$ the exact distance is not available in closed form, and the conservative bound of Theorem 7 in the $\ell_\infty$ norm on the full belief is what a finite-sample belief estimate supports.

## 7. Where polyhedrality fails, and where it does not

**Theorem 8 (continuum of actions does not curve the chambers).** Let the action set be an arbitrary set $\mathcal A$ (finite or not) with linear payoff $U_a(\mu)=\langle u_a,\mu\rangle$. Then for every $a$, $\mathcal C_a=\{\mu\in\Delta_\Omega:\langle u_a-u_q,\mu\rangle\ge0\ \forall q\in\mathcal A\}$ is convex, and the boundary between two actions is a hyperplane. A continuum of actions produces a *finer* partition and possibly infinitely many chambers, but no curvature.

*Proof.* $\mathcal C_a$ is an intersection of half-spaces, hence convex; the pairwise boundary is $\{\langle u_a-u_q,\mu\rangle=0\}$. $\square$

The previous version claimed that continuous action sets necessarily produce curved belief chambers. That is false as stated: curvature requires a *nonlinear* objective or a *nonlinear* reparameterisation. Three genuine sources of curvature:

1. **Concave utility.** With $u(q,\omega)=u(q\omega)$, $q$ strictly concave, the optimum solves $\mathbb E_\mu[u'(q\omega)\omega]=c'(q)$ and the level sets $\{q^\ast(\mu)=\text{const}\}$ are curved hypersurfaces, giving a semialgebraic stratification rather than a polyhedral one.
2. **Nonlinear reparameterisation.** In log-odds coordinates the hyperplane $\langle\Delta u,\mu\rangle=0$ becomes a curved hypersurface; the chambers are the same sets, the picture is not.
3. **Ambiguity aversion over a non-polytope.** Under $\max$-$\min$ over a set $\mathcal P$ the region is $\{\mu:\min_{P\in\mathcal P}\langle u_a-u_q,P\rangle\ge0\}$, polyhedral iff $\mathcal P$ is a polytope; for an entropic ball the boundary is smooth, and [RobustDuality](RobustDuality.md) computes the reservation price at the boundary.

**Obstruction 9 (the maximiser correspondence is not a function of $\gamma$).** Because the bonus term depends on the joint holding law, two worlds with the same goal-suit marginal $\gamma$ can produce different optimal actions. Any claim that "the strategy is a function of the goal-suit marginal" is therefore false in general, and the correct object is the policy correspondence $\mu\mapsto\arg\max_a U_a(\mu)$, analysed in [PolicySensitivity](PolicySensitivity.md).

[Gale, The Theory of Linear Economic Models](https://www.worldcat.org/oclc/1072009) · [Milgrom and Shannon, Monotone comparative statics](https://doi.org/10.2307/2951752).
