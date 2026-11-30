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

*Proof.* $\lvert\max_a(x_a+y_a)-\max_ax_a\rvert\le\max_a\lvert y_a\rvert$ where $y_a=\langle\xi_a,\mu\rangle\le\lVert\xi_a\rVert_\infty$; sharpness: a single action, $\xi$ constant. $\square$

**Theorem 2 (value is Lipschitz in the belief, with the exact constant).** $\lvert W(\mu)-W(\nu)\rvert\le\max_a\lVert u_a\rVert_\infty\lVert\mu-\nu\rVert_1$, and for two actions with $\Delta u=u_b-u_a$, $\lvert W(\mu)-W(\nu)\rvert\le\lVert\Delta u\rVert_\infty\lVert\mu-\nu\rVert_1$ on the region where only $a,b$ can be optimal. The constant $\max_a\lVert u_a\rVert_\infty$ is attained.

*Proof.* Hölder for each $a$, then take the maximum. Attainment: $\mu,\nu$ differing on the coordinate of a maximal entry of $u_a$. $\square$

**Theorem 3 (belief error needed to flip a decision, sharp).** Let $\Delta u=u_b-u_a$, $m=\langle\Delta u,\mu\rangle>0$, so $a$ is strictly better than $b$ at $\mu$. Then every $\nu$ with $\langle\Delta u,\nu\rangle\le0$ satisfies
$$
\lVert\mu-\nu\rVert_1\ \ge\ \frac{m}{\lVert\Delta u\rVert_\infty},
$$
and consequently $d_H(\mu,\nu)\ge\log\bigl(1+2m/\lVert\Delta u\rVert_\infty\bigr)$. The $\ell_1$ bound is attained whenever mass can be shifted between two coordinates on which $\lvert\Delta u\rvert$ is maximal.

*Proof.* $m=\langle\Delta u,\mu-\nu\rangle+\langle\Delta u,\nu\rangle\le\langle\Delta u,\mu-\nu\rangle\le\lVert\Delta u\rVert_\infty\lVert\mu-\nu\rVert_1$. The $d_H$ bound is [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 7. For attainment take $\Delta u=(c,-c,0,\dots)$ and move $\delta=m/(2c)$ of mass from the first to the second coordinate, so $\lVert\mu-\nu\rVert_1=m/c$. $\square$

Theorem 3 is the exact statement that [PolyhedralStrategy](PolyhedralStrategy.md) needed for its boundary statements: a *margin* $m$ is not a distance, and the conversion factor is $\lVert\Delta u\rVert_\infty$, with no dependence on the dimension of the simplex.

## 2. Polyhedral constraint systems: Hoffman's bound

**Theorem 4 (Hoffman, cited).** If $\{x:Hx\le b\}\neq\varnothing$, there is $\kappa=\kappa(H)>0$, independent of $b$ and $x$, such that
$$
\operatorname{dist}_2\bigl(x,\{H\cdot\le b\}\bigr)\ \le\ \kappa\,\bigl\lVert(Hx-b)_+\bigr\rVert_2\qquad\text{for all }x .
$$

Applied to the chamber $C_a=\{\mu\in\Delta:\langle u_a-u_b,\mu\rangle\ge0\ \forall b\}$, with $H$ the rows $-(u_a-u_b)$ and $b=0$, the theorem bounds the Euclidean distance from a belief to the chamber by the size of its *violated margins* — a statement about all constraints at once, which no single-margin computation can give. For a single constraint the bound is exact: $\operatorname{dist}_2(\mu,\{\langle\Delta,\mu\rangle\le0\})=\langle\Delta,\mu\rangle_+/\lVert\Delta\rVert_2$.

$H$ is fixed by the payoff array, so $\kappa(H)$ does not change as the belief moves: the *shape* of the chamber is rigid, the *position* of the belief is not. That is why a stability radius can be computed once per payoff array rather than once per belief.

## 3. Filter stability: Dobrushin versus Birkhoff

**Theorem 5 (Dobrushin contraction, no positivity needed).** For a Markov kernel $P$ on a finite set let
$$
\delta(P)=\tfrac12\max_{\omega,\omega'}\bigl\lVert P(\omega,\cdot)-P(\omega',\cdot)\bigr\rVert_1 .
$$
Then for all probability vectors $\mu,\nu$,
$$
\lVert\mu P-\nu P\rVert_1\le\delta(P)\lVert\mu-\nu\rVert_1,
$$
and $\delta(P)<1$ iff no two rows of $P$ are orthogonal (equivalently $P$ is scrambling: some column has positive mass in every row-pair). Under the composition $\mu\mapsto\mu P\mapsto$ Bayes with likelihood $L$, the update step is an isometry of $\ell_1$ in the sense that it can only decrease the distance:
$$
\lVert\mathrm{Bayes}_L(\mu)-\mathrm{Bayes}_L(\nu)\rVert_1\le\lVert\mu-\nu\rVert_1 ,
$$
with equality iff the likelihood is constant on the symmetric difference of the supports.

$\lVert\mu P-\nu P\rVert_1\le\delta(P)\lVert\mu-\nu\rVert_1,
$$
and $\delta(P)<1$ iff no two rows of $P$ are orthogonal (equivalently $P$ is scrambling: some column has positive mass in every row-pair). The Bayes step with a likelihood $L$ is nonexpansive in the same metric,
$$
\lVert\mathrm{Bayes}_L(\mu)-\mathrm{Bayes}_L(\nu)\rVert_1\le\lVert\mu-\nu\rVert_1 ,
$$
with equality whenever $L$ is constant (the step carries no information), so a filter's total-variation error is contracted by the prediction step and never increased by the update step.

## 4. Information acquisition

**Theorem 6 (refinement is monotone, and quantitatively stable).** Let $\Pi_1$ be a partition of $\Omega$ and $\Pi_2$ a refinement. Then for any payoff array,
$$
\mathbb E\Bigl[\max_a\mathbb E[u_a\mid\Pi_1]\Bigr]\ \le\ \mathbb E\Bigl[\max_a\mathbb E[u_a\mid\Pi_2]\Bigr].
$$
If instead two partitions have the same number of cells and their posterior-value vectors differ by at most $\varepsilon$ in sup norm on every cell, the two values differ by at most $\varepsilon$.

*Proof.* Conditional Jensen for the convex function $\max_a$ ([ConvexOrder](ConvexOrder.md) Theorem 5, in value form). The second claim is Theorem 1 applied cellwise. $\square$

The monotonicity is in the *refinement order*, not in any scalar measure of informativeness; there is no "amount of information" whose increase implies a value increase, which is why [DependentSignals](DependentSignals.md) had to compute the sign of interaction rather than assume it.

## 5. Control: Bellman stability

**Theorem 7 (sup-norm contraction, and its failure without discounting).** Let $T$ be the Bellman operator of a discounted problem with factor $\beta\in[0,1)$ and bounded rewards. Then $\lVert TV_1-TV_2\rVert_\infty\le\beta\lVert V_1-V_2\rVert_\infty$, so value iteration converges geometrically and the optimal stationary policy is unchanged by reward perturbations smaller than the minimal action gap. For an undiscounted finite-horizon problem with $n$ stages and $L$-Lipschitz stage rewards, the value error is at most $nL\varepsilon$ — linear in the horizon, not geometric.

*Proof.* The contraction is the standard $\lvert\max_a(r_a+\beta V_1)-\max_a(r_a+\beta V_2)\rvert\le\beta\lVert V_1-V_2\rVert_\infty$; a policy changes only if the perturbation exceeds a gap, by Theorem 1. The horizon bound is the perturbation accumulating once per stage. $\square$

A Figgie hand is a finite-horizon problem with no discounting; the correct rate is therefore the linear one, and any claim that "the value converges to the infinite-horizon value at a geometric rate" would need a discount factor or a mixing argument that the game does not supply.

## 6. Equilibrium correspondence

**Theorem 8 (upper hemicontinuity; no Lipschitz claim in general).** Let payoffs $u_i(a;\theta)$ be continuous in $\theta$ and action sets compact. Then each best-response correspondence is upper hemicontinuous with compact values (Berge), the equilibrium correspondence $\theta\mapsto\mathrm{Eq}(\theta)$ is upper hemicontinuous with compact values, and it is nonempty whenever Kakutani's conditions hold.

*Proof.* Berge's maximum theorem for the best responses, then the fixed-point set of an upper hemicontinuous correspondence with closed convex values depends upper hemicontinuously on the parameter (a standard consequence of the closed-graph characterisation of upper hemicontinuity). $\square$

Upper hemicontinuity is *not* Lipschitz continuity and does not give a rate: the equilibrium set can jump at a degenerate parameter, exactly as a chamber boundary can, but there is no analogue of Theorem 3 in general because the opponents' responses enter the payoff array. A quantitative Hausdorff bound requires either a contraction condition on best responses (then the bound is $\varepsilon/(1-L)$ with $L$ the contraction factor) or a generic-position assumption. Claims of the form "a small change in the rules moves the equilibrium slightly" are therefore statements about a specific structure, not consequences of continuity alone.

## 7. The table

| chapter | perturbation | tool | rate |
|---|---|---|---|
| [BeliefDynamics](BeliefDynamics.md) | observation law | exact binary Lipschitz constant $\bigl(2+\sqrt{\theta/(1-\theta)}\bigr)$ in TV | exact |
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
| [PolicySensitivity](PolicySensitivity.md) | payoff array | Danskin subdifferential | exact one-sided |
| this chapter | any | Theorems 1–8 | as tabulated |

Two caveats close the theory. First, every "exact" rate above is exact for the object named and for the metric named; none transfers to another metric without the conversion constants of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 7. Second, piecewise-linear behaviour (chambers, cuts, thresholds) has one-sided derivatives only: the derivative jumps at a tie, and a statement that differentiates *through* a tie is a statement about a tie-breaking rule, not about the model.

[Hoffman, On approximate solutions of systems of linear inequalities](https://doi.org/10.6028/jres.049.044) · [Dobrushin, Central limit theorem for nonstationary Markov chains](https://doi.org/10.1137/1101001) · [Milgrom and Segal, Envelope theorems for arbitrary choice sets](https://doi.org/10.1111/1468-0262.00300) · [Rockafellar and Wets, Variational Analysis](https://doi.org/10.1007/978-3-030-02065-1) · [Bertsekas and Shreve, Stochastic Optimal Control](https://doi.org/10.1016/C2013-0-10747-9).
