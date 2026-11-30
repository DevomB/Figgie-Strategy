# Metric geometry of strategic decision boundaries

[Canonical parameters, admissibility and settlement](../../Figgie.md).

[Polyhedral strategy](PolyhedralStrategy.md) described the chambers $C_a$ of the belief simplex on which action $a$ is optimal, and [projective geometry](ProjectiveGeometry.md) supplied the Hilbert metric $d_H$. This chapter puts the two together: it identifies the geodesics, shows what geodesic convexity of a chamber does and does not give, quantifies how far a belief must move before the optimal action changes, and separates the three metrics (Hilbert, Fisher–Rao, Euclidean) that have been used to measure that movement. Every statement here is about a *fixed payoff array*: it is decision geometry, not equilibrium analysis.

## 1. Chambers and the arrangement they generate

Let $\Omega$ be a finite world set, $A$ a finite action set with payoff vectors $u_a\in\mathbb R^\Omega$, and $\Delta^\circ$ the interior of the belief simplex. Write $C_a=\{\mu\in\Delta:\langle u_a,\mu\rangle\ge\langle u_b,\mu\rangle\ \forall b\in A\}$.

**Theorem 1 (chamber decomposition).** Each $C_a$ is a polyhedron, the collection $\{C_a\}$ covers $\Delta$, and on the relative interior of $C_a$ action $a$ is optimal and strictly beats every action $b$ whose payoff vector differs from $u_a$ on $\operatorname{aff}C_a$.

*Proof.* $C_a$ is the intersection of $\Delta$ with the finitely many half-spaces $\{\langle u_a-u_b,\mu\rangle\ge0\}$, hence a polyhedron. The cover is the identity $\max_a\langle u_a,\mu\rangle=\langle u_a,\mu\rangle$ for the maximising $a$. Strictness fails on $\mathrm{ri}\,C_a$ exactly for actions $b$ with $\langle u_a-u_b,\cdot\rangle\equiv0$ on $\operatorname{aff}C_a$, which are the actions sharing $a$'s payoff vector there. $\square$

**Proposition 2 (chambers are cells of the arrangement, not its region count).** Let $\mathcal H=\{H_{ab}=\{\langle u_a-u_b,\cdot\rangle=0\}:a<b\}$ and let $\mathcal R$ be the set of connected components of $\Delta\setminus\bigcup\mathcal H$ (the *regions* of the arrangement). Then

1. every region $R\in\mathcal R$ satisfies $R\subseteq C_a$ for exactly one action $a$, because on $R$ every sign $\operatorname{sign}\langle u_a-u_b,\cdot\rangle$ is constant;
2. consequently $C_a$ is a union of regions together with its boundary faces, and $C_a$ has nonempty interior in $\Delta$ iff it contains a region;
3. the number of distinct optimal actions is the number of $a$ with $C_a$ of full dimension, which is at most $\lvert\mathcal R\rvert$ and typically strictly less: an action that is a coordinatewise convex combination of others is never uniquely optimal ([PolyhedralStrategy](PolyhedralStrategy.md) Theorem 4), yet the arrangement $\mathcal H$ still counts the regions its hyperplanes cut.

*Proof.* (1) is the constancy of sign on a connected set avoiding all hyperplanes. (2) $C_a$ is closed and convex, so it is the closure of its relative interior, and the relative interior avoids $\bigcup\mathcal H$ unless it is empty. (3) Theorem 4 of [PolyhedralStrategy](PolyhedralStrategy.md) gives the dominated case. $\square$

The count is therefore *not* "one chamber per region of the arrangement" and *not* $\lvert A\rvert$: it is the number of regions that survive the dominance test. The bound $\lvert\mathcal R\rvert\le\sum_{k=0}^{N-1}\binom{M}{k}$ for $M=\binom{\lvert A\rvert}{2}$ hyperplanes in dimension $N-1$ is the standard arrangement bound, and it is attained only in general position.

*Figgie instance.* With valuation vector $v$, the actions "buy at $p$", "sell at $p$", "hold" have payoff differences linear in the posterior; the chambers are the regions where a quote is profitable, and the [opening geometry](../positions/OpeningGeometry.md) computations are chamber computations.

## 2. Geodesics of the Hilbert metric

**Theorem 3 (chords are geodesics, with a non-affine parametrisation).** Let $a=\min_\omega\mu_\omega/\nu_\omega$, $b=\max_\omega\mu_\omega/\nu_\omega$, and $\mu_t=(1-t)\mu+t\nu$. Then for $0\le s\le t\le1$,
$$
d_H(\mu_s,\mu_t)=\varphi(t)-\varphi(s),\qquad \varphi(t)=\log\frac{1-t+tb}{1-t+ta},
$$
so $\varphi(0)=0$, $\varphi(1)=d_H(\mu,\nu)=\log(b/a)$, and the Euclidean segment is a $d_H$-geodesic. The parametrisation is not affine: $d_H(\mu_0,\mu_t)=\varphi(t)\ne t\,\varphi(1)$ in general.

*Proof.* $\mu_{t,\omega}=\nu_\omega(1-t+tr_\omega)$ with $r_\omega=\mu_\omega/\nu_\omega$, so $\mu_{t,\omega}/\mu_{s,\omega}=g_{r_\omega}(t)/g_{r_\omega}(s)$ with $g_r(t)=1-t+tr$. For fixed $0\le s<t\le1$ the map $r\mapsto g_r(t)/g_r(s)$ is Möbius with derivative $\frac{t-s}{(g_r(s))^2}>0$, hence strictly increasing, so it carries $\max_\omega r_\omega=b$ to the maximum of the ratio and $\min_\omega r_\omega=a$ to the minimum. Therefore
$$
d_H(\mu_s,\mu_t)=\log\frac{g_b(t)/g_b(s)}{g_a(t)/g_a(s)}=\varphi(t)-\varphi(s).\ \square
$$

**Theorem 4 (geodesics are not unique, and chords are not all of them).** The straight chord is not the only geodesic. On $\Delta_3$,
$$
\mu=\bigl(\tfrac13,\tfrac13,\tfrac13\bigr),\qquad
\sigma\propto\bigl(e^{1/3},e^{1/3},e^{-2/3}\bigr),\qquad
\nu\propto\bigl(e,1,e^{-1}\bigr),
$$
satisfy $d_H(\mu,\sigma)=d_H(\sigma,\nu)=1$ and $d_H(\mu,\nu)=2$, so the two chord segments concatenate into a geodesic of length $2$; but $\sigma$ is not on the chord $\mu\nu$ — the chord at $\sigma$'s first coordinate equals $(0.4223,0.3096,0.2681)$ while $\sigma=(0.4223,0.4223,0.1554)$.

*Proof.* In the $\operatorname{clr}$ coordinates of [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 3 the metric is $\lVert\cdot\rVert_{\mathrm{var}}$ and the three points become $0$, $(\tfrac13,\tfrac13,-\tfrac23)$ and $(1,0,-1)$; the norms are $1,1,2$ and the middle point is not on the segment. $\square$

The reason is structural: by Theorem 3 the metric is a norm metric, and the variation-norm unit ball is a polytope, so the geodesic equation has a polytope of solutions. A straight chord is always *a* geodesic (Theorem 3); when the domain is a simplex that is not a point, the geodesic is typically not unique.

**Theorem 5 (when the triangle inequality is tight along a path).** For a finite path $\mu_0,\dots,\mu_n$ in $\Delta^\circ$ with increments $\delta_k=\operatorname{clr}\mu_k-\operatorname{clr}\mu_{k-1}$,
$$
\sum_{k=1}^n d_H(\mu_{k-1},\mu_k)\ \ge\ d_H(\mu_0,\mu_n),
$$
with equality **iff** there are coordinates $i,j\in\Omega$ with
$$
\delta_k(i)=\max_\omega\delta_k(\omega),\qquad \delta_k(j)=\min_\omega\delta_k(\omega)
\qquad\text{for every }k .
$$
In particular equality does not require the points to be collinear: it requires a coordinate that is extremal at *every* step, which is what "travelling along a face of the variation-norm ball" means in the original coordinates.

*Proof.* $\lVert\delta\rVert_{\mathrm{var}}=\max_\omega\delta_\omega-\min_\omega\delta_\omega$, so $\sum_k\lVert\delta_k\rVert\ge\max_i\sum_k\delta_k(i)-\min_j\sum_k\delta_k(j)=\lVert\sum_k\delta_k\rVert$; equality of the two sides is equality in $\sum_k\max_\omega\delta_k(\omega)=\max_i\sum_k\delta_k(i)$ and in the corresponding minimum, which holds exactly when a common maximiser and a common minimiser exist. $\square$

**Corollary 6 (chamber convexity, and the limit of the geodesic statement).** If $\mu,\nu\in C_a$ then the chord lies in $C_a$, so $d_H(\mu,\nu)$ is realised by a path inside the chamber. The stronger statement "every $d_H$-geodesic between two points of $C_a$ stays in $C_a$" is false: the geodesic of Theorem 4 through $\sigma$ leaves the chamber when the chamber is cut by a hyperplane that separates $\sigma$ from the chord.

*Proof.* Each constraint $\langle u_a-u_b,\cdot\rangle\ge0$ is linear, hence holds on the chord. For the failure, take a chamber containing $\mu$ and $\nu$ but not $\sigma$ — possible whenever the hyperplane $\langle u_a-u_b,\cdot\rangle=0$ separates $\sigma$ from the chord — and use the geodesic of Theorem 4. $\square$

Chamber convexity is what makes the distance from a belief to a boundary meaningful: the shortest path to an exit leaves through a single facet, and the exit point is where a tie occurs, so both adjacent actions are optimal there — the [subgradient](../foundations/Equilibria.md) of the value function. What Corollary 6 forbids is the inference from "chambers are convex" to "the geodesic metric is convex on chambers", which is a statement about all geodesics, not about the chord.

## 3. Fisher–Rao geodesics are not these geodesics

**Theorem 7 (Fisher–Rao distance on the simplex).** With $ds^2=\sum_\omega dp_\omega^2/p_\omega$,
$$
d_{FR}(p,q)=2\arccos\sum_\omega\sqrt{p_\omega q_\omega},
$$
and the geodesic through $p,q$ at arc parameter $t$ is
$$
p_t=\frac{\bigl(\sin((1-t)\theta)\sqrt p+\sin(t\theta)\sqrt q\bigr)^2}{\sin^2\theta},\qquad \theta=\arccos\sum_\omega\sqrt{p_\omega q_\omega},
$$
which is affine in $\sqrt p$, not in $p$.

*Proof.* The substitution $y_\omega=2\sqrt{p_\omega}$ gives $dy_\omega=dp_\omega/\sqrt{p_\omega}$ and hence $ds^2=\sum_\omega dy_\omega^2$, so it maps $(\Delta^\circ,ds^2)$ isometrically onto the intersection of the sphere of radius $2$ in the positive orthant with $\{y_\omega>0\}$: $\sum_\omega y_\omega^2=4\sum_\omega p_\omega=4$. Great-circle distance is $2\arccos\frac{\langle y,y'\rangle}{4}=2\arccos\sum_\omega\sqrt{p_\omega q_\omega}$, and great circles map to the curves displayed. $\square$

Note the normalisation: with $y=2\sqrt p$ the metric is $\sum dy_\omega^2$ on the sphere of radius $2$; with $y=\sqrt p$ it is $4\sum dy_\omega^2$ on the unit sphere. Writing "$y=2\sqrt p$ and $ds^2=4\sum dy^2$" — as the previous version did — is off by a factor of four and gives the wrong radius. The distance formula itself is invariant, because it is the one that matches $ds^2=\sum dp^2/p$.

| $p,q$ | Hilbert chord midpoint | Fisher–Rao midpoint | $d_H$ | $d_{FR}$ |
|---|---|---|---|---|
| $(0.98,0.02)$, $(0.20,0.80)$ | $(0.590,0.410)$ | $(0.658,0.342)$ | $5.278$ | $1.931$ |

So the two geometries disagree on both the path and the number. Two precise statements replace the previous claim that they agree "only when the support has size two":

1. on $\Delta_1$ every path has the same image (the whole segment), but the Fisher–Rao *parametrisation* is still not affine: for $p=(0.8,0.2)$, $q=(0.3,0.7)$ the Fisher–Rao midpoint is $(0.5579,0.4421)$, the linear midpoint $(0.55,0.45)$;
2. for $N\ge3$ the image itself differs from the chord, and the Fisher–Rao geodesic is affine in $\sqrt p$ alone.

**Theorem 7 is a statement about the Levi-Civita connection only.** The simplex carries a family of affine connections $\nabla^{(\alpha)}$, $\alpha\in\mathbb R$, of which the *exponential* connection $\alpha=1$ has geodesics linear in $\log p$ and the *mixture* connection $\alpha=-1$ has geodesics linear in $p$; the Fisher–Rao (Levi-Civita) geodesics of Theorem 7 coincide with neither. This matters twice in this monograph: a Bayesian update moves the belief along an **exponential-connection geodesic** — the tilt family $p\propto\mu e^{\theta\cdot}$ is linear in $\log p$ — so [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 7 is a statement about $\nabla^{(1)}$-geodesics, not about $d_{FR}$-geodesics; and the [FisherRao](FisherRao.md) chapter's second-order expansions are expansions of the metric, which is connection-independent, while its exponential-tilt results are statements about $\nabla^{(1)}$.

Neither metric is "the" belief distance: $d_H$ is the metric under which Bayesian updating is an isometry (Theorem 7 of [ProjectiveGeometry](ProjectiveGeometry.md)), $d_{FR}$ is the metric of statistical estimation and of the Cramér–Rao bound ([Fisher–Rao](FisherRao.md)), and the Euclidean metric on $\Delta$ is the metric in which a sampling error is measured.

## 4. Evidence paths

An *evidence path* is a finite sequence $\mu_0\to\mu_1\to\cdots\to\mu_n$ in which each step is a Bayesian update, hence a translation in the $\operatorname{clr}$ coordinates ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 7 and Corollary 4). By Theorem 5, its length is at least the straight distance, with equality exactly when a coordinate is extremal at every step. In the generic case the inequality is strict: a sequence of likelihoods rescales coordinates by different factors, so the path in $\operatorname{clr}$ space is a broken line with no common extremal coordinate. The economic reading is unchanged — a belief reached by a long, indirect evidentiary route is at least as far from the prior as the chord, and the chord is traversable only by a *single* update whose likelihood ratio is proportional to $\mu/\nu$ coordinatewise, which need not be an available signal.

## 5. How far to a boundary

**Theorem 8 (binary boundary distance, exact).** On $\Delta_1$ with a break-even posterior $p^\ast\in(0,1)$,
$$
d_H\bigl(p,\{p^\ast\}\bigr)=\bigl\lvert\operatorname{logit}p-\operatorname{logit}p^\ast\bigr\rvert .
$$

*Proof.* [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 6. $\square$

**Theorem 9 (which ball contains which).** For all $\mu,\nu\in\Delta^\circ$,
$$
\operatorname{TV}(\mu,\nu)\le\tfrac12\bigl(e^{d_H(\mu,\nu)}-1\bigr),
$$
so the $d_H$-ball of radius $r$ is contained in the TV ball of radius $\tfrac12(e^r-1)$ around the same centre. The converse containment fails outright: for every $\delta>0$ and every $R>0$ there are $\mu,\nu$ with $\operatorname{TV}(\mu,\nu)\le\delta$ and $d_H(\mu,\nu)\ge R$, so no radius function $\rho$ satisfies $\operatorname{TV}\le\delta\Rightarrow d_H\le\rho(\delta)$.

*Proof.* The display is [ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5. For the failure take $\Omega=\{1,2\}$, $\mu=(1-\epsilon,\epsilon)$, $\nu=(1-\eta,\eta)$: then $\operatorname{TV}=\lvert\epsilon-\eta\rvert$ while $d_H=\lvert\operatorname{logit}(1-\epsilon)-\operatorname{logit}(1-\eta)\rvert\to\infty$ as $\eta\to0$ at fixed $\epsilon$. $\square$

**Corollary 10 (decision stability radius).** Let $\mu\in C_a$ with $\delta:=\inf_{\nu\notin C_a}d_H(\mu,\nu)>0$, and $W(\mu)=\max_a\langle u_a,\mu\rangle$. Then for every $\mu'$ with $d_H(\mu,\mu')\le r<\delta$ the action $a$ remains optimal at $\mu'$, and
$$
\lvert W(\mu')-W(\mu)\rvert\le\Bigl(\max_a\lVert u_a\rVert_\infty\Bigr)\bigl(e^{r}-1\bigr).
$$

*Proof.* The first claim is the definition of $\delta$. The second is [ProjectiveGeometry](ProjectiveGeometry.md) Corollary 15, which needs no contraction — only the metric comparison. $\square$

Corollary 10 is the honest form of "the strategy is robust to belief error": the robustness is a *radius*, it is measured in the metric under which updating is an isometry, and it converts to payoff error only exponentially. A statement of the form "a small belief error changes the value by a small amount" is true in the Euclidean metric on $\Delta$, where the value is $1$-Lipschitz in the belief for each payoff vector and no exponential appears — the price of using the invariant metric is that the conversion is exponential and that the radius can be infinite. The exact value of $\delta$ is computed in [DecisionRobustness](DecisionRobustness.md).

## 6. What this does and does not settle

Chambers are convex, and the chord between two of their points is a geodesic inside them; the Hilbert geodesics are more numerous than the chords; the Fisher–Rao geodesics are different curves again, and they belong to the Levi-Civita connection while Bayesian updating follows the exponential connection. None of this is equilibrium analysis: the payoff vectors $u_a$ are fixed, the opponents' strategies are held fixed, and a chamber boundary is a tie in *one* player's decision problem. When opponents respond, the correct object is the policy correspondence of [PolicySensitivity](PolicySensitivity.md), and the stability question becomes a fixed-point question rather than a metric one.

[Lemmens and Nussbaum, Nonlinear Perron–Frobenius Theory](https://doi.org/10.1017/CBO9781139026079) · [Amari, Information Geometry and Its Applications](https://doi.org/10.1007/978-4-431-55978-8).
