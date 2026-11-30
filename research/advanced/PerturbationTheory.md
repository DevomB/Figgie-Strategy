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

**Theorem 2 (value sensitivity is not contrast sensitivity).** For a finite action menu $\mathcal A$, let $W(\mu)=\max_{a\in\mathcal A}\langle u_a,\mu\rangle$ and $\operatorname{osc}(d)=\max_\omega d_\omega-\min_\omega d_\omega$. Fix distinct actions $a,b$ and write $\Delta u=u_b-u_a$.
1. *(value, global)* For all $\mu,\nu\in\Delta$, $\lvert W(\mu)-W(\nu)\rvert\le\max_a\lVert u_a\rVert_\infty\lVert\mu-\nu\rVert_1$, and also the sharper bound $\lvert W(\mu)-W(\nu)\rvert\le\tfrac12\max_a\operatorname{osc}(u_a)\lVert\mu-\nu\rVert_1$. The second follows from the zero-sum oscillation bound for each payoff. These are upper bounds, not necessarily exact global constants: actions that are never optimal need not affect $W$. For a single action the exact constant on $\Delta$ is $\tfrac12\operatorname{osc}(u_a)$; in a menu, exactness requires feasible belief pairs on which an action attaining the largest oscillation remains optimal.
2. *(value, inside a chamber)* If $\mu,\nu\in C_a$ then $W(\mu)-W(\nu)=\langle u_a,\mu-\nu\rangle$ exactly. Thus $\tfrac12\operatorname{osc}(u_a)$ is a Lipschitz upper bound on $C_a$, exact only when the chamber admits a feasible transfer from a minimum to a maximum coordinate of $u_a$. Value sensitivity depends on the level of the selected action, not on its contrast with a rival.
3. *(contrast)* The decision functional $\mu\mapsto\langle\Delta u,\mu\rangle$ has exact $\ell_1$ Lipschitz constant $\tfrac12\operatorname{osc}(\Delta u)$ on $\Delta$. On a two-action menu, $W=\langle u_a,\cdot\rangle+\max\{0,\langle\Delta u,\cdot\rangle\}$; this separates the value baseline from the payoff contrast that determines which action is chosen.

*Proof.* Hölder for each $a$, then the maximum over $a$, gives the first bound of (1); for a zero-sum vector $h$, $|\langle d,h\rangle|\le\tfrac12\operatorname{osc}(d)\lVert h\rVert_1$, giving the second by applying it actionwise and taking the maximum. For a linear functional on $\Delta$, $\sup\{|\langle d,\mu-\nu\rangle|:\lVert\mu-\nu\rVert_1=t\}=\tfrac12\operatorname{osc}(d)t$ when the requested transfer is feasible; moving mass $t/2$ from an argmax of $d$ to an argmin attains it. This proves the exact constant for a single action and the stated conditional exactness in a menu or chamber. Applying the same argument to the contrast vector proves the exact constant in (3). $\square$

**Theorem 3 (lower bounds on belief error to reach a decision boundary).** Let $\Delta u=u_a-u_b$ and $m=\langle\Delta u,\mu\rangle>0$, so $a$ is strictly better than $b$ at $\mu$. For every $\nu\in\Delta$ with $\langle\Delta u,\nu\rangle\le0$,
$$
\lVert\mu-\nu\rVert_1\ \ge\ \frac{2m}{\operatorname{osc}(\Delta u)}\ \ge\ \frac{m}{\lVert\Delta u\rVert_\infty},
\qquad\text{and}\qquad
d_H(\mu,\nu)\ \ge\ \log\Bigl(1+\frac{2m}{\operatorname{osc}(\Delta u)}\Bigr).
$$
The simplex bound is a lower bound in general, and is attained **iff** the capacity condition of [DecisionRobustness](DecisionRobustness.md) Proposition 11(1) holds. The ambient bound is valid and sharp over unrestricted $\mathbb R^\Omega$, but its equality point may lie outside $\Delta$. The two constants coincide iff $\operatorname{osc}(\Delta u)=2\lVert\Delta u\rVert_\infty$, i.e.\ iff the extrema of $\Delta u$ are symmetric about zero; their ratio can reach $2$ when one extreme is $0$. The $d_H$ bound applies to strictly positive $\nu$ and follows from $\operatorname{TV}=\tfrac12\lVert\cdot\rVert_1\ge m/\operatorname{osc}(\Delta u)$ and $\operatorname{TV}\le\tfrac12(e^{d_H}-1)$ ([ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5). If $\min_\omega\Delta u_\omega>0$, the tie boundary is unreachable. If $\min_\omega\Delta u_\omega=0$, a tie is reachable on the face supported on $\{\Delta u=0\}$; strict reversal is impossible. If $\Delta u$ is constant, $m>0$ means a positive constant contrast and the tie boundary is unreachable; the oscillation bounds do not apply because their denominator is zero.

*Proof.* $m=\langle\Delta u,\mu-\nu\rangle+\langle\Delta u,\nu\rangle\le\langle\Delta u,\mu-\nu\rangle\le\lVert\Delta u\rVert_\infty\lVert\mu-\nu\rVert_1$, which is the ambient bound. Since $h=\mu-\nu$ has zero sum, $\langle\Delta u,h\rangle\le\tfrac12\operatorname{osc}(\Delta u)\lVert h\rVert_1$, giving the simplex bound. Equality in this oscillation inequality requires positive mass moved only from argmin coordinates to argmax coordinates; the additional requirement $\langle\Delta u,\nu\rangle=0$ makes this exactly the capacity condition in Proposition 11(1). With symmetric extrema, $\Delta u=(c,-c,0,\dots)$, a transfer $\delta=m/(2c)$ from the first coordinate to the second attains both bounds whenever the resulting belief is feasible. For the one-sided contrast $\Delta u=(c,0,\dots)$ at $\mu=(1,0,\dots)$, the ambient equality point leaves the simplex; any feasible tie moves all mass off the first coordinate, so $\lVert\mu-\nu\rVert_1=2=2m/\operatorname{osc}(\Delta u)$. $\square$

Theorem 3 is the exact statement that [PolyhedralStrategy](PolyhedralStrategy.md) needed for its boundary statements: a *margin* $m$ is not a distance, and the conversion factor is the oscillation $\operatorname{osc}(\Delta u)$ of the *contrast* — with no dependence on the dimension of the simplex, but with a factor two that the ambient $\ell_1$ bound hides. It is a statement about the contrast between two actions, hence about the sensitivity of the *decision*; the sensitivity of the optimised *value* is Theorem 2, and the two constants are different objects ($\tfrac12\operatorname{osc}(u_a)$ against $\tfrac12\operatorname{osc}(\Delta u)$).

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

**Theorem 9 (Bellman contraction, continuation-value amplification, and the policy-stability threshold).** Let $T$ be the Bellman operator of a discounted problem with factor $\beta\in[0,1)$ and bounded rewards $r$.
1. *(contraction)* $\lVert TV_1-TV_2\rVert_\infty\le\beta\lVert V_1-V_2\rVert_\infty$, so value iteration converges geometrically at rate $\beta$.
2. *(amplification)* The fixed points satisfy $\lVert V_1^\ast-V_2^\ast\rVert_\infty\le\lVert r_1-r_2\rVert_\infty/(1-\beta)$, and the factor $1/(1-\beta)$ is attained by a single absorbing state. A reward perturbation of sup-norm $\varepsilon$ therefore moves the value by up to $\varepsilon/(1-\beta)$, not by $\varepsilon$; this is the continuation-value amplification, and every policy-stability threshold has to be stated in its terms.
3. *(policy stability, conservative form)* A reward perturbation of sup-norm $\varepsilon$ cannot change the optimal action at a state whose $Q$-gap $\gamma$ — the difference between the best and the second-best $Q$-value — exceeds $2\varepsilon/(1-\beta)$, because each $Q$-value moves by at most $\varepsilon+\beta\varepsilon/(1-\beta)=\varepsilon/(1-\beta)$. The factor $2$ is the price of a bound that is uniform in the transition structure; when the decision is driven by a single successor state it is not sharp (part 4).
4. *(the naive threshold is false)* "Unchanged by reward perturbations smaller than half the minimal action gap" fails for $\beta>2/3$. Take $\beta=0.9$; let $s_2,s_3$ admit only action $a$, with rewards $10$ and $8$ and absorbing transitions, and let $s_1$ admit $a\to s_2$ and $b\to s_3$ with zero reward. Then $V(s_2)=100$, $V(s_3)=80$, and at $s_1$ the $Q$-values are $Q_a=90$, $Q_b=72$, so the gap is $\gamma=18$ and half of it is $9$. Raising $r_b(s_3)$ by $\varepsilon=3$ — one sixth of the gap — gives $V(s_3)=110$, $Q_b=99>90=Q_a$, and the decision at $s_1$ reverses. In this continuation-driven family the sharp threshold is $\varepsilon>\gamma(1-\beta)/\beta$, here $2$: the fraction $2(1-\beta)/\beta$ of $\gamma/2$, which is below $\gamma/2$ exactly when $\beta>2/3$ and above it when $\beta<2/3$. The general mechanism is part 2: a reward perturbation is amplified by $1/(1-\beta)$ along the continuation, so any threshold phrased in units of the reward gap alone is wrong by that factor.
5. *(finite horizon)* For an undiscounted $n$-stage problem with $L$-Lipschitz stage rewards the value error is at most $nL\varepsilon$ — linear in the horizon, not geometric.

*Proof.* (1) is $\lvert\max_a(r_a+\beta V_1)-\max_a(r_a+\beta V_2)\rvert\le\beta\lVert V_1-V_2\rVert_\infty$. (2) Subtract the fixed-point equations and iterate: $\lVert V_1^\ast-V_2^\ast\rVert_\infty\le\lVert r_1-r_2\rVert_\infty\sum_k\beta^k$; one absorbing state with $r_1-r_2=\varepsilon$ has $V_1^\ast-V_2^\ast=\varepsilon/(1-\beta)$. (3) $Q_a=r_a+\beta V_a$ with $V$ the fixed point, so $\lvert Q_a-Q_a'\rvert\le\varepsilon+\beta\varepsilon/(1-\beta)$ and the gap moves by at most twice that. (4) is the computation displayed: the perturbed successor value is $(8+3)/0.1=110$, hence $Q_b=0.9\cdot110=99$; the perturbation is a function of state, which is what a sup-norm perturbation is, and the reversal occurs at $\varepsilon>2$. (5) the perturbation accumulates once per stage. $\square$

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
