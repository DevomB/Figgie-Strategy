# Partial identification and information acquisition

Use the [canonical information and settlement model](Figgie.md). A finite world $w\in\Omega$ may record the deck, inventories, signals, quote survival and a persistent opponent type. Treat impossible combinations as absent. Write feasible joint probability vectors as
$$
\mathcal P(b,d)=\{q\ge0:Aq=b,\ D_0q\le d,\ \mathbf1^\top q=1\},
$$
where the normalization may be absorbed in $Aq=b$. The nonempty polytope can encode marginal constraints on any group of observations, conditional frequencies with known denominators, or linear bounds on joint moments. The ambiguity is chosen once before the decision; future observations reveal information about that law. Known stochastic observation channels can be included by linear constraints on the joint distribution of states and signals.

## Sharp payoff bounds and identification

Give a fixed feasible policy the payoff vector $f$, including costs and terminal valuation under the model. The exact lower and upper bounds are $\inf_{\mathcal P}q^\top f$ and $-\inf_{\mathcal P}(-q^\top f)$. Absorb normalization into $A$. The lower bound has the attained dual
$$
\sup_{u\ \mathrm{free},\ v\ge0}\{b^\top u-d^\top v:A^\top u-D_0^\top v\le f\},
$$
where $u$ is unrestricted. Multiplying the dual inequality by $q$ proves weak duality; feasibility and compactness give an optimal primal basic face and finite linear-program duality gives equality and dual attainment. The dual prices give certified bounds at other right-hand sides. The lower value is convex piecewise affine in feasible $(b,d)$ for fixed constraint coefficients and payoff, and the upper one is concave piecewise affine. This follows from the finite polyhedral epigraph of the lower value or from the dual support formula.

For two finite cues with given marginals, specialize to a transportation matrix $q_{uv}$. The lower dual has row and column potentials $\alpha_u+\beta_v\le f_{uv}$ and objective the marginal expectations of these potentials. With full Cartesian support and strictly positive marginals, a payoff is point-identified exactly when it is additive in the two cue levels. Indeed any nonzero rectangular contrast gives a feasible small signed perturbation around the strictly positive product distribution and changes its expectation. Conversely the vanishing of all rectangular contrasts gives $f_{uv}=f_{u v_*}+f_{u_*v}-f_{u_*v_*}$. More generally the exact condition is orthogonality to the direction space of the affine hull of $\mathcal P$, equivalently membership in the span of universally binding equalities on its reduced support. For any posterior region where quote mass is bounded away from zero, bounds on a conditional payoff $q^\top f/q^\top e$ follow by applying the linear bounds to $f-k e$ and locating their zero at $k$. If mass can vanish, restrict attention to positive mass and infer the extremal cutoffs by sign over those laws.

## Joint robust policy with arbitrary finite signals

Let $U$ be observed free and $V$ be observed only after probing at fee $c_u$, with both finite. For each $u$, choose weights $a_{u,k}$ on immediate feasible actions $k$ and a probe weight $t_u$; require $\sum_k a_{u,k}+t_u=1$. For each $u,v$, choose post-probe weights $z_{uv,k}\ge0$ on feasible actions with $\sum_k z_{uv,k}=t_u$. The conditional action probabilities after probing are $z_{uv,k}/t_u$ when $t_u>0$; at zero probe mass the choices are irrelevant. Thus these flow constraints give exactly the implementable policies. Statewise payoff is the linear map
$$
f_w(a,t,z)=\sum_k a_{u(w),k} f^{0}_{k,w}+
\sum_k z_{u(w)v(w),k} f^{1}_{k,w}-c_{u(w)}t_{u(w)} .
$$
Payoff matrices may incorporate any known state-dependent consequences of observing the cue, including lost opportunities, by extending $w$ or using channel-specific conditional payoffs. Feasibility must respect the observed histories, including cash. Prices and continuation payoffs can be separate actions.

Maximize $b^\top u-d^\top v$ subject to the flow constraints and the joint dual certificate $A^\top u-D_0^\top v\le f(a,t,z)$. For fixed costs this is one linear program, whose optimum equals the optimal guarantee by the sharp payoff theorem. Equivalently, finite minimax interchanges the policy maximum and the law minimum. A policy and a least favorable law are jointly optimal exactly when the policy is Bayes optimal at that law and that law minimizes its payoff. Thus robust pure policies are precisely the pure policies appearing in such a saddle. A common minimizing law for all component policies is sufficient for branchwise solution. An ambiguity set that permits independent selection across public branches may also admit a branch decomposition. Coupled marginal constraints need not have either property.

For a known law at a reached free cue, define the best immediate conditional payoff $M_0$ and the probability-weighted best post-probe conditional payoff $M_1$ before charging $c_u$. Probe strictly precisely when $c_u<M_1-M_0$. If immediate and probed actions and outcomes agree, $M_1\ge M_0$ by ignoring the cue. For a common least favorable law, the same test solves the robust problem branchwise provided the common-law premise holds for the available policies. More generally minimax yields monotonicity and 1-Lipschitz continuity in a uniform additive fee, holding feasibility fixed: every policy's expected fee coefficient is in $[0,1]$ under every law. When the free marginal is fixed, that coefficient is independent of the ambiguous law, so the robust value is also convex piecewise affine in the fee by taking the maximum of affine functions over the policy and guarantee polytope (equivalently by dualizing the finite law vertices). If feasibility changes, the original constrained comparison applies.

## Binary specialization and a selective-probe witness


Let $\alpha=\Pr(U=1)$, $\beta=\Pr(V=1)$ and $r=\Pr(U=1,V=1)$. The joint law in $(00,01,10,11)$ order is
$$
(1-\alpha-\beta+r,\ \beta-r,\ \alpha-r,\ r).
$$
Nonnegativity is equivalent to $\max(0,\alpha+\beta-1)\le r\le\min(\alpha,\beta)$. Both endpoints are feasible. For an arbitrary payoff table $(w_{00},w_{01},w_{10},w_{11})$, the unknown term in expected payoff is $r(w_{00}-w_{01}-w_{10}+w_{11})$. Its sign determines which endpoint minimizes payoff.

In the [parity construction](MarketInference.md#two-marginals-hide-the-pivotal-event), the pivotal probability is $\Pr(U\ne V)$, with sharp bounds
$$
|\alpha-\beta|\le\Pr(U\ne V)\le\min(\alpha+\beta,2-\alpha-\beta).
$$
For a dual certificate, the mismatch indicator dominates both $U-V$ and $V-U$, and is dominated by both $U+V$ and $2-U-V$. Take expectations and use the endpoint distributions for tightness. The margin at price $p$ is 60 times the pivotal probability plus $10-p$.

### Binary probe with a common worst law

Observe $U$ free. In each branch you can pass, take, or pay $c\ge0$ to see $V$ before choosing. The joint law is fixed before the round. Probing leaves the final quote and holdings in place. Use price $10\le p\le70$, gain $a=70-p$ on mismatch, loss $b=p-10$ on equality and enough cash to probe and buy.

For a branch of probability $s$ and joint pivotal mass $g$, the three weighted gains are $0$, $(a+b)g-bs$ and $ag-cs$. After probing, taking on mismatch and passing on equality weakly dominates all other response rules. The two branches' pivotal masses $\beta-r,\alpha-r$ both decrease with $r$. Consequently the same worst law, $r=\min(\alpha,\beta)$, minimizes every randomized policy built from these choices. This verifies a robust recursion for this coupled ambiguity set.

At that upper endpoint, pivotal states can only lie in one branch, with joint mass $d=|\alpha-\beta|$. Its probability is $s=\alpha$ and it is $U=1$ when $\alpha\ge\beta$; otherwise it is $U=0$ and $s=1-\alpha$. The other branch can pass. The exact guarantee is
$$
\max\{0,(a+b)d-bs,ad-cs\}.
$$
For $s>0$ write $q=d/s$. The probe strictly beats both alternatives exactly when $c<\min(aq,b(1-q))$. The Lean proofs give feasibility, monotonicity for randomized actions and the strict comparison. [Lean](proofs/Figgie/PartialIdentification.lean).

### Strict benefit of conditioning the probe

Take $0<\beta<\alpha<1$, $a,b>0$, and $0<c<\min(a(\alpha-\beta)/\alpha,b\beta/\alpha)$. Selective probing strictly beats the best no-probe policy by the threshold above. It also strictly beats unconditional probing because the other branch has zero pivotal mass at the common worst law and would pay a positive fee. These are open conditions on the prior and price, with an official payoff realization supplied by the parity construction.

The binary Fréchet inequalities and branch monotonicity are kernel-checked. The finite transport and robust-policy duality arguments are given above. [Lean binary specialization](proofs/Figgie/PartialIdentification.lean) · [Persistent models and a failure of independent branch selection](MarketInference.md#robust-strategies-when-the-opponent-type-persists).
