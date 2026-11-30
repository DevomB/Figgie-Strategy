# Exact projective decision robustness

This chapter carries the monograph's principal new result. It answers one question exactly: **how much must a posterior be distorted, measured in the metric under which Bayesian updating is an isometry, before a profitable net transaction becomes unprofitable** — and, with a fixed action menu, before the nominally optimal action stops being optimal. The answer is a closed form in terms of two numbers, the expected gain and the expected loss.

The reason to measure distortion in the Hilbert metric is not that it is fashionable but that it is the only one of the standard information metrics for which the answer is exact and attained by an explicit reweighting, and in which a Bayesian update is an isometry ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 3 and Corollary 4). Entropic robustness ([EntropicRobustness](EntropicRobustness.md)) answers the same question for $D_{\mathrm{KL}}$ and is not in closed form except on binary supports; total variation is unbounded relative to $d_H$ ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 9), so a TV ball carries almost no decision information near the boundary of the simplex, while the $d_H$ ball carries exact information everywhere. Section 7 collects all six geometries side by side.

Throughout, $\Omega$ is a finite hidden-world set with $\lvert\Omega\rvert=N\ge2$; $\Delta$ is the probability simplex, $\Delta^\circ$ its relative interior; $\mu\in\Delta^\circ$ is the nominal posterior, which is assumed strictly positive; $G\in\mathbb R^\Omega$ is a *net transaction payoff* — the realised change in wealth, including the price paid, if the transaction is executed — so that $G>0$ on the states where it gains and $G<0$ where it loses. The transaction is profitable at $\nu$ when $\mathbb E_\nu[G]>0$.

## 1. The two numbers

$$
A=\mathbb E_\mu[G_+]=\sum_{\omega}\mu_\omega\max(G_\omega,0),\qquad
B=\mathbb E_\mu[G_-]=\sum_{\omega}\mu_\omega\max(-G_\omega,0),
$$

so that $\mathbb E_\mu[G]=A-B$. These are not normalisations of anything: $A$ is the nominal expected gain and $B$ the nominal expected loss, both in currency units. Put $m=\min_\omega G_\omega$ and $M=\max_\omega G_\omega$.

**Definition 1 (projective robustness radius).**
$$
R_H(G;\mu)=\inf\bigl\{d_H(\mu,\nu):\ \nu\in\Delta^\circ,\ \mathbb E_\nu[G]\le0\bigr\}.
$$

Three conventions matter and are adopted once:

* $d_H(\mu,\nu)=\log\frac{\max_\omega\nu_\omega/\mu_\omega}{\min_\omega\nu_\omega/\mu_\omega}$ for $\mu,\nu\in\Delta^\circ$ ([ProjectiveGeometry](ProjectiveGeometry.md) Definition 1); it is symmetric in its two arguments ($\mu/\nu$ is the reciprocal ratio set) and is not a function of either argument alone.
* If $\nu$ vanishes where $\mu$ does not we set $d_H(\mu,\nu)=+\infty$. With this convention the infimum in Definition 1 is unchanged when the constraint $\nu\in\Delta^\circ$ is relaxed to $\nu\in\Delta$: strictly positive $\nu$ are feasible, and every additional feasible point has infinite distance. So *projective* robustness is a statement about distortion of likelihoods, and support elimination is not a cheaper way to break a transaction — it is an infinitely expensive one. This is exactly where the projective and entropic answers diverge: under $D_{\mathrm{KL}}$ the support elimination is free whenever $\mu(\{G\le0\})>0$, which is what produces the $-\log\mathbb P(G=0)$ and $+\infty$ regimes of [EntropicRobustness](EntropicRobustness.md).
* Nothing below requires $\mu$ to be the equilibrium belief of a game. $\mu$ is a belief, $G$ is a payoff, and the radius is a property of the pair.

## 2. The radius, exactly

**Theorem 2 (projective robustness radius).**
$$
\boxed{
R_H(G;\mu)=
\begin{cases}
0, & A\le B,\\[2pt]
\log\dfrac AB, & A>B>0,\\[6pt]
+\infty, & A>0,\ B=0 .
\end{cases}}
$$

The four cases are exhaustive: $A\le B$ covers break-even and net-losing transactions; $A>B$ with $B>0$ is the profitable mixed-sign regime; $A>B$ with $B=0$ means $G\ge0$ $\mu$-a.e. with $G>0$ somewhere on a set of positive $\mu$-mass, a transaction with no downside at the nominal belief.

*Proof.* **Reduction to a box.** Write $\nu_\omega=\mu_\omega s_\omega/c$ with $c=\sum_\omega\mu_\omega s_\omega$ and $s\in(0,\infty)^\Omega$. Then $\mathbb E_\nu[G]$ is invariant under rescaling $s$, so normalise $\min_\omega s_\omega=1$; then $d_H(\mu,\nu)=\log\max_\omega s_\omega$. Writing $r=d_H(\mu,\nu)$, the feasible set is exactly
$$
s_\omega\in[1,e^{r}]\quad\text{for all }\omega,\qquad \max_\omega s_\omega=e^r .
$$

**Lower bound.** Suppose $r<\log(A/B)$ when $A>B>0$. Since $s_\omega\ge1$ on $\{G>0\}$ and $s_\omega\le e^r$ on $\{G<0\}$,
$$
\sum_\omega\mu_\omega s_\omega G_\omega
=\sum_{G>0}\mu_\omega s_\omega G_\omega-\sum_{G<0}\mu_\omega s_\omega(-G_\omega)
\ \ge\ \sum_{G>0}\mu_\omega G_\omega-e^r\sum_{G<0}\mu_\omega(-G_\omega)
=A-e^rB>0 .
$$
The denominator $\sum_\omega\mu_\omega s_\omega$ is positive, so $\mathbb E_\nu[G]>0$. Hence $R_H\ge\log(A/B)$: no posterior at projective distance below $\log(A/B)$ makes the transaction unprofitable. The same computation with $B=0$ gives $A-e^rB=A>0$ for every $r$, so $R_H=+\infty$.

**Attainment.** If $A>B>0$ take
$$
s_\omega=\begin{cases}1, & G_\omega\ge0,\\ A/B, & G_\omega<0,\end{cases}
\qquad \nu^\ast_\omega=\frac{\mu_\omega s_\omega}{\sum_\omega\mu_\omega s_\omega}.
$$
Then $\max s=A/B$, $\min s=1$, so $d_H(\mu,\nu^\ast)=\log(A/B)$, and the numerator is $A-(A/B)B=0$, so $\mathbb E_{\nu^\ast}[G]=0$. Hence $R_H\le\log(A/B)$, and with the lower bound, equality.

**The degenerate case.** If $A\le B$ then $\mathbb E_\mu[G]\le0$ and $\nu=\mu$ is feasible at distance $0$. $\square$

**Corollary 3 (what the radius is not).** $R_H$ is not a function of the nominal value $\mathbb E_\mu[G]=A-B$ alone, and not of the scale of $G$ alone: it is the logarithm of the ratio of the two one-sided moments. A transaction with the same mean can have $R_H=0$ (mean zero, $A=B$) or $R_H$ arbitrarily large ($B$ small, $A$ close to $B$). It is invariant under $G\mapsto\lambda G$ for $\lambda>0$ and under adding a $\mu$-a.e. constant: both leave $A/B$ unchanged.

## 3. Attainment, the least favourable posterior, and equality

**Theorem 4 (the set of least favourable posteriors).** Let $A>B>0$ and $\rho=\log(A/B)$.

1. $\nu$ attains the infimum in Definition 1 **iff** there is $c>0$ with
$$
\nu_\omega\propto c\,\mu_\omega\ (G_\omega>0),\qquad
\nu_\omega\propto c\,\tfrac AB\,\mu_\omega\ (G_\omega<0),\qquad
\nu_\omega\propto c\,t_\omega\mu_\omega\ (G_\omega=0),\quad t_\omega\in[1,A/B],
$$
The scale $c$ is immaterial, and $d_H(\mu,\nu)=\rho$ holds automatically, because then $\max_\omega s_\omega=A/B$, attained on $\{G<0\}$, and $\min_\omega s_\omega=1$, attained on $\{G>0\}$.
2. Consequently the least favourable posterior is unique iff $\mu(\{G=0\})=0$; otherwise the attainment set is the product of the intervals over the zero-payoff states, a set whose dimension is the number of zero-payoff states carrying positive $\mu$-mass minus one.
3. For every $\rho<\log(A/B)$ the infimum is not attained, and the value $\mathbb E_\nu[G]$ at distance $\rho$ is strictly positive.

*Proof.* (1) Equality in the lower bound requires equality in both $\sum_{G>0}\mu s G\ge A$ and $\sum_{G<0}\mu s(-G)\le e^rB$, i.e. $s=1$ $\mu$-a.e. on $\{G>0\}$ and $s=e^r$ $\mu$-a.e. on $\{G<0\}$; on $\{G=0\}$ the value of $s$ enters neither the numerator nor the sign, and $d_H=\rho$ only requires $1\le s\le A/B$ there. (2) is immediate from (1): normalisation fixes the scale $c$. (3) For $r<\log(A/B)$ the numerator is $\ge A-e^rB>0$ strictly, and it can be made arbitrarily close to $A-e^rB$ by $s\to e^r$ on $\{G<0\}$, so the value tends to $0$ but is never $0$. $\square$

Part (3) is the precise content of "the boundary is approached but not crossed": the infimum in Definition 1 is attained exactly at the critical radius, and exactly on the set of Theorem 4. In particular the least favourable posterior of the mixed-sign case is *not* obtained by pushing a posterior onto a boundary face of the simplex — it stays strictly positive, and the loss of profitability is a redistribution of likelihood between the gain states and the loss states.

**Corollary 5 (two equality regimes).**
1. *Break-even*: if $A=B>0$ then $R_H=0$ and the least favourable posterior is $\mu$ itself, where $\mathbb E_\mu[G]=0$ exactly. The nominal belief sits on the decision boundary.
2. *One-sided*: if $B=0<A$ then $R_H=+\infty$ and no finite projective distortion breaks the transaction, because a strictly positive posterior always retains mass on a gain state. Under a KL budget the transaction *is* breakable at cost $-\log\mathbb P_\mu(G>0)$ ([EntropicRobustness](EntropicRobustness.md)); the two answers differ because the KL ball contains boundary points and the projective ball does not.

## 4. Robust profitability under a bounded radius

**Theorem 6 (guaranteed transaction value over a projective ball).** Let $r\ge0$ and $\mathcal B_r=\{\nu\in\Delta^\circ:d_H(\mu,\nu)\le r\}$. Then
$$
\inf_{\nu\in\mathcal B_r}\mathbb E_\nu[G]
=\min_{S\subseteq\Omega}\frac{A-B+(e^r-1)\bigl(a(S)-b(S)\bigr)}{1+(e^r-1)\mu(S)},
\qquad
a(S)=\!\!\sum_{\omega\in S,\,G_\omega>0}\!\!\mu_\omega G_\omega,\quad
b(S)=\!\!\sum_{\omega\in S,\,G_\omega<0}\!\!\mu_\omega(-G_\omega),
$$
the minimum being over the $2^N$ subsets, and in particular
$$
\mathbb E_\nu[G]\ \ge\ e^{-r}\bigl(A-e^rB\bigr)\qquad\text{for all }\nu\in\mathcal B_r .
$$

*Proof.* In the coordinates of Theorem 2's proof, $\mathcal B_r$ corresponds to the box $[1,e^r]^\Omega$ together with $\max_\omega s_\omega=e^r$, and $\mathbb E_\nu[G]=N(s)/D(s)$ with $N(s)=A-B+(e^r-1)(a(S_s)-b(S_s))$, $D(s)=1+(e^r-1)\mu(S_s)$, where $S_s=\{\omega:s_\omega=e^r\}$ at a vertex. A ratio of affine functions with positive denominator attains its minimum over a polytope at a vertex (the level set $\{N-cD\le0\}$ is a half-space, so the least $c$ for which it contains the polytope is realised at a vertex), which gives the displayed minimum. For the bound, $N(s)\ge A-e^rB$ and $D(s)\le e^r$, and the numerator is positive whenever $r<\log(A/B)$. Composing with $G\mapsto-G$ gives the corresponding maximum. $\square$

The subset formula is the exact answer and is cheap: $2^N$ terms, no optimisation. The closed bound $e^{-r}(A-e^rB)$ is exact at $r=0$ (value $A-B$, the nominal expectation) and at $r=\log(A/B)$ (value $0$, consistent with Theorem 2); in between it is conservative. Note also that the infimum is attained, since $\mathcal B_r$ is compact in the $s$-coordinates and the objective is continuous.

**Corollary 7 (robust decision).** With a fixed action menu $A$ and $W(\mu)=\max_{a}\langle u_a,\mu\rangle$, action $a$ is optimal at every $\nu\in\mathcal B_r$ **iff**
$$
r\le\min_{b\ne a}\ R_H(u_a-u_b;\mu),
$$
with the convention that the minimum over the empty set is $+\infty$; and then $\lvert W(\nu)-W(\mu)\rvert\le(\max_a\lVert u_a\rVert_\infty)(e^r-1)$.

*Proof.* $a$ stays optimal iff $\langle u_a-u_b,\nu\rangle\ge0$ for all $b$ and all $\nu\in\mathcal B_r$. By Theorem 2 applied to $G=u_a-u_b$, every belief with $\mathbb E_\nu G<0$ satisfies $d_H(\mu,\nu)>R_H(G;\mu)$: the infimum defining $R_H$ is over the closed reversal region $\{\mathbb E_\nu G\le0\}$, and in the mixed-sign case it is attained on its boundary $\{\mathbb E_\nu G=0\}$, which is a tie and not a reversal. Hence $r\le R_H$ suffices; and for $r>R_H$ the strictly reversing beliefs, whose distances approach $R_H$ from above, meet $\mathcal B_r$, so $a$ is not optimal on all of it. The value bound is the triangle inequality for the maximum of linear functions plus $\lVert\mu-\nu\rVert_1\le e^{d_H}-1$ ([ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5). $\square$

The inequality is not strict at the boundary, and the difference matters: at $r=R_H$ the least favourable posterior is a tie, so the decision survives; one step beyond it, it does not. In particular a nominal tie, $R_H=0$, is robust only for $r=0$.

## 5. Action menus: contrasts, ties, labels and value

For an action menu $A$ define, for $a\ne b$,
$$
G_{ab}=u_a-u_b,\qquad
R_{ab}(\mu)=R_H(G_{ab};\mu),\qquad
R(a,\mu)=\min_{b\ne a}R_{ab}(\mu).
$$

**Proposition 8 (structure of the multi-action radius).** Suppose $a$ is optimal at $\mu$.

1. $R_{ab}(\mu)=0$ iff $\mathbb E_\mu[G_{ab}]\le0$ iff $b$ is at least as good as $a$ at $\mu$; hence $R(a,\mu)=0$ iff some $b\ne a$ ties with $a$ at $\mu$. An action that is *strictly* optimal therefore has $R(a,\mu)>0$.
2. $R_{ab}(\mu)=+\infty$ iff $u_a-u_b\ge0$ $\mu$-a.e. with strict inequality on a set of positive $\mu$-mass — that is, iff $b$ is dominated by $a$ at the nominal belief. Dominated rivals impose no robustness constraint, which is correct: they are never optimal, and moving the belief does not make them so at any finite projective cost.
3. If $u_b=u_a$ identically then $R_{ab}=0$ and $R(a,\mu)=0$, yet the optimal *value* is unaffected at every belief. This is why the label and the value must be distinguished:
$$
R_{\text{lab}}(a,\mu)=\min_{b\ne a}R_{ab}(\mu),
\qquad
R_{\text{val}}(a,\mu)=\min_{b:\ u_b\ne u_a}R_{ab}(\mu),
$$
and $R_{\text{lab}}\le R_{\text{val}}$, with equality iff no other action shares $a$'s payoff vector.
4. If $a$ is uniquely optimal then the nearest reversal point is at distance $R_{\text{val}}(a,\mu)$, and it is the posterior $\nu$ of Theorem 4 applied to the contrast $G_{ab}$ of the minimising rival $b$: there $a$ and $b$ are exactly tied and every other action is strictly worse, provided $r<R_{\text{val}}$ and $b$ was the unique minimiser.

*Proof.* (1) $\mathbb E_\mu[G_{ab}]=\langle u_a-u_b,\mu\rangle$; Theorem 2 gives $R=0$ iff $A\le B$ iff $\langle u_a-u_b,\mu\rangle\le0$. (2) $R=+\infty$ iff $A>0=B$, i.e.\ $G_{ab}\ge0$ $\mu$-a.e.\ with positive mass on $\{G_{ab}>0\}$, i.e.\ $\langle u_a-u_b,\nu\rangle>0$ for every $\nu\in\Delta^\circ$; such $b$ can never be optimal. (3) $G_{ab}\equiv0$ gives $A=B=0$. (4) is Theorem 4 applied to the minimising contrast. $\square$

The asymmetric tie-breaking rule of a trading protocol does not enter: $R$ is a property of payoffs, not of which action the player happens to name among ties. That separation was missing from the earlier version of [PolyhedralStrategy](PolyhedralStrategy.md) and is the reason [PolicySensitivity](PolicySensitivity.md) treats the policy *correspondence* rather than a function.

**Corollary 9 (comparison with the polyhedral radii).** Let $d=u_a-u_b$, $\mu\in\Delta^\circ$, $\langle d,\mu\rangle>0$. The two ambient inequalities give lower bounds on the simplex-constrained distances:
$$
\frac{\langle d,\mu\rangle}{\lVert d\rVert_2}\ \le\ \operatorname{dist}_2\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr)\quad\text{and}\quad
\frac{\langle d,\mu\rangle}{\operatorname{osc}(d)}\le\operatorname{dist}_{\mathrm{TV}}\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr),
$$
and both bounds are attained exactly under the capacity conditions of [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6(3) for total variation (where the value is $\langle d,\mu\rangle/\operatorname{osc}(d)$ whenever the two extreme sets can absorb the transfer) and Theorem 6(5) for the Euclidean distance (where the value is $\langle d,\mu\rangle/\lVert\tilde d\rVert_2$ whenever the affine-hull projection falls in the simplex). The ambient duality bound $\langle d,\mu\rangle/\lVert d\rVert_\infty$, which [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 7 proves sharp over $\mathbb R^\Omega$, is *not* in general the simplex-constrained TV radius: the simplex constraint can only increase the distance, and the extremal ambient perturbation $\varepsilon\operatorname{sign}(d_j)e_j$ is not a difference of beliefs.

*Proof.* The oscillation inequality $\lvert\langle d,\nu-\mu\rangle\rvert\le\tfrac12\operatorname{osc}(d)\lVert\nu-\mu\rVert_1$ ([PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6) gives $\lVert\nu-\mu\rVert_1\ge2\langle d,\mu\rangle/\operatorname{osc}(d)$ for any $\nu$ with $\langle d,\nu\rangle\le0$. The $\ell_2$ statement is $\lvert\langle d,\nu-\mu\rangle\rvert\le\lVert d\rVert_2\lVert\nu-\mu\rVert_2$ with $\lVert d\rVert_2\ge\lVert d\rVert_\infty$; both are ambient inequalities, hence lower bounds on the constrained distance. The attainment condition is the equality case of Hölder with the support of $\nu-\mu$. $\square$

## 6. The exact answer for the other geometries

Fix a contrast $d\in\mathbb R^\Omega$, a nominal $\mu\in\Delta^\circ$, and $e=\langle d,\mu\rangle>0$. Two geometries give closed forms for the *radius of the half-space* and the rest do not; the binary case ($N=2$) is closed in all six, and that is where the comparison is exact rather than asymptotic.

**Theorem 10 (binary case, all six).** On $\Omega=\{L,H\}$ write $d=(d_L,d_H)$, $d_H>d_L$, $\mu=(1-q,q)$, and let $q^\ast=-d_L/(d_H-d_L)$ be the break-even probability of the high state, so that $e=(d_H-d_L)(q-q^\ast)$.

| Geometry | radius from $\mu$ to $\{\mathbb E_\nu[d]\le0\}$ |
|---|---|
| Hilbert $d_H$ | $\bigl\lvert\log\frac{q(1-q^\ast)}{q^\ast(1-q)}\bigr\rvert$ |
| total variation | $\lvert q-q^\ast\rvert$ |
| KL, $\inf D_{\mathrm{KL}}(\nu\Vert\mu)$ | $q^\ast\log\frac{q^\ast}{q}+(1-q^\ast)\log\frac{1-q^\ast}{1-q}$ |
| KL, $\inf D_{\mathrm{KL}}(\mu\Vert\nu)$ | $q\log\frac{q}{q^\ast}+(1-q)\log\frac{1-q}{1-q^\ast}$ |
| Fisher–Rao | $2\arccos\bigl(\sqrt{qq^\ast}+\sqrt{(1-q)(1-q^\ast)}\bigr)$ |
| Euclidean $\ell_2$ | $\sqrt2\,\lvert q-q^\ast\rvert$ |
| Wasserstein$_1$ on $\{L,H\}$ with $D=\lvert H-L\rvert$ | $D\lvert q-q^\ast\rvert$ |

*Proof.* All seven are the distance from a point to a point (the feasible set is the single point $q^\ast$ in the one-dimensional simplex): Hilbert by [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 6; TV and $\ell_2$ by direct computation; KL by the Gibbs inequality applied at $q^\ast$; Fisher–Rao by [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 7; Wasserstein$_1$ because the optimal coupling between $(q,1-q)$ and $(q^\ast,1-q^\ast)$ moves $\lvert q-q^\ast\rvert$ mass across the distance $D$. $\square$

Note that the two KL directions differ, and that the *reverse* KL is the one that appears in the entropic robustness theorem for the dual reason: the dual $\sup_\lambda-\log\mathbb E_\mu e^{-\lambda d}$ is the forward projection. Both are displayed because the earlier literature in this repository used them interchangeably.

**Proposition 11 (general $N$: what is exact and what is not).**

1. *Total variation.* $\operatorname{dist}_{\mathrm{TV}}\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr)\ge e/\operatorname{osc}(d)$, with equality iff the capacity condition of [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6(3) holds — with $D^{\pm}=\arg\max/\arg\min d$ and $t=e/\operatorname{osc}(d)$, that is $\mu(D^+)\ge t$ and $1-\mu(D^-)\ge t$; when it fails the value is strictly larger and equals the transportation program of Theorem 6(4) there.
2. *Euclidean.* The affine-hull projection is $\nu^\ast=\mu-\lambda(d-\bar d\mathbf 1)$, $\lambda=e/\lVert d-\bar d\mathbf 1\rVert_2^2$, $\bar d=\frac1N\sum_\omega d_\omega$; then $\operatorname{dist}_2=e/\lVert d-\bar d\mathbf 1\rVert_2$ **if** $\nu^\ast\in\Delta$, and strictly more otherwise, the true value being the minimum over faces of the simplex containing the projection.
3. *Hilbert.* Exact by Theorem 2 with $G=d$: $R_H=\log(A/B)$ on the mixed-sign profitable region.
4. *KL.* No closed form beyond $N=2$; the value is $\sup_{\lambda\ge0}-\log\mathbb E_\mu[e^{-\lambda d}]$ ([EntropicRobustness](EntropicRobustness.md) Theorem 3), and the minimiser is the exponential tilt $\nu_\lambda\propto\mu e^{-\lambda d}$ at the $\lambda$ where the constraint binds, when such $\lambda$ exists.
5. *Fisher–Rao.* No closed form; the value is $2\arcsin$ of the geodesic distance to the indifferences submanifold, characterised variationally by Theorem 7 of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) and bounded below by the Hilbert radius through $d_{FR}\ge$ (the chord length in the $\sqrt p$ embedding), which is *not* a Lipschitz comparison and must not be used as one.

*Proof.* (1) is the oscillation inequality with its equality case. (2) is Lagrange multipliers on the affine hull $\{\sum\nu=1\}$ followed by feasibility. (3) is Theorem 2. (4) is the standard convex-dual computation; see [EntropicRobustness](EntropicRobustness.md). (5) follows since both are metrics on the same manifold and the Fisher–Rao geodesic is the great circle of Theorem 7 there, whereas the Hilbert geodesic is a chord. $\square$

The honest summary: **exact closed forms exist in the projective geometry (all $N$), in total variation and Euclidean geometry (with explicit feasibility conditions), and on binary supports in every geometry.** In the remaining cases the strongest available statements are variational characterisations and sharp bounds. Claiming more would be the defect this chapter exists to avoid.

## 7. What the radius means

**Likelihood-ratio distortion.** By Theorem 4 the least favourable posterior is a two-level reweighting: it multiplies the likelihood of every gain state by a common factor and every loss state by another, with a free choice only on states where the transaction neither gains nor loses. The radius $\log(A/B)$ is therefore the logarithm of the ratio of nominal expected gain to nominal expected loss — the *odds of the transaction*, in the same sense in which $\log\frac{q}{1-q}$ is the odds of a state. A transaction priced at even odds has $R_H=0$: it is already on the boundary, and no distortion is needed to break it.

**Relation to Bayesian geometry.** Because updating is an isometry in this metric ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 3 and Corollary 4), a likelihood ratio that is common across states does not change $R_H$: the *evidence* moves the belief and the radius together. Only the *asymmetry* of the likelihood across gain and loss states changes the radius, and by exactly the amount it moves the log-odds of the transaction. This is the structural reason the theory lives in projective geometry: $A/B$ is a likelihood ratio, and likelihood ratios are what the metric preserves.

**Relation to entropic robustness.** The two radii answer different questions. $R_H$ is a distortion of *likelihoods* and is a metric distance; the entropic radius $\rho^\ast$ is a distortion of *probabilities* measured by relative entropy and equals a Cramér–Chernoff-type exponent. They coincide on binary supports up to the reparametrisation of Theorem 10, which is a coincidence of dimension one and not a general identity.

**Relation to sequence risk.** The one-sided moments $A,B$ are exactly the objects of [SequenceRisk](../positions/SequenceRisk.md): the survivable factor of a repeated transaction is $\mathbb E[Y_+]/\mathbb E[Y_-]$, and the radius is its logarithm. A strategy with a large survivable factor is projectively robust; a strategy near even odds is not, whatever its nominal edge.

**Relation to information acquisition (heuristic, not established here).** By Theorem 6 the guaranteed value over a ball of radius $r$ is positive iff $r<\log(A/B)$. An observation moves the posterior, hence both $A/B$ and the radius at the new posterior; whether acquiring it is worth its cost is a value-of-information question, and the monotone comparison one would want — "a signal is worth acquiring iff it raises the log-odds of the transaction by more than the radius moves" — is *not* proved in this monograph and is recorded in [OpenProblems](../../OpenProblems.md).

**What this does not give.** It is not an equilibrium statement: $\mu$ is a belief, not a fixed point of a strategic interaction, and $G$ is fixed. When opponents respond to the player's belief, the reversal set is not a half-space and the radius of Definition 1 is the *fixed-opponent* radius. The gap between the fixed-opponent radius and the strategic one is precisely the object of [PolicySensitivity](PolicySensitivity.md) and [BeliefDynamics](BeliefDynamics.md) Theorems 9–11, and it is not closed here.

[Lemmens and Nussbaum, Nonlinear Perron–Frobenius Theory](https://doi.org/10.1017/CBO9781139026079) · [Cover and Thomas, Elements of Information Theory](https://doi.org/10.1002/047174882X) · [Boyd and Vandenberghe, Convex Optimization](https://doi.org/10.1017/CBO9780511804441).
