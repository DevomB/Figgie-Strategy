# Sensitivity and stability: a general perturbation theory

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Every chapter of this monograph contains a comparative-statics or robustness statement, and each was proved with its own device: a Lipschitz constant, a contraction coefficient, a discretisation error, a dual multiplier. This chapter collects the devices into one framework, states the quantitative stability theorem behind each, and records the exact constant where one exists. The organising question is always the same: *if an input moves by $\varepsilon$, by how much can an output move, and at what rate?*

## 1. The three perturbation channels

| channel | perturbed object | output of interest |
|---|---|---|
| probability | $\mu\mapsto\mu_\varepsilon$, signal law $\Pi\mapsto\Pi_\varepsilon$ | value $W$, optimal action, posterior |
| valuation | $u_a\mapsto u_a+\varepsilon\xi_a$, $V\mapsto V+\varepsilon\eta$ | $W$, chamber boundary, surplus split |
| information and control | refinement $\Pi_1\subseteq\Pi_2$, planning horizon $n$ | value of information, Bellman error |

**Theorem 1 (value is $1$-Lipschitz in the payoffs, exactly).** For $W(\mu;u)=\max_a\langle u_a,\mu\rangle$ and $\lVert\xi\rVert_\infty:=\max_a\lVert\xi_a\rVert_\infty$,
$$
\bigl\lvert W(\mu;u+\xi)-W(\mu;u)\bigr\rvert\le\lVert\xi\rVert_\infty,
$$
and the constant cannot be improved.

*Proof.* $\lvert\max_a(x_a+y_a)-\max_ax_a\rvert\le\max_a\lvert y_a\rvert$ with $y_a=\langle\xi_a,\mu\rangle\le\lVert\xi_a\rVert_\infty$; sharpness: one action and constant $\xi$. $\square$

**Theorem 2 (value is Lipschitz in the belief, with the exact constant).** $\lvert W(\mu)-W(\nu)\rvert\le\max_a\lVert u_a\rVert_\infty\lVert\mu-\nu\rVert_1$, and for two actions with $\Delta u=u_b-u_a$, $\lvert W(\mu)-W(\nu)\rvert\le\lVert\Delta u\rVert_\infty\lVert\mu-\nu\rVert_1$ on the region where only $a,b$ can be optimal. The constant $\max_a\lVert u_a\rVert_\infty$ is attained.

*Proof.* Hölder for each $a$, then take the maximum. Attainment: $\mu,\nu$ differing on the coordinate of a maximal entry of $u_a$, for a single-action menu. $\square$

**Theorem 3 (belief error needed to flip a decision, sharp).** Let $\Delta u=u_b-u_a$, $m=\langle\Delta u,\mu\rangle>0$, so $a$ is strictly better than $b$ at $\mu$. Then every $\nu$ with $\langle\Delta u,\nu\rangle\le0$ satisfies
$$
\lVert\mu-\nu\rVert_1\ \ge\ \frac{m}{\lVert\Delta u\rVert_\infty},\qquad\text{hence}\qquad
d_H(\mu,\nu)\ \ge\ \log\Bigl(1+\frac{2m}{\lVert\Delta u\rVert_\infty}\Bigr),
$$
the second bound being the first converted through $\operatorname{TV}\le\tfrac12(e^{d_H}-1)$ ([ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5). The $\ell_1$ bound is attained exactly when mass can be shifted between a coordinate where $\Delta u$ is maximal and one where it is minimal, the two differing in sign.

*Proof.* $m=\langle\Delta u,\mu-\nu\rangle+\langle\Delta u,\nu\rangle\le\langle\Delta u,\mu-\nu\rangle\le\lVert\Delta u\rVert_\infty\lVert\mu-\nu\rVert_1$. For attainment take $\Delta u=(c,-c,0,\dots)$ and move $\delta=m/(2c)$ of mass from the first coordinate to the second, so $\lVert\mu-\nu\rVert_1=2\delta=m/c$. The exact simplex-constrained value of the same problem is $\langle\Delta u,\mu\rangle_+/\operatorname{osc}(\Delta u)$ ([DecisionRobustness](DecisionRobustness.md) Proposition 11), which is twice the ambient bound when $\Delta u$ has symmetric extrema — the discrepancy is the simplex constraint, not a defect of either formula. $\square$

Theorem 3 is the exact statement that [PolyhedralStrategy](PolyhedralStrategy.md) needed for its boundary statements: a *margin* $m$ is not a distance, and the conversion factor is $\lVert\Delta u\rVert_\infty$, with no dependence on the dimension of the simplex. It is a statement about the *contrast* between two actions, hence about the sensitivity of the *decision*; the sensitivity of the optimised *value* is Theorem 2, and the two constants differ.

## 2. Polyhedral constraint systems: Hoffman's bound

**Theorem 4 (Hoffman, cited).** If $\{x:Hx\le b\}\neq\varnothing$, there is $\kappa=\kappa(H)>0$, independent of $b$ and of $x$, such that
$$
\operatorname{dist}_2\bigl(x,\{H\cdot\le b\}\bigr)\ \le\ \kappa\,\bigl\lVert(Hx-b)_+\bigr\rVert_2\qquad\text{for all }x .
$$

Applied to the chamber $C_a=\{\mu\in\Delta:\langle u_a-u_b,\mu\rangle\ge0\ \forall b\}$, the system must include *all* the constraints defining the chamber, not only the payoff contrasts: the rows are $-(u_a-u_b)$ for each rival plus $-\mathbf e_\omega$ for each $\omega$ (the nonnegativity of the belief) plus $(\mathbf 1,-\mathbf 1)$ for the normalisation. With the full system, Hoffman's theorem bounds the Euclidean distance from any belief to the chamber by the size of its violated margins, uniformly over beliefs. Omitting the simplex rows gives a bound on the distance to the *ambient* polyhedron $\{\langle u_a-u_b,x\rangle\ge0\}$, which is a lower bound on the distance to the constrained chamber and can be strictly smaller — by exactly the mechanism of [DecisionRobustness](DecisionRobustness.md) Proposition 11(2), where the affine-hull projection leaves the simplex.

For a single constraint the ambient distance is exact: $\operatorname{dist}_2\bigl(\mu,\{\langle\Delta,\mu\rangle\le0\}\bigr)=\langle\Delta,\mu\rangle_+/\lVert\Delta\rVert_2$ over $\mathbb R^\Omega$; on the simplex it equals that number only when the projector stays nonnegative.

$H$ is fixed by the payoff array, so $\kappa(H)$ does not change as the belief moves: the *shape* of the chamber is rigid, the *position* of the belief is not. That is why a stability radius can be computed once per payoff array rather than once per belief.

## 3. Filter stability: prediction contracts, the update can expand

Two different devices, two different metrics.

**Theorem 5 (Dobrushin contraction in total variation).** For a Markov kernel $P$ on a finite set let
$$
\delta(P)=\tfrac12\max_{\omega,\omega'}\bigl\lVert P(\omega,\cdot)-P(\omega',\cdot)\bigr\rVert_1 .
$$
Then for all probability vectors $\mu,\nu$,
$$
\lVert\mu P-\nu P\rVert_1\le\delta(P)\lVert\mu-\nu\rVert_1,
$$
and $\delta(P)<1$ iff no two rows of $P$ are orthogonal, equivalently $P$ is scrambling: some column has positive mass in every pair of rows.

*Proof.* Standard coupling argument: $\mu P-\nu P=\sum_\omega(\mu_\omega-\nu_\omega)P(\omega,\cdot)$ written as a signed measure and paired with its positive part, whose mass is $\operatorname{TV}(\mu,\nu)$; the diameter of the rows in TV is $2\delta(P)$. $\square$

**Theorem 6 (the Bayes update is *not* nonexpansive in total variation).** Let $L>0$ be a likelihood and $T_L(\mu)_\omega=L_\omega\mu_\omega/\langle L,\mu\rangle$. Then

1. *(binary, exact)* for $\Omega=\{L,H\}$ with likelihood ratio $\ell=L_H/L_L$ and $p$ the prior probability of $H$,
$$
T_\ell(p)=\frac{\ell p}{1-p+\ell p},\qquad
T_\ell'(p)=\frac{\ell}{\bigl[1+(\ell-1)p\bigr]^2},\qquad
\operatorname{Lip}_{[0,1]}(T_\ell)=\max\{\ell,\ell^{-1}\};
$$
2. *(general finite $\Omega$)* with $m_L=\min_\omega L_\omega$ and $M_L=\max_\omega L_\omega$,
$$
\lVert T_L(\mu)-T_L(\mu')\rVert_1\le\frac{M_L}{m_L}\lVert\mu-\mu'\rVert_1 ,
$$
and $M_L/m_L=1$ iff $L$ is constant, in which case $T_L$ is the identity;
3. consequently the update step is *expansive* by at most $M_L/m_L$ and is an isometry only for an uninformative likelihood.

*Proof.* (1) Direct differentiation; the derivative is decreasing in $p$ for $\ell>1$ with supremum $\ell$ at $p=0$ and infimum $1/\ell$ at $p=1$, so the two-sided Lipschitz constant on $[0,1]$ is $\max\{\ell,1/\ell\}$, attained only at the endpoints; on $[\varepsilon,1-\varepsilon]$ it is $\max\{\ell/(1+(\ell-1)\varepsilon)^2,\ (1/\ell)/(1-(1-1/\ell)\varepsilon)^2\}$, strictly smaller.

(2) Let $a=\langle L,\mu\rangle$, $a'=\langle L,\mu'\rangle$, $\delta=\mu-\mu'$, $c=\langle L,\delta\rangle$. Then
$$
T_L(\mu)_\omega-T_L(\mu')_\omega=\frac{L_\omega\bigl(a\delta_\omega-\mu_\omega c\bigr)}{aa'} .
$$
Let $B$ be the Jacobian of $T_L$ at $\mu$, $B_{\omega\omega'}=\bigl(\delta_{\omega\omega'}L_\omega a-L_\omega\mu_\omega L_{\omega'}\bigr)/a^2$. For a fixed column $\omega'$ the entries are $\bigl(L_{\omega'}(a-\mu_{\omega'}L_{\omega'})\bigr)/a^2$ on the diagonal and $-L_\omega\mu_\omega L_{\omega'}/a^2$ off it, so — since $a-\mu_{\omega'}L_{\omega'}=\sum_{\omega\ne\omega'}\mu_\omega L_\omega\ge0$ — the column sum of absolute values is $2L_{\omega'}(a-\mu_{\omega'}L_{\omega'})/a^2$, and the $\ell_1\to\ell_1$ operator norm is
$$
\lVert B\rVert_{1\to1}=\max_{\omega'}\frac{2L_{\omega'}(a-\mu_{\omega'}L_{\omega'})}{a^2}\le\frac{2M_L}{a}\le\frac{2M_L}{m_L}.
$$
Because $\operatorname{TV}=\tfrac12\lVert\cdot\rVert_1$, the total-variation Lipschitz constant of $T_L$ at $\mu$ is at most $M_L/a\le M_L/m_L$; integrating along the segment $t\mapsto(1-t)\mu+t\mu'$ and using $a(\mu_t)\ge m_L$ throughout gives (2). Equality of the constant with $1$ forces $M_L=m_L$, in which case $L$ is constant and $T_L$ is the identity. $\square$

Statement (1) is the exact constant, and statement (2) shows that it is the two-point instance of a general bound that degrades only through the likelihood's dynamic range.

**Corollary 7 (composite filter stability).** Consider the filter $\mu_{t+1}=T_{L_{t+1}}(\mu_tP)$ with prediction kernel $P$ and observation likelihoods $L_t$ satisfying $m_L\le L_t\le M_L$ uniformly. Then
$$
\lVert\mu_t-\mu'_t\rVert_1\le\Bigl(\frac{M_L}{m_L}\,\delta(P)\Bigr)^{t}\lVert\mu_0-\mu'_0\rVert_1 .
$$
Hence the filter is uniformly stable iff $\delta(P)<m_L/M_L$; when $\delta(P)\in[m_L/M_L,1)$ the product can exceed one and the error bound grows, which is a genuine possibility and not a defect of the estimate: a very informative observation applied to a barely mixing prediction amplifies an initial belief error.

*Proof.* Apply Theorem 6(2) to the update and Theorem 5 to the prediction, and iterate. $\square$

Corollary 7 replaces the false claim — present in an earlier version of this chapter and in an earlier version of [BeliefDynamics](BeliefDynamics.md) — that Bayesian updating is globally nonexpansive in total variation, so that "a filter's total-variation error is contracted by the prediction step and never increased by the update step". The correct statement is that the prediction contracts by $\delta(P)$, the update expands by at most $M_L/m_L$, and the composite contracts only when the product is below one. In the Hilbert metric the update *is* an isometry ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 7), so the same filter contracts there by $\kappa(P)^t$ with $\kappa$ the Birkhoff coefficient and no update factor at all — which is why the projective metric, not total variation, is the right metric for filter stability.

## 4. Information acquisition

**Theorem 8 (refinement is monotone, and quantitatively stable).** Let $\Pi_1$ be a partition of $\Omega$ and $\Pi_2$ a refinement. Then for any payoff array,
$$
\mathbb E\Bigl[\max_a\mathbb E[u_a\mid\Pi_1]\Bigr]\ \le\ \mathbb E\Bigl[\max_a\mathbb E[u_a\mid\Pi_2]\Bigr].
$$
If instead two partitions have the same number of cells and their posterior-value vectors differ by at most $\varepsilon$ in sup norm on every cell, the two values differ by at most $\varepsilon$.

*Proof.* Conditional Jensen for the convex function $\max_a$ ([ConvexOrder](ConvexOrder.md) Theorem 5, in value form). The second claim is Theorem 1 applied cellwise. $\square$

The monotonicity is in the *refinement order*, not in any scalar measure of informativeness; there is no "amount of information" whose increase implies a value increase, which is why [DependentSignals](DependentSignals.md) had to compute the sign of interaction rather than assume it. Refinement order is exactly the Blackwell order for the *single* decision problem with payoff array $u$; it is not the Blackwell order for all decision problems, a distinction made in [ConvexOrder](ConvexOrder.md).

## 5. Control: Bellman stability

**Theorem 9 (sup-norm contraction, and its failure without discounting).** Let $T$ be the Bellman operator of a discounted problem with factor $\beta\in[0,1)$ and bounded rewards. Then $\lVert TV_1-TV_2\rVert_\infty\le\beta\lVert V_1-V_2\rVert_\infty$, so value iteration converges geometrically and the optimal stationary policy is unchanged by reward perturbations smaller than half the minimal action gap. For an undiscounted finite-horizon problem with $n$ stages and $L$-Lipschitz stage rewards, the value error is at most $nL\varepsilon$ — linear in the horizon, not geometric.

*Proof.* The contraction is the standard $\lvert\max_a(r_a+\beta V_1)-\max_a(r_a+\beta V_2)\rvert\le\beta\lVert V_1-V_2\rVert_\infty$; a policy changes only if the perturbation exceeds a gap, by Theorem 1; the horizon bound is the perturbation accumulating once per stage. $\square$

A Figgie hand is a finite-horizon problem with no discounting; the correct rate is therefore the linear one, and any claim that "the value converges to the infinite-horizon value at a geometric rate" needs a discount factor or a mixing argument that the game does not supply.

## 6. Equilibrium correspondence

**Theorem 10 (upper hemicontinuity; no Lipschitz claim in general).** Let payoffs $u_i(a;\theta)$ be continuous in $\theta$ and action sets compact. Then each best-response correspondence is upper hemicontinuous with compact values (Berge), the equilibrium correspondence $\theta\mapsto\mathrm{Eq}(\theta)$ is upper hemicontinuous with compact values, and it is nonempty whenever Kakutani's conditions hold.

*Proof.* Berge's maximum theorem for the best responses; the fixed-point set of an upper hemicontinuous correspondence with closed convex values in a compact convex set depends upper hemicontinuously on the parameter, by the closed-graph characterisation of upper hemicontinuity applied to the graph of the equilibrium correspondence. $\square$

Upper hemicontinuity is *not* Lipschitz continuity and does not give a rate: the equilibrium set can jump at a degenerate parameter, exactly as a chamber boundary can, but there is no analogue of Theorem 3 in general because the opponents' responses enter the payoff array. A quantitative Hausdorff bound requires either a contraction condition on the best-response correspondence (then the bound is $\varepsilon/(1-L)$ with $L$ the contraction factor, by the argument behind Corollary 7) or a generic-position assumption. Claims of the form "a small change in the rules moves the equilibrium slightly" are therefore statements about a specific structure, not consequences of continuity alone.

## 7. The table

| chapter | perturbation | tool | rate |
|---|---|---|---|
| [BeliefDynamics](BeliefDynamics.md) | observation law | exact binary Lipschitz constant $\max\{\ell,\ell^{-1}\}$; general bound $M_L/m_L$ | exact |
| [ProjectiveGeometry](ProjectiveGeometry.md) | transition kernel | Birkhoff $\kappa=\tanh(\Delta/4)$, Dobrushin $\delta(P)$ | geometric |
| [FisherRao](FisherRao.md) | parameter shift $\delta$ | Fisher quadratic form $\tfrac12\delta^2I$ | quadratic |
| [DependentSignals](DependentSignals.md) | signal-law perturbation | Cauchy–Schwarz with the correct factor | linear |
| [AsymmetricBargaining](AsymmetricBargaining.md) | seller threshold | implicit function theorem, envelope | local, $C^1$ |
| [TransferNetworks](TransferNetworks.md) | capacity | parametric cut, max-flow min-cut | piecewise linear |
| [PolyhedralStrategy](PolyhedralStrategy.md) | belief | Hoffman bound, margins | piecewise linear |
| [HilbertSpaces](HilbertSpaces.md) | price grid $\delta$ | trapezoid error | $\le\delta^2/8$ |
| [RobustDuality](RobustDuality.md) | radius $\rho$ | dual multiplier $\lambda^\ast(\rho)$ | $\lambda^\ast\to\infty$ at saturation |
| [EntropicRobustness](EntropicRobustness.md) | prior perturbation | I-projection continuity | $\chi^2$-Lipschitz locally |
| [ConvexOrder](ConvexOrder.md) | forecast law | weak convergence plus uniform integrability | no rate without tightness |
| [MobiusInformation](MobiusInformation.md) | information set | Shapley continuity, $\lvert\phi_i(v)-\phi_i(v')\rvert\le\lVert v-v'\rVert_\infty$ | linear |
| [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) | belief | geodesic distance, TV conversion | exponential in $d_H$ |
| [DecisionRobustness](DecisionRobustness.md) | posterior | projective radius $\log(A/B)$ | exact |
| [PolicySensitivity](PolicySensitivity.md) | payoff array | Danskin subdifferential | exact one-sided |
| this chapter | any | Theorems 1–10 | as tabulated |

Two caveats close the theory. First, every "exact" rate above is exact for the object named and for the metric named; none transfers to another metric without the conversion constants of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 9 and [ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5. Second, piecewise-linear behaviour (chambers, cuts, thresholds) has one-sided derivatives only: the derivative jumps at a tie, and a statement that differentiates *through* a tie is a statement about a tie-breaking rule, not about the model ([PolicySensitivity](PolicySensitivity.md) Corollary 6 and Counterexample 7).

[Hoffman, On approximate solutions of systems of linear inequalities](https://doi.org/10.6028/jres.049.044) · [Dobrushin, Central limit theorem for nonstationary Markov chains](https://doi.org/10.1137/1101001) · [Milgrom and Segal, Envelope theorems for arbitrary choice sets](https://doi.org/10.1111/1468-0262.00300) · [Rockafellar and Wets, Variational Analysis](https://doi.org/10.1007/978-3-030-02065-1) · [Bertsekas and Shreve, Stochastic Optimal Control](https://doi.org/10.1016/C2013-0-10747-9).
