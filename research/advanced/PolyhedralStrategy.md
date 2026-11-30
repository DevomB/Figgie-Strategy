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

## 5. Exact and sharp radii to a strategy boundary

Fix $a\ne b$, put $d=u_a-u_b$, and let $m=\langle d,\mu\rangle>0$ be the margin by which $a$ beats $b$ at $\mu$. The object a robustness statement has to report is the distance from $\mu$ to the region where $b$ is at least as good:
$$
r_{ab}(\mu)=\inf\bigl\{\operatorname{TV}(\mu,\nu):\ \nu\in\Delta_\Omega,\ \langle d,\nu\rangle\le0\bigr\},\qquad \operatorname{TV}(\mu,\nu)=\tfrac12\lVert\mu-\nu\rVert_1 .
$$
It is a problem *on the simplex*. The ambient dual-norm computation of Theorem 7 solves a different problem, and the two answers differ by a factor that is exactly the capacity loss described in Theorem 6(4).

**Theorem 6 (oscillation inequality and the simplex-constrained radius).**

1. For all $\nu,\nu'\in\Delta_\Omega$ and all $d\in\mathbb R^\Omega$,
$$
\lvert\langle d,\nu-\nu'\rangle\rvert\le\tfrac12\operatorname{osc}(d)\,\lVert\nu-\nu'\rVert_1=\operatorname{osc}(d)\,\operatorname{TV}(\nu,\nu'),\qquad
\operatorname{osc}(d)=\max_\omega d_\omega-\min_\omega d_\omega ,
$$
with equality iff the signed measure $\nu-\nu'$ is carried by $\arg\max d\cup\arg\min d$, positively on the first set and negatively on the second.
2. Hence $r_{ab}(\mu)\ge m/\operatorname{osc}(d)$ for every $\mu$ with $m>0$. If $\min_\omega d_\omega>0$ the feasible set is empty and $r_{ab}(\mu)=+\infty$: $b$ is dominated by $a$ coordinatewise and no belief makes $b$ as good as $a$. If $\min_\omega d_\omega\le0$ the boundary is reachable, but when $\min_\omega d_\omega=0$ it is reached only on the face $\{d=0\}$, i.e. by putting mass on the worlds where $a$ and $b$ tie.
3. (attainment) Let $D^+=\arg\max d$, $D^-=\arg\min d$ and $t=m/\operatorname{osc}(d)$. Then $r_{ab}(\mu)=t$ iff
$$
\mu(D^+)\ge t\qquad\text{and}\qquad 1-\mu(D^-)\ge t,
$$
and then the infimum is attained at
$$
\nu=\mu-t\,\frac{\mu|_{D^+}}{\mu(D^+)}+t\,\frac{(1-\mu)|_{D^-}}{(1-\mu)(D^-)} .
$$
4. (general value) When the capacity condition of (3) fails, $r_{ab}(\mu)>m/\operatorname{osc}(d)$, and the value is that of the transportation program
$$
\min\Bigl\{\tfrac12\sum_\omega(p_\omega+q_\omega):\ p,q\ge0,\ p_\omega\le1-\mu_\omega,\ q_\omega\le\mu_\omega,\ \sum_\omega p_\omega=\sum_\omega q_\omega,\ \sum_\omega d_\omega(p_\omega-q_\omega)=-m\Bigr\},
$$
attained, with an LP dual that certifies optimality of any proposed $\nu$. The capacity failure is exactly the failure of "move all mass between the two extreme worlds": mass must be drawn from less extreme worlds at a smaller gain per unit moved, so the true radius is larger.
5. The $\ell_2$ radius $r^{(2)}_{ab}(\mu)=\min\{\lVert\mu-\nu\rVert_2:\nu\in\Delta_\Omega,\ \langle d,\nu\rangle\le0\}$ has no closed form in general: it is a convex quadratic program over the simplex, characterised by its KKT system, and it equals $m/\lVert d\rVert_2$ exactly when the ambient projection $\mu-(m/\lVert d\rVert_2^2)d$ lies in $\Delta_\Omega$.
6. Inside the affine hull the Euclidean distance is available in closed form: with $\bar d=\frac1N\sum_\omega d_\omega$ and $\tilde d=d-\bar d\mathbf 1\ne0$,
$$
d_{\operatorname{aff}\Delta}(\mu,H_{ab})=\frac{m}{\lVert\tilde d\rVert_2},
$$
which is neither the simplex-constrained distance of (5) nor the ambient distance $m/\lVert d\rVert_2$ of Theorem 7. Both denominators vanish exactly when $d$ is constant, i.e. when the two actions have identical payoff vectors; then $H_{ab}=\mathbb R^\Omega$, $\mathcal C_a=\mathcal C_b$, and $r_{ab}=0$ for every $\mu$ — the two actions are the same action and the boundary question is vacuous.

*Proof.* (1) $\langle d,\nu-\nu'\rangle=\langle d-c\mathbf 1,\nu-\nu'\rangle$ for every constant $c$; take $c=\tfrac12(\max d+\min d)$, so $\lvert d_\omega-c\rvert\le\tfrac12\operatorname{osc}(d)$ for every $\omega$, and apply Hölder with $\lVert\nu-\nu'\rVert_1$; equality in Hölder forces $\nu-\nu'$ to be supported, with the sign of $d-c$, on the two extreme sets. (2) $m=\langle d,\mu-\nu\rangle+\langle d,\nu\rangle\le\langle d,\mu-\nu\rangle\le\operatorname{osc}(d)\operatorname{TV}(\mu,\nu)$. (3) The displayed $\nu$ is a probability — $\sum_\omega\nu_\omega=1$ and nonnegativity is exactly the two capacity inequalities — it satisfies $\langle d,\nu\rangle=m-t\max d+t\min d=0$, and $\operatorname{TV}(\mu,\nu)=t$ because the mass moved is $t$; with (2) the infimum is $t$. Conversely, if $\operatorname{TV}(\mu,\nu)=t$ then equality holds in (1), so $\nu-\mu$ is carried by $D^+\cup D^-$ with the stated signs; that requires the mass $t$ to leave $D^+$ and enter $D^-$, which is possible only under the capacity inequalities. (4) With $p=(\nu-\mu)_+$ and $q=(\nu-\mu)_-$ the constraints are $\sum\nu=1$, $\nu\ge0$ and $\langle d,\nu\rangle\le0$, and the objective is $\operatorname{TV}(\mu,\nu)$; compactness gives attainment, and the LP dual is the standard certificate. (5) is the convex quadratic program over a polytope; its KKT conditions are $\nu-\mu+\theta d+\sigma\mathbf 1-\rho=0$ with $\rho\ge0$ supported on $\{\nu_\omega=0\}$, $\theta\ge0$ and $\theta\langle d,\nu\rangle=0$, and the multiplier-free case $\rho=\sigma=0$ is the ambient projection, feasible only if it lies in the simplex. (6) On $\operatorname{aff}\Delta_\Omega$ the functional $\langle d,\cdot\rangle$ equals $\langle\tilde d,\cdot\rangle+\bar d$, so $H_{ab}\cap\operatorname{aff}\Delta_\Omega=\{\langle\tilde d,\cdot\rangle=-\bar d\}$ and the distance is $\lvert\langle\tilde d,\mu\rangle+\bar d\rvert/\lVert\tilde d\rVert_2=m/\lVert\tilde d\rVert_2$. $\square$

Theorem 6(3) is exact for binary supports whenever the boundary is reachable: there $D^+=\{i\}$, $D^-=\{j\}$ and $\mu(D^+)=1-\mu(D^-)$, so the two capacity inequalities are the single condition $t\le\mu_i$, which is equivalent to $d_j\le0$. With three or more worlds the condition can fail, as in $d=(1,0.9,0)$, $\mu=(0.2,0.2,0.6)$: there $m=0.38$, $\operatorname{osc}(d)=1$, $t=0.38>\mu(D^+)=0.2$, and the exact radius is $0.4$, obtained by draining both positive-margin worlds into the zero world.

**Theorem 7 (ambient radii: sharp over $\mathbb R^\Omega$, not belief-feasible).** For $d\ne0$,
$$
\sup_{\lVert\delta\rVert_1\le\epsilon}\lvert\langle d,\delta\rangle\rvert=\epsilon\lVert d\rVert_\infty,\qquad
\sup_{\lVert\delta\rVert_2\le\epsilon}\lvert\langle d,\delta\rangle\rvert=\epsilon\lVert d\rVert_2,\qquad
\sup_{\lVert\delta\rVert_\infty\le\epsilon}\lvert\langle d,\delta\rangle\rvert=\epsilon\lVert d\rVert_1,
$$
each attained at a dual extremal vector: $\delta=\epsilon\operatorname{sign}(d_j)e_j$ at a coordinate with $\lvert d_j\rvert=\lVert d\rVert_\infty$, $\delta=\epsilon d/\lVert d\rVert_2$, and $\delta=\epsilon\operatorname{sign}(d)$. Hence $a$ beats $b$ at every ambient perturbation of $\ell_1$-norm below $m/\lVert d\rVert_\infty$, and the threshold cannot be increased within $\mathbb R^\Omega$.

Two things this does not say. First, $\delta=\epsilon\operatorname{sign}(d_j)e_j$ is not the difference of two beliefs: adding it to $\mu$ leaves the simplex unless $\mu$ has slack at $j$ and a world to drain, so the ambient radius is only a lower bound for the simplex-constrained radius of Theorem 6, and the gap is exactly the capacity loss of Theorem 6(4). Second, the radius is a radius of strict optimality against *one* rival; the radius against all rivals is $\min_{b\ne a}r_{ab}(\mu)$, which is not the minimum of the ambient quantities unless a single world is extremal for every rival simultaneously.

The previous version offered $\epsilon\le m/(2\max_b\lVert u_a-u_b\rVert_\infty)$ and defended its sharpness by scale invariance. Scale invariance shows homogeneity, not attainment; the factor $2$ is the loss incurred by insisting on margin $m/2$ rather than $m$, and the conservative bound remains useful — it guarantees a positive margin, which is what a stability argument needs — but it must be labelled conservative rather than sharp.

## 6. The Figgie instantiation

Fix a player, a suit $s$ and a target quantity $q$; the action is "end with $K_{is}+q$ cards of $s$", and $u_q(D)$ is the settlement value of the [settlement rule](../../Figgie.md#settlement-and-objective).

1. **Chambers are deck-space polytopes, of two ranks.** On the $3$-dimensional composition simplex the redemption term is linear, $10\langle K_a,\gamma\rangle$, while the bonus term $\mathbb E_\mu[\alpha_a]$ depends on the joint holding law. A chamber that separates two quantities with the same bonus status is cut out by redemption hyperplanes only and is a polygon in $\Delta_3$; a chamber boundary that crosses a bonus threshold is a level set of a sum of $\binom{30}{10}$-scale combinatorial probabilities and has no closed form, though it is still a hyperplane in the *full* belief $\mu\in\Delta_\Omega$ by Theorem 1.
2. **Break-even price.** Theorem 6 gives $p^\ast(q,q+1,\mu)=\langle u_{q+1}-u_q,\mu\rangle$, affine in the belief. Because the map $\mu\mapsto U_a(\mu)$ is linear, a trader who prices by the posterior mean behaves exactly like a risk-neutral trader with a deterministic value: ambiguity about the deck alone cannot create a bid-ask spread without a risk or inventory term. This is the same observation as [HilbertSpaces](HilbertSpaces.md) Theorem 6, in geometric form.
3. **Distance to the pivotal boundary.** The bonus threshold is a hyperplane in $\Delta_\Omega$ and an unknown curved set in $\Delta_3$; Theorem 6 measures the distance in the full belief, and Theorem 7 records the ambient $\ell_\infty$-duality bound, which is conservative precisely because the extremal perturbation is not a difference of beliefs.

## 7. Where polyhedrality fails, and where it does not

**Theorem 8 (what an infinite action set does, and does not, do).** Let $\mathcal A$ be an arbitrary set with linear payoff $U_a(\mu)=\langle u_a,\mu\rangle$.
1. *Convexity, always.* $\mathcal C_a=\{\mu\in\Delta_\Omega:\langle u_a-u_q,\mu\rangle\ge0\ \forall q\in\mathcal A\}$ is closed and convex, and each pairwise boundary lies in the hyperplane $\{\langle u_a-u_q,\mu\rangle=0\}$.
2. *Finitely many actions: polyhedral.* If $\mathcal A$ is finite then $\mathcal C_a$ is a polytope (Theorem 1) and the arrangement has finitely many cells.
3. *Infinitely many actions: polyhedrality is not automatic.* Take $\Omega=\{1,2,3\}$, $u_a=0$, and $u_t=(-1,2t,-t^2)$ for $t\in[0,1]$. Then $\mathcal C_a=\{\mu\in\Delta:\ -\mu_1+2t\mu_2-t^2\mu_3\le0\ \forall t\in[0,1]\}$. The left side is concave in $t$ with unconstrained maximiser $t^\ast=\mu_2/\mu_3$, so the condition is $\mu_1\mu_3\ge\mu_2^2$ when $t^\ast\le1$ and $\mu_1\ge2\mu_2-\mu_3$ when $t^\ast>1$; the two pieces join tangentially at $\mu_2=\mu_3$, where both read $\mu_1\ge\mu_3$. On the *simplex* the constraint must be combined with $\mu_1+\mu_2+\mu_3=1$, and only then does it become a curve: eliminating $\mu_1$ gives
$$
\mu_2^2+\mu_2\mu_3+\mu_3^2=\mu_3 ,
$$
an arc from $(0,0,1)$ to $(1,0,0)$ which is the boundary wherever the parabola branch is active, i.e.\ where $\mu_2\le\mu_3$. Three points of that arc, all in $\Delta$, are
$$
P_1=\Bigl(\tfrac{11-\sqrt{85}}{16},\tfrac{\sqrt{85}-5}{16},\tfrac58\Bigr),\quad
P_2=\Bigl(\tfrac{3-\sqrt5}{4},\tfrac{\sqrt5-1}{4},\tfrac12\Bigr),\quad
P_3=\Bigl(\tfrac{13-\sqrt{69}}{16},\tfrac{\sqrt{69}-3}{16},\tfrac38\Bigr),
$$
numerically $(0.11128,0.26372,0.62500)$, $(0.19098,0.30902,0.50000)$, $(0.29334,0.33166,0.37500)$; each has $\mu_1\mu_3=\mu_2^2$ to machine precision and $\max_{t\in[0,1]}(-\mu_1+2t\mu_2-t^2\mu_3)=0$. The chord $P_1P_3$ meets the section $\mu_3=\tfrac12$ at $\mu_2=0.29769$, whereas the arc meets it at $\mu_2=0.30902$: the chord point $(0.20231,0.29769,0.5)$ has $\mu_1\mu_3-\mu_2^2=0.01253>0$ and lies strictly inside $\mathcal C_a$, so $P_2$ is not on the chord and the boundary arc is strictly convex, hence not a finite union of segments. Therefore $\mathcal C_a$ is closed, convex and *not* polyhedral. The earlier version of this item quoted the chart points $(\mu_1,\mu_2)=(0.01,0.05),(0.04,0.10),(0.09,0.15)$ on $\mu_3=\tfrac14$; those have $\mu_1+\mu_2=0.06,0.14,0.24$, and on the simplex $\mu_3=\tfrac14$ forces $\mu_1+\mu_2=\tfrac34$, so they are not points of $\Delta$ at all. The curvature is real, but it has to be exhibited on the simplex, where the normalisation adds a constraint the chart calculation ignores.
4. *Both earlier claims are false.* "A continuum of actions necessarily curves the chambers" fails when the payoff vectors repeat or lie in a fixed hyperplane arrangement; "a continuum never curves them" fails by part 3. Curvature in the linear-payoff model is produced by an infinite facet family whose envelope is genuinely quadratic — a finite family always gives a polytope (part 2), so what matters is the envelope of the constraint family, not the cardinality of $\mathcal A$ as such.

Curvature also arises from three further sources, none of them about the cardinality of $\mathcal A$:

1. **Concave utility.** With $u(q,\omega)=u(q\omega)$, $q$ strictly concave, the optimum solves $\mathbb E_\mu[u'(q\omega)\omega]=c'(q)$ and the level sets $\{q^\ast(\mu)=\text{const}\}$ are curved hypersurfaces, giving a semialgebraic stratification rather than a polyhedral one.
2. **Nonlinear reparameterisation.** In log-odds coordinates the hyperplane $\langle\Delta u,\mu\rangle=0$ becomes a curved hypersurface; the chambers are the same sets, the picture is not.
3. **Ambiguity aversion over a non-polytope.** Under $\max$-$\min$ over a set $\mathcal P$ the region is $\{\mu:\min_{P\in\mathcal P}\langle u_a-u_q,P\rangle\ge0\}$, polyhedral iff $\mathcal P$ is a polytope; for an entropic ball the boundary is smooth, and [RobustDuality](RobustDuality.md) computes the reservation price at the boundary.

**Obstruction 9 (the maximiser correspondence is not a function of $\gamma$).** Because the bonus term depends on the joint holding law, two worlds with the same goal-suit marginal $\gamma$ can produce different optimal actions. Any claim that "the strategy is a function of the goal-suit marginal" is therefore false in general, and the correct object is the policy correspondence $\mu\mapsto\arg\max_a U_a(\mu)$, analysed in [PolicySensitivity](PolicySensitivity.md).

[Gale, The Theory of Linear Economic Models](https://www.worldcat.org/oclc/1072009) · [Milgrom and Shannon, Monotone comparative statics](https://doi.org/10.2307/2951752).
