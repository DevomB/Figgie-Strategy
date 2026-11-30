# Metric geometry of strategic decision boundaries

[Canonical parameters, admissibility and settlement](../../Figgie.md).

[Polyhedral strategy](PolyhedralStrategy.md) described the chambers $C_a$ of the belief simplex on which action $a$ is optimal, and [projective geometry](ProjectiveGeometry.md) supplied the Hilbert metric $d_H$. This chapter puts the two together: it identifies the geodesics, proves that chambers are geodesically convex, quantifies how far a belief must move before the optimal action changes, and separates the three metrics (Hilbert, Fisher–Rao, Euclidean) that have been used to measure that movement. Every statement here is about a *fixed payoff array*: it is decision geometry, not equilibrium analysis.

## 1. Chambers

Let $\Omega$ be a finite world set, $A$ a finite action set with payoff vectors $u_a\in\mathbb R^\Omega$, and $\Delta^\circ$ the interior of the belief simplex. Write $C_a=\{\mu\in\Delta:\langle u_a,\mu\rangle\ge\langle u_b,\mu\rangle\ \forall b\in A\}$.

**Theorem 1 (chamber decomposition).** Each $C_a$ is a polyhedron, the collection $\{C_a\}$ covers $\Delta$, and on the relative interior of $C_a$ action $a$ is strictly optimal among the actions in its own tie class and never strictly dominated by another.

*Proof.* $C_a$ is the intersection of $\Delta$ with the finitely many half-spaces $\{\langle u_a-u_b,\mu\rangle\ge0\}$, hence a polyhedron. The cover is the identity $\max_a\langle u_a,\mu\rangle=\langle u_a,\mu\rangle$ for the maximising $a$. Strict optimality on $\mathrm{ri}\,C_a$ fails only for actions $b$ with $\langle u_a-u_b,\cdot\rangle\equiv0$ on the affine hull of $C_a$, which are exactly the tie class. $\square$

The distinct chambers are the regions of a hyperplane arrangement, $\{\langle u_a-u_b,\mu\rangle=0\}_{a<b}$ restricted to $\Delta$; the number of chambers is at most the number of realisable sign patterns and is generically the number of regions of the arrangement, not $|A|$.

*Figgie instance.* With valuation vector $v$, the actions "buy at $p$", "sell at $p$", "hold" have payoff differences linear in the posterior; the chambers are the regions where a quote is profitable, and the [opening geometry](../positions/OpeningGeometry.md) computations are chamber computations.

## 2. Geodesics of the Hilbert metric

**Theorem 2 (straight segments are geodesics, with their own parametrisation).** Let $a=\min_\omega\mu_\omega/\nu_\omega$, $b=\max_\omega\mu_\omega/\nu_\omega$, and $\mu_t=(1-t)\mu+t\nu$. Then for $0\le s\le t\le1$,
$$
d_H(\mu_s,\mu_t)=\varphi(t)-\varphi(s),\qquad \varphi(t)=\log\frac{1-t+tb}{1-t+ta},
$$
so $\varphi(0)=0$, $\varphi(1)=d_H(\mu,\nu)=\log(b/a)$, and the Euclidean segment is a $d_H$-geodesic. The parametrisation is not affine: $d_H(\mu_0,\mu_t)=\varphi(t)\ne t\,\varphi(1)$ in general. Every $d_H$-geodesic is a subsegment of a straight chord.

*Proof.* $\mu_{t,\omega}=\nu_\omega(1-t+tr_\omega)$ with $r_\omega=\mu_\omega/\nu_\omega$, so $\mu_{t,\omega}/\mu_{s,\omega}=g_{r_\omega}(t)/g_{r_\omega}(s)$ with $g_r(t)=1-t+tr$. For fixed $0\le s<t\le1$ the map $r\mapsto g_r(t)/g_r(s)$ is Möbius with derivative $\frac{t-s}{(g_r(s))^2}>0$, hence strictly increasing, so it carries $\max_\omega r_\omega=b$ to the maximum of the ratio and $\min_\omega r_\omega=a$ to the minimum. Therefore
$$
d_H(\mu_s,\mu_t)=\log\frac{g_b(t)/g_b(s)}{g_a(t)/g_a(s)}=\varphi(t)-\varphi(s).
$$
The identification of all geodesics with chords is the classical theorem of Hilbert geometry on a convex cone (Lemmens–Nussbaum, cited); the display shows the chords are geodesics and computes their arc length. $\square$

**Corollary 3 (chambers are geodesically convex).** If $\mu,\nu\in C_a$ then the whole segment lies in $C_a$, so $d_H(\mu,\nu)$ is realised by a path inside the chamber.

*Proof.* Each constraint $\langle u_a-u_b,\cdot\rangle\ge0$ is linear, hence holds on the segment. $\square$

Geodesic convexity is what makes the distance from a belief to a boundary meaningful: the shortest path to an exit leaves through a single facet, and the exit point is where a tie occurs, so both adjacent actions are optimal there — the [subgradient](../foundations/Equilibria.md) of the value function.

## 3. Fisher–Rao geodesics are not these geodesics

**Theorem 4 (Fisher–Rao distance on the simplex).** With $ds^2=\sum_\omega dp_\omega^2/p_\omega$,
$$
d_{FR}(p,q)=2\arccos\sum_\omega\sqrt{p_\omega q_\omega},
$$
and the geodesic is
$$
p_t=\frac{\bigl(\sin((1-t)\theta)\sqrt p+\sin(t\theta)\sqrt q\bigr)^2}{\sin^2\theta},\qquad \theta=\arccos\sum_\omega\sqrt{p_\omega q_\omega},
$$
which is not the segment $(1-t)p+tq$ unless $p=q$ or the support of $p$ and $q$ has size two.

*Proof.* The substitution $y_\omega=2\sqrt{p_\omega}$ maps the simplex isometrically onto the intersection of the sphere of radius $2$ with the positive orthant, since $ds^2=4\sum_\omega dy_\omega^2$. Great-circle distance there is $2\arccos\frac{\langle y,y'\rangle}{4}=2\arccos\sum_\omega\sqrt{p_\omega q_\omega}$, and great circles map to the stated curves. Squaring is strictly convex, so the curve leaves the chord unless $\sqrt p$ and $\sqrt q$ are collinear, i.e. unless the support has size two. $\square$

| $p,q$ | Hilbert chord midpoint | Fisher–Rao midpoint | $d_H$ | $d_{FR}$ |
|---|---|---|---|---|
| $(0.98,0.02)$, $(0.20,0.80)$ | $(0.590,0.410)$ | $(0.658,0.342)$ | $5.278$ | $1.931$ |

So the two geometries disagree on both the path and the number. Neither is "the" belief distance: $d_H$ is the metric under which Bayesian updating is an isometry (Theorem 5 of [ProjectiveGeometry](ProjectiveGeometry.md)), $d_{FR}$ is the metric of statistical estimation and of the Cramér–Rao bound ([Fisher–Rao](FisherRao.md)), and the Euclidean metric on $\Delta$ is the metric in which a sampling error is measured.

## 4. Evidence paths

An *evidence path* is a finite sequence $\mu_0\to\mu_1\to\cdots\to\mu_n$ in which each step is a Bayesian update, hence a diagonal isometry of $d_H$ ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 5).

**Theorem 5 (path length dominates straight distance; equality characterisation).** For any evidence path,
$$
\sum_{k=1}^{n}d_H(\mu_{k-1},\mu_k)\ \ge\ d_H(\mu_0,\mu_n),
$$
with equality iff $\mu_0,\dots,\mu_n$ lie on a single chord in that order.

*Proof.* Triangle inequality. In a geodesic metric space equality in the triangle inequality holds iff the points lie on a common geodesic in order, and by Theorem 2 the geodesics are the chords. $\square$

The inequality is *strict* whenever the evidence moves the belief off the chord, which is the generic case: a sequence of likelihoods rescales coordinates by different factors, and the isometry moves the belief along a projective orbit that is not the chord. The economic reading: a belief reached by a long, indirect evidentiary route is far from the prior in Hilbert distance, but the route itself cannot be shorter than the chord — and the chord is traversable only by a *single* update whose likelihood ratio is proportional to $\mu/\nu$ coordinatewise, which need not be an available signal.

## 5. How far to a boundary

**Theorem 6 (binary boundary distance, exact).** On $\Delta_1$ with a break-even posterior $p^\ast\in(0,1)$,
$$
d_H\bigl(p,\{p^\ast\}\bigr)=\bigl\lvert\operatorname{logit}p-\operatorname{logit}p^\ast\bigr\rvert .
$$

*Proof.* [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 4. $\square$

**Theorem 7 (which ball contains which).** For all $\mu,\nu\in\Delta^\circ$,
$$
\operatorname{TV}(\mu,\nu)\le\tfrac12\bigl(e^{d_H(\mu,\nu)}-1\bigr),
$$
so the $d_H$-ball of radius $r$ is contained in the TV ball of radius $\tfrac12(e^r-1)$ around the same centre. The converse containment fails outright: for every $\delta>0$ and every $R>0$ there are $\mu,\nu$ with $\operatorname{TV}(\mu,\nu)\le\delta$ and $d_H(\mu,\nu)\ge R$, so no radius function $\rho$ satisfies $\operatorname{TV}\le\delta\Rightarrow d_H\le\rho(\delta)$.

*Proof.* The display is [ProjectiveGeometry](ProjectiveGeometry.md) Proposition 3. For the failure take $\Omega=\{1,2\}$, $\mu=(1-\epsilon,\epsilon)$, $\nu=(1-\eta,\eta)$: then $\operatorname{TV}=\lvert\epsilon-\eta\rvert$ while $d_H=\lvert\operatorname{logit}(1-\epsilon)-\operatorname{logit}(1-\eta)\rvert\to\infty$ as $\eta\to0$ at fixed $\epsilon$. $\square$

**Corollary 8 (decision stability radius).** Let $\mu\in C_a$ with $\delta:=\inf_{\nu\notin C_a}d_H(\mu,\nu)>0$, and $W(\mu)=\max_a\langle u_a,\mu\rangle$. Then for every $\mu'$ with $d_H(\mu,\mu')\le r<\delta$ the action $a$ remains optimal at $\mu'$, and
$$
\lvert W(\mu')-W(\mu)\rvert\le\Bigl(\max_a\lVert u_a\rVert_\infty\Bigr)\bigl(e^{r}-1\bigr).
$$

*Proof.* The first claim is the definition of $\delta$. The second is [ProjectiveGeometry](ProjectiveGeometry.md) Corollary 11, which needs no contraction — only the metric comparison. $\square$

Corollary 8 is the honest form of "the strategy is robust to belief error": the robustness is a *radius*, it is measured in the metric under which updating is an isometry, and it converts to payoff error only exponentially. A statement of the form "a small belief error changes the value by a small amount" is true in the Euclidean metric on $\Delta$, where the value is $1$-Lipschitz in the belief for each payoff vector and no exponential appears — the price of using the invariant metric is that the conversion is exponential and that the radius can be infinite.

## 6. What this does and does not settle

Chambers are convex and geodesically convex; the Hilbert geodesics are the chords, non-affinely parametrised; the Fisher–Rao geodesics are different curves; and the two metrics give different distances and different robustness radii. None of this is equilibrium analysis: the payoff vectors $u_a$ are fixed, the opponents' strategies are held fixed, and a chamber boundary is a tie in *one* player's decision problem. When opponents respond, the correct object is the policy correspondence of [PolicySensitivity](PolicySensitivity.md), and the stability question becomes a fixed-point question rather than a metric one.

[Lemmens and Nussbaum, Nonlinear Perron–Frobenius Theory](https://doi.org/10.1017/CBO9781139026079) · [Amari, Information Geometry and Its Applications](https://doi.org/10.1007/978-4-431-55978-8).
