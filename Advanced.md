# A monograph of finite-horizon trading games

This document is the spine of the advanced programme: sixteen chapters, each a self-contained research note, all stated over the [canonical parameterized game](Figgie.md#parameters-and-admissibility) rather than over the official constants. It records what each chapter needs, what it proves, what it only cites, and what is machine-checked. Ten chapters were rewritten in the correction phase, five were added in the unification phase, and the sixteenth — decision robustness, which gathers the six robustness geometries and the projective break-even theorem — in the final phase.

The [peer review record](PeerReview.md) documents the statement-by-statement audit behind the correction phase: the defects found, the witnesses recomputed, which constants are proved sharp, which hypotheses are sufficient only, and where the formalisation matches the text.

## The object

A *finite-horizon trading game* is the tuple
$$
\Gamma=\big(I,S,D,N,h,X,K,\Delta,C,a,P,g,r,\alpha,\mu_0,\sigma_{-i},Q,R,\mathcal A,p\big)
$$
of [Figgie.md](Figgie.md#parameters-and-admissibility): nonempty finite seat and suit sets, deck margins $D$ with $\sum_sd_s=N$, hand sizes $h$ with $\sum_ih_i=N$, live inventory $K=X+\Delta$, cash and contributions with $\sum_ia_i=P$, a goal function $g(D)$, per-card redemptions $r_s(D)$, bonus shares $\alpha(D,K)\in\Delta(I)$, a prior $\mu_0$ on admissible worlds, opponents' strategies $\sigma_{-i}$, a quote kernel $Q$, a reset kernel $R$, admissible actions and a price $p$. Settlement is $U_i(D,K)=\sum_sr_s(D)K_{is}+B(D)\alpha_i(D,K)$ with $B=P-\sum_sr_sd_s\ge0$.

The **official specialization** is the single point $|I|\in\{4,5\}$, $S=\{S,C,H,D\}$, $N=40$, $h_i=40/n$, decks the distinct permutations of $(12,8,10,10)$, goal suit $\gamma=\operatorname{mate}(\ell)$ for the $12$-card suit $\ell$ (so $G=d_\gamma\in\{8,10\}$ and $B=200-10G\in\{120,100\}$), $r=10$, $P=200$, $a_i=P/n$, equal bonus shares, unit transactions, full-book reset. Every theorem in this monograph is stated for the tuple, and the official constants appear only where a theorem is *instantiated* — never as a hypothesis.

## The ten corrected chapters

| Chapter | Object | Main result | Weakest assumption | Machine-checked |
| --- | --- | --- | --- | --- |
| [Hilbert spaces](research/advanced/HilbertSpaces.md) | $L^2$ projection | $\int_0^\infty\bigl(J_{\mathcal G}(p)-(\mathbb E V-p)_+\bigr)dp=\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$; grid error $\le\delta^2/8$ | $V\ge0$ integrable, unimodal, piecewise-$C^1$ | no (text) |
| [Convex order](research/advanced/ConvexOrder.md) | martingale couplings | call dominance at all prices $+$ equal means $\Leftrightarrow$ dominance for every convex payoff | finite support for the expansion | yes |
| [Polyhedral strategy](research/advanced/PolyhedralStrategy.md) | belief simplex | full normal cone; exact simplex-constrained total-variation radius $m/\operatorname{osc}(d)$ under a capacity condition, transportation program otherwise; selective dominance criterion | finite action set, linear objective | no (text) |
| [Fisher–Rao](research/advanced/FisherRao.md) | exponential family | $dV/d\theta=\operatorname{Cov}_\theta(g,T)$; speed $\lVert T-\mathbb E_\theta T\rVert$, not constant | $Z(\theta)<\infty$ on a neighbourhood | yes (exact tilt) |
| [Robust duality](research/advanced/RobustDuality.md) | KL ball | $R(\rho)=-\psi'(\theta^\ast)$; exact binary $\rho^\ast=D(q_{\mathrm{be}}\Vert q)$ | finite $\Omega$; tail lighter than geometric | no (text) |
| [Transfer networks](research/advanced/TransferNetworks.md) | flow polytope | feasibility $\Leftrightarrow$ all cut conditions, for arbitrary directed edges | integer data, capacities | partial (`Reachability`) |
| [Möbius information](research/advanced/MobiusInformation.md) | set functions | supermodularity $\Leftrightarrow$ second differences $\sum_{U\subseteq S}\hat v(U\cup\{i,j\})\ge0$ | $v(\varnothing)=0$ | no (text) |
| [Dependent signals](research/advanced/DependentSignals.md) | Gram-corrected Fourier | exact Parseval with the full $3\times3$ Gram; pseudoinverse for singular supports | finite characters, arbitrary marginals | no (text) |
| [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) | one-sided protocol | interior solution of $p=v-\eta(p)/(1-\eta(p))$; pass-through sign conditions | $C^2$ hazard, full-support density, $v>\bar v$ | no (text) |
| [Belief dynamics](research/advanced/BeliefDynamics.md) | response law | exact binary TV Lipschitz constant $2+\sqrt{\theta/(1-\theta)}$; log-odds isometry | measurable response, $p<1$ | yes (martingale identity) |

## The six unification chapters

| Chapter | Object | Main result |
| --- | --- | --- |
| [Projective geometry](research/advanced/ProjectiveGeometry.md) | Hilbert metric on the cone | updating is an isometry; filtering contracts at $\tanh(\Delta/4)^t$ **iff** the prediction operator is positive; no contraction for a static deck |
| [Entropic robustness](research/advanced/EntropicRobustness.md) | $I$-projections | $\rho^\ast(G)=\min\{D(Q\Vert P):\mathbb E_QG\le0\}=\sup_{\lambda\ge0}\{-\log\mathbb E_Pe^{-\lambda G}\}$, scale-invariant |
| [Decision boundary geometry](research/advanced/DecisionBoundaryGeometry.md) | chambers $+$ metric | Hilbert geodesics are chords, non-affinely parametrised; Fisher–Rao geodesics are different curves; decision stability radius |
| [Policy sensitivity](research/advanced/PolicySensitivity.md) | argmax correspondence | Danskin: $\partial W(\mu)=\operatorname{conv}\{u_a:a\in A(\mu)\}$; FOSD-monotone beliefs do **not** give monotone actions |
| [Perturbation theory](research/advanced/PerturbationTheory.md) | all channels | value $1$-Lipschitz in payoffs; simplex flip distance $2m/\operatorname{osc}(\Delta u)$, exact under the capacity condition; continuation amplification $1/(1-\beta)$; Hoffman, Dobrushin, Birkhoff, Bellman rates |
| [Decision robustness](research/advanced/DecisionRobustness.md) | six metrics on the belief simplex | $R_H(G;\mu)=\log(A/B)$, exact for every finite $\Omega$, with the least favourable posterior; the same radius in total variation, KL, Euclidean, Wasserstein and Fisher–Rao where exact; guaranteed value over a projective ball as an ordered-prefix minimum over the $N+1$ payoff prefixes |

```mermaid
graph LR
  S[Settlement U_i] --> H[Hilbert spaces]
  H --> C[Convex order]
  H --> M[Mobius information]
  C --> P[Polyhedral strategy]
  P --> R[Robust duality]
  F[Fisher-Rao] --> B[Belief dynamics]
  H --> B
  S --> T[Transfer networks]
  S --> A[Asymmetric bargaining]
  D[Dependent signals] --> M
  B --> G[Projective geometry]
  G --> Q[Decision boundary geometry]
  Q --> Y[Policy sensitivity]
  R --> E[Entropic robustness]
  E --> Y
  Y --> Z[Perturbation theory]
  G --> Z
 Q --> Z
 G --> N[Decision robustness]
 Q --> N
 R --> N
 N --> Z
```

## The correction phase

The external review of revision `18997d4` identified false theorems, invalid proofs, unsupported comparative statics and inconsistencies between the text and the formalisation. Every item was reproved or replaced; the corrected statements are the ones in the chapters, and each chapter records explicitly which claim was false. The recurring defect families were:

1. **Non-expansiveness claimed where an isometry holds, or contraction claimed where only a nonnegative (not positive) operator is present.** Fixed in [Belief dynamics](research/advanced/BeliefDynamics.md) and [Projective geometry](research/advanced/ProjectiveGeometry.md).
2. **Sign and factor errors in interaction formulas.** The dependent Parseval identity needed the full Gram matrix including the constant–character coupling; the Cauchy–Schwarz sensitivity bound was missing the factor $2$; the Möbius sign test was stated per coefficient instead of cumulatively. Fixed in [Dependent signals](research/advanced/DependentSignals.md), [Fisher–Rao](research/advanced/FisherRao.md), [Möbius information](research/advanced/MobiusInformation.md).
3. **Comparative statics asserted from monotonicity of an input.** Seller supply is *increasing* in the purchase price; optimized buyer rent is *nondecreasing* in the seller's threshold; monotone beliefs do not imply monotone actions. Fixed in [Transfer networks](research/advanced/TransferNetworks.md), [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md), [Policy sensitivity](research/advanced/PolicySensitivity.md).
4. **Sharpness or necessity claimed without attainment or converse.** Sharp bounds are now either proved attained or flagged conservative ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md), [Hilbert spaces](research/advanced/HilbertSpaces.md)).
5. **The goal-suit mapping.** The goal suit is the colour-mate of the long suit, never the long suit; the goal marginal is a push-forward, not $\mathbb E[d_s]/40$; several numerical witnesses violated the canonical rules and were recomputed ([Convex order](research/advanced/ConvexOrder.md), [Möbius information](research/advanced/MobiusInformation.md)).
6. **Dimension and normal-cone errors.** The official belief simplex has dimension $3$ for four suits; the normal cone of the simplex itself was missing from the chamber formula. Fixed in [Polyhedral strategy](research/advanced/PolyhedralStrategy.md).
7. **Infeasible inventory examples and non-integral flows presented as integral.** Fixed in [Transfer networks](research/advanced/TransferNetworks.md); integrality is now stated only for the linear fixed-target problem.

## The audit: which restrictions were removed

The programme's first requirement was that no theorem inherit a restriction it does not need. The audit found five restriction families in the earlier modules and one in the prose.

| Restriction | Where it appeared | Disposition |
| --- | --- | --- |
| $|I|=4$ or $5$ | official witnesses, opening examples | removed: settlement, conservation, reachability and bargaining are stated for arbitrary finite $I$; `General.settle_general_conservation` holds for any seat list and any share rule summing to one |
| $h_i$ equal | opening slot coefficients, deal counting | removed: `Opening` proves heterogeneous slot allocations with exact support and normalization; [weighted average](research/foundations/Inference.md) is stated for arbitrary prior weights |
| goal total fixed at $12,8,10,10$ | bonus and payout witnesses | removed: `General.bonus_nonneg_iff` and `General.payoutGeneral` hold for any goal total and any redemption vector |
| uniform deck prior | opening law, likelihood orders | removed: the [opening posterior](research/foundations/Inference.md) is a weighted recurrence; the Fourier and Möbius chapters use an arbitrary $\pi$, and [Dependent signals](research/advanced/DependentSignals.md) shows which coefficients survive an arbitrary support |
| settlement constants $r=10$, $P=200$ | benchmarks, transport | removed: `Settlement` conservation holds for arbitrary $P$ and $r_s$; the [transport bound](OptimalTransport.md) is in slope units |
| "one-sided" bargaining only | `Bargaining` | extended: [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) covers dependent types, outside options and the two-sided impossibility |

Two restrictions are *not* removable and the obstruction is proved rather than asserted. The finiteness of $\mathcal A$ in the polyhedral chapter is what makes chambers polytopes ([Theorem 1](research/advanced/PolyhedralStrategy.md)), and [Theorem 8](research/advanced/PolyhedralStrategy.md) shows the finiteness cannot be dropped: with the infinite menu $u_t=(-1,2t,-t^2)$, $t\in[0,1]$, the chamber is cut out by a parabolic arc and is not polyhedral. The convexity of the payoff is what makes [convex order](research/advanced/ConvexOrder.md) bite, and [Counterexample 9](research/advanced/ConvexOrder.md) shows a digital payoff has no order at all. The bonus is digital, so the settlement payoff is *not* in the convex-order class — this is the sharpest structural fact the programme produced.

## Official Figgie versus its extensions

| Item | Official | Extension used here | Which chapters need the extension |
| --- | --- | --- | --- |
| Seat count | 4 or 5 | any finite $I$ | all |
| Hand sizes | equal, $40/n$ | any $h_i\ge0$ with $\sum h_i=N$ | opening, transfer |
| Deck law | uniform on permutations of $(12,8,10,10)$ | any $\pi$ on admissible compositions | dependent signals, robust duality |
| Goal | colour-mate of the long suit | any measurable $g(D)$ | settlement, bargaining |
| Redemption | $r=10$ for the goal suit | any $r_s(D)\ge0$ | all |
| Bonus | equal split among winners | any $\alpha(D,K)\in\Delta(I)$ | settlement, convex order |
| Pool | $200$ | any $P\ge0$ with $B\ge0$ | all |
| Mechanism | unit transactions, full-book reset | any $Q$, $R$, admissible $\mathcal A$ | polyhedral, belief dynamics, projective geometry |

The extensions are not cosmetic: [Robust duality](research/advanced/RobustDuality.md) collapses for heavy-tailed deck laws, [Dependent signals](research/advanced/DependentSignals.md) loses identification for a support of size $k$, [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) gains efficiency only for separated supports, and [Projective geometry](research/advanced/ProjectiveGeometry.md) has no contraction at all for a static state. Each extension is a theorem with a hypothesis, not a generalization by assertion.

## What is established, what is applied, what is new

A literature review of the cited sources supports the following classification, and it is deliberately conservative.

- **Established mathematics, used without modification.** Hilbert projection and conditional Jensen ([Hilbert spaces](research/advanced/HilbertSpaces.md)); convex order, Strassen's martingale coupling and Blackwell's comparison theorem ([Convex order](research/advanced/ConvexOrder.md)); LP duality and the normal-cone formula ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md)); exponential-family identities, Cramér–Rao and the Fisher–Rao metric ([Fisher–Rao](research/advanced/FisherRao.md)); the Gibbs variational formula and its dual ([Robust duality](research/advanced/RobustDuality.md), [Entropic robustness](research/advanced/EntropicRobustness.md)); Gale–Hoffman cut feasibility ([Transfer networks](research/advanced/TransferNetworks.md)); the Möbius inversion of set functions ([Möbius information](research/advanced/MobiusInformation.md)); Parseval and the discrete Fourier characters on $\mathbb Z_2^2$ ([Dependent signals](research/advanced/DependentSignals.md)); the one-sided-hazard pricing identity ([Asymmetric bargaining](research/advanced/AsymmetricBargaining.md)); martingale beliefs and the tower property ([Belief dynamics](research/advanced/BeliefDynamics.md)); Hilbert's projective metric, Birkhoff's contraction, Dobrushin's coefficient, Danskin's theorem, Hoffman's error bound and Berge's maximum theorem ([Projective geometry](research/advanced/ProjectiveGeometry.md), [Perturbation theory](research/advanced/PerturbationTheory.md)).
- **Novel application to Figgie, not novel mathematics.** The price-integrated value identity specialised to integer ticks ([Hilbert spaces](research/advanced/HilbertSpaces.md)); the separation of the linear redemption component from the digital bonus by convex order ([Counterexample 9](research/advanced/ConvexOrder.md)); the non-identifiability of the four-suit characters under the deck constraint ([Dependent signals](research/advanced/DependentSignals.md)); the tail dichotomy applied to a short goal-card position ([Robust duality](research/advanced/RobustDuality.md)); the reset as a seller-side reserve price ([Asymmetric bargaining](research/advanced/AsymmetricBargaining.md)); the goal-marginal push-forward and the admissibility test for witnesses ([Convex order](research/advanced/ConvexOrder.md)); the statement that a static deck admits no filter contraction ([Projective geometry](research/advanced/ProjectiveGeometry.md) Obstruction 16).
- **Newly proved here, of elementary character, no priority claimed.** The exact binary total-variation Lipschitz constant of the Bayesian update, $\max\{\ell,\ell^{-1}\}$ in likelihood-ratio form ([Belief dynamics](research/advanced/BeliefDynamics.md) Theorem 2); the full-Gram dependent Parseval identity with the Moore–Penrose pseudoinverse for singular supports ([Dependent signals](research/advanced/DependentSignals.md) Theorem 4 and Corollary 4′); the scale-invariant dual form of the entropic break-even radius and the four-regime piecewise formula ([Entropic robustness](research/advanced/EntropicRobustness.md) Theorem 3); the non-affine parametrisation of Hilbert geodesics on the simplex, together with the non-uniqueness witness ([Decision boundary geometry](research/advanced/DecisionBoundaryGeometry.md) Theorems 3 and 4); the FOSD action-reversal witness ([Policy sensitivity](research/advanced/PolicySensitivity.md) Theorem 11); the sharp belief error $m/\operatorname{osc}(\Delta u)$ to flip a decision, with the ambient $m/\lVert\Delta u\rVert_\infty$ version and its capacity condition ([Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 3, [Polyhedral strategy](research/advanced/PolyhedralStrategy.md) Theorem 6); and the exact projective break-even radius with its extremal likelihood ratios ([Decision robustness](research/advanced/DecisionRobustness.md) Theorems 2 and 4). None of these is deep; each is a statement that earlier drafts got wrong or left unsupported, and each is proved in full.

## Formalization coverage

`lake build` compiles the project (32 jobs, no `sorry`, no `admit`), and `#print axioms` on the key theorems returns only `propext`, `Classical.choice`, `Quot.sound` — no `sorryAx`. The library holds 184 theorems and lemmas across 29 modules.

| Module | Theorems | Universally quantified? |
| --- | --- | --- |
| `Sums` | list algebra: `sum_map_add`, `sum_map_le`, `dot` and its linearity | yes |
| `General` | `settle_general_conservation`, `bonus_nonneg_iff`, `payoutGeneral`, `pivotal_buy_gain`, `weighted_average_bounds` | yes (any seat list, capacities, redemption vector, share rule) |
| `ConvexOrder` | `stop_loss_dominance`, `call_payoff_is_convexPL`, `convexPL_convex`, `convexPL_expectation`, `positivePart_convex` | yes (any weights, breakpoints, slope jumps) |
| `Covariance` | `tilted_expectation`, `tilted_mass`, `tilted_sensitivity`, `tilted_score_shift` | yes (any finite state list) |
| `Belief` | `bayes_martingale`, `expected_posterior_probability`, `posterior_normalized` | yes (any signal list, any mass vector) |
| `Projective` | `projective_lower_bound`, `tilted_loss_le`, `projective_break_even`, `projective_tilt_zero`, `projective_robust_sign` | yes (any finite state list with stated gains and losses) |

What is *not* formalized, and why: coupling theory (Strassen, Blackwell), the exponential tilt with a non-finite support, max-flow min-cut integrality, Myerson–Satterthwaite, Hilbert's projective metric in its metric form (it needs a real-valued logarithm — only the break-even content of the metric is formalized, in `Projective`), and every derivative statement. The standard-library-only Lean project has no measure theory, no real analysis and no `Finset`; each of these would require a substantially larger library than the project carries. The text proofs are complete for the finite-support cases and cite the general cases explicitly. The chapters state which of their results are checked and which are not; no chapter claims a formalisation it does not have.

## Open problems

The six items below are the summary; each problem's full statement, with partial results, obstructions and research directions, is in [OpenProblems.md](OpenProblems.md), which also records five further questions (the exact Wasserstein and Fisher–Rao radii beyond binary support, the Danskin subdifferential of the robust value, strategic likelihood identification, and asynchronous trading) that no chapter below covers.

1. **Convex order for the settlement payoff.** The bonus is digital, so no convex-order comparison applies to it. Is there a different order — a stochastic dominance of the winning-set indicator across seats — that ranks positions and is preserved by the equal-split rule? [Counterexample 9](research/advanced/ConvexOrder.md) suggests the answer is negative in general and positive only under a monotone allocation rule.
2. **Sharp multiplicity thresholds.** [Theorem 11](research/advanced/BeliefDynamics.md) exhibits two self-confirming beliefs at a discontinuity but gives no criterion for *how many*. A degree-theoretic count on the belief interval would settle it.
3. **Integrality with a digital objective.** [Theorem 2](research/advanced/TransferNetworks.md) is an integrality statement for a *linear* objective. With the bonus step the objective is nonconvex, and the question is whether the optimal purchase still has a threshold structure in the price.
4. **The general-support Fisher–Rao metric.** [Theorem 9](research/advanced/FisherRao.md) (the exact domain and the divergence) shows the metric degenerates for heavy tails. Which deck laws admit a non-degenerate information metric on the whole admissible set is open.
5. **Equilibrium existence over the parameter tuple.** The chapters characterize response laws, not equilibria. Whether the [last-quote support theorem](research/foundations/Equilibria.md) extends to the full tuple $\Gamma$ — arbitrary $Q$, $R$ and capacities — is the central open problem of the programme, and the [precise obstructions](Research.md#precise-obstructions-and-open-problems) record why it cannot be settled by a single existence theorem.
6. **A Lipschitz constant for the equilibrium correspondence.** [Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 10 gives upper hemicontinuity but no rate. A contraction condition on best responses would give $\varepsilon/(1-L)$; whether Figgie's best responses satisfy one is open.
