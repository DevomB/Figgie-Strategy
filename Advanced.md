# A monograph of finite-horizon trading games

This document is the spine of the advanced programme: ten chapters, each a self-contained research note, all stated over the [canonical parameterized game](Figgie.md#parameters-and-admissibility) rather than over the official constants. It records what each chapter needs, what it proves, what it only cites, and what is machine-checked.

## The object

A *finite-horizon trading game* is the tuple
$$
\Gamma=\big(I,S,D,N,h,X,K,\Delta,C,a,P,g,r,\alpha,\mu_0,\sigma_{-i},Q,R,\mathcal A,p\big)
$$
of [Figgie.md](Figgie.md#parameters-and-admissibility): nonempty finite seat and suit sets, deck margins $D$ with $\sum_sd_s=N$, hand sizes $h$ with $\sum_ih_i=N$, live inventory $K=X+\Delta$, cash and contributions with $\sum_ia_i=P$, a goal function $g(D)$, per-card redemptions $r_s(D)$, bonus shares $\alpha(D,K)\in\Delta(I)$, a prior $\mu_0$ on admissible worlds, opponents' strategies $\sigma_{-i}$, a quote kernel $Q$, a reset kernel $R$, admissible actions and a price $p$. Settlement is $U_i(D,K)=\sum_sr_s(D)K_{is}+B(D)\alpha_i(D,K)$ with $B=P-\sum_sr_sd_s\ge0$.

The **official specialization** is the single point $|I|\in\{4,5\}$, $S=\{S,C,H,D\}$, $N=40$, $h_i=40/n$, decks the distinct permutations of $(12,8,10,10)$, $r=10$, $P=200$, $a_i=P/n$, equal bonus shares, unit transactions, full-book reset. Every theorem in this monograph is stated for the tuple, and the official constants appear only where a theorem is *instantiated* — never as a hypothesis. Where an instantiation is the only thing known, the text says so.

## The ten chapters

| Chapter | Object | Main result | Weakest assumption | Machine-checked |
| --- | --- | --- | --- | --- |
| [Hilbert spaces](research/advanced/HilbertSpaces.md) | $L^2$ projection | $\int_0^\infty J_{\mathcal G}(p)dp=\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$; nested $\Rightarrow$ monotone | $V\ge0$ square-integrable, nesting | no (text) |
| [Convex order](research/advanced/ConvexOrder.md) | martingale couplings | call dominance at all prices $+$ equal means $\Leftrightarrow$ dominance for every convex payoff | finite support for the expansion | yes |
| [Polyhedral strategy](research/advanced/PolyhedralStrategy.md) | belief simplex | LP-dual domination criterion; flip threshold $\epsilon\le m/2\lVert\Delta u\rVert_\infty$ | finite action set, linear objective | no (text) |
| [Fisher–Rao](research/advanced/FisherRao.md) | exponential family | $\frac{d}{d\theta}\mathbb E_\theta[g]=\operatorname{Cov}_\theta(g,T)$; $\lvert dV/d\theta\rvert\le\sqrt{I\operatorname{Var}}$ | $Z(\theta)<\infty$ on a neighbourhood | yes (exact tilt) |
| [Robust duality](research/advanced/RobustDuality.md) | KL ball | $R(\rho)=-\psi'(\theta^*)$ at the tangent point $\rho=\theta\psi'-\psi$ | finite $\Omega$; tail lighter than geometric for finiteness | no (text) |
| [Transfer networks](research/advanced/TransferNetworks.md) | flow polytope | reachability $\Leftrightarrow$ all cut inequalities; no integrality gap | integer data, out-capacities | partial (`Reachability`) |
| [Möbius information](research/advanced/MobiusInformation.md) | set functions | supermodularity $\Leftrightarrow$ cumulative Möbius sums $\ge0$ | $v(\varnothing)=0$ | no (text) |
| [Dependent signals](research/advanced/DependentSignals.md) | Gram-corrected Fourier | exact Parseval with $1/(1-\rho^2)$ correction; top character unidentified | symmetric marginals for the closed form | partial (`FourierSignals`) |
| [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) | one-sided protocol | conditional-hazard pricing; pass-through $\frac{dp^*}{dv}=\frac{1-\partial_v\eta}{1+\partial_p\eta}$ | smooth densities, interior optimum | partial (`Bargaining`) |
| [Belief dynamics](research/advanced/BeliefDynamics.md) | response law | driftless for every signal $\Leftrightarrow$ $\rho$ affine | measurable $\rho$; martingale beliefs | yes (martingale identity) |

The dependency structure is a spine, not a tree: every chapter uses the same settlement payoff, and four of them reduce to one of two identities.

```mermaid
graph LR
  S[Settlement U_i] --> H[Hilbert spaces]
  H --> C[Convex order]
  H --> M[Möbius information]
  C --> P[Polyhedral strategy]
  P --> R[Robust duality]
  F[Fisher-Rao] --> B[Belief dynamics]
  H --> B
  S --> T[Transfer networks]
  S --> A[Asymmetric bargaining]
  D[Dependent signals] --> M
```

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

Two restrictions are *not* removable and the obstruction is proved rather than asserted. The finiteness of $\mathcal A$ in the polyhedral chapter is what makes chambers polytopes ([Obstruction 7](research/advanced/PolyhedralStrategy.md)); the convexity of the payoff is what makes [convex order](research/advanced/ConvexOrder.md) bite, and [Counterexample 9](research/advanced/ConvexOrder.md) shows a digital payoff has no order at all. The bonus is digital, so the settlement payoff is *not* in the convex-order class — this is the sharpest structural fact the programme produced.

## Official Figgie versus its extensions

| Item | Official | Extension used here | Which chapters need the extension |
| --- | --- | --- | --- |
| Seat count | 4 or 5 | any finite $I$ | all |
| Hand sizes | equal, $40/n$ | any $h_i\ge0$ with $\sum h_i=N$ | opening, transfer |
| Deck law | uniform on permutations of $(12,8,10,10)$ | any $\pi$ on admissible compositions | dependent signals, robust duality |
| Goal | one long suit | any measurable $g(D)$ | settlement, bargaining |
| Redemption | $r=10$ for the goal suit | any $r_s(D)\ge0$ | all |
| Bonus | equal split among winners | any $\alpha(D,K)\in\Delta(I)$ | settlement, convex order |
| Pool | $200$ | any $P\ge0$ with $B\ge0$ | all |
| Mechanism | unit transactions, full-book reset | any $Q$, $R$, admissible $\mathcal A$ | polyhedral, belief dynamics |

The extensions are not cosmetic: [Robust duality](research/advanced/RobustDuality.md) collapses for heavy-tailed deck laws, [Dependent signals](research/advanced/DependentSignals.md) loses identification for a support of size $k$, and [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) gains efficiency only for separated supports. Each extension is a theorem with a hypothesis, not a generalization by assertion.

## What is established, what is applied, what is new

A literature review of the cited sources supports the following classification, and it is deliberately conservative.

- **Established mathematics, used without modification.** Hilbert projection and conditional Jensen (Theorems 1–3 of [Hilbert spaces](research/advanced/HilbertSpaces.md)); convex order, Strassen's martingale coupling and Blackwell's comparison theorem ([Convex order](research/advanced/ConvexOrder.md)); the LP duality behind the domination criterion and the normal-cone formula ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md)); the exponential-family identities, Cramér–Rao and the Fisher–Rao metric ([Fisher–Rao](research/advanced/FisherRao.md)); the Gibbs variational formula, its dual and the $\sqrt{2\rho\operatorname{Var}}$ expansion ([Robust duality](research/advanced/RobustDuality.md)); Gale–Hoffman cut feasibility and total unimodularity ([Transfer networks](research/advanced/TransferNetworks.md)); Möbius inversion, the Shapley value and the supermodularity criterion ([Möbius information](research/advanced/MobiusInformation.md)); the Gram-matrix correction for non-orthogonal characters ([Dependent signals](research/advanced/DependentSignals.md)); Myerson–Satterthwaite and the virtual-value construction ([Asymmetric bargaining](research/advanced/AsymmetricBargaining.md)).
- **Novel application to Figgie, not novel mathematics.** The price-integrated value identity specialised to integer ticks (Theorem 7 of [Hilbert spaces](research/advanced/HilbertSpaces.md)); the separation of the linear redemption component from the digital bonus component by convex order ([Counterexample 9](research/advanced/ConvexOrder.md)); the non-identifiability of the four-suit character under the deck constraint (Theorem 6 of [Dependent signals](research/advanced/DependentSignals.md)); the tail dichotomy applied to a short goal-card position (Theorem 8 of [Robust duality](research/advanced/RobustDuality.md)); the reset as a seller-side reserve price (Theorem 4 of [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md)); multiplicity of self-confirming beliefs at the named-seller cliff (Theorem 7 of [Belief dynamics](research/advanced/BeliefDynamics.md)).
- **Genuinely new theorems: none that this document can certify.** Every statement above is a specialisation, a sharpening of a hypothesis, or a counterexample to a false generalisation. The one candidate — the cumulative-Möbius criterion of Theorem 2 in [Möbius information](research/advanced/MobiusInformation.md) — is a restatement of the standard Möbius characterisation of supermodularity, and is presented as a correction of a common error rather than as a discovery. The Lean formalisation of the exact linear-tilt identity (`tilted_sensitivity`, `tilted_score_shift`) is, as far as this project knows, not in any existing library, but it is a formal artefact of a classical identity.

## Formalization coverage

| Module | Theorems | Universally quantified? |
| --- | --- | --- |
| `Sums` | list algebra: `sum_map_add`, `sum_map_le`, `dot` and its linearity | yes |
| `General` | `settle_general_conservation`, `bonus_nonneg_iff`, `payoutGeneral`, `pivotal_buy_gain`, `weighted_average_bounds` | yes (any seat list, capacities, redemption vector, share rule) |
| `ConvexOrder` | `stop_loss_dominance`, `call_payoff_is_convexPL`, `convexPL_convex`, `convexPL_expectation`, `positivePart_convex` | yes (any weights, breakpoints, slope jumps) |
| `Covariance` | `tilted_expectation`, `tilted_mass`, `tilted_sensitivity`, `tilted_score_shift` | yes (any finite state list) |
| `Belief` | `bayes_martingale`, `expected_posterior_probability`, `posterior_normalized` | yes (any signal list, any mass vector) |

What is *not* formalized, and why: coupling theory (Strassen, Blackwell), the exponential tilt with a non-finite support, max-flow min-cut integrality, Myerson–Satterthwaite, and every derivative statement. The standard-library-only Lean project has no measure theory, no real analysis and no `Finset`; each of these would require a substantially larger library than the project carries. The text proofs are complete for the finite-support cases and cite the general cases explicitly.

## Open problems

1. **Convex order for the settlement payoff.** The bonus is digital, so no convex-order comparison applies to it. Is there a *different* order — a stochastic dominance of the winning-set indicator across seats — that ranks positions and is preserved by the equal-split rule? The obstruction in [Counterexample 9](research/advanced/ConvexOrder.md) suggests the answer is negative in general and positive only under a monotone allocation rule.
2. **Sharp multiplicity thresholds.** [Theorem 7](research/advanced/BeliefDynamics.md) exhibits two self-confirming beliefs at a discontinuity but gives no criterion for *how many*. A degree-theoretic count on the belief interval would settle it.
3. **Integrality with a digital objective.** [Theorem 2](research/advanced/TransferNetworks.md) is an integrality statement for a *linear* objective. With the bonus step the objective is nonconvex, and the question is whether the optimal purchase still has a threshold structure in the price.
4. **The general-support Fisher–Rao metric.** [Obstruction 7](research/advanced/FisherRao.md) shows the metric degenerates for heavy tails. Which deck laws admit a non-degenerate information metric on the whole admissible set is open.
5. **Equilibrium existence over the parameter tuple.** The chapters characterize response laws, not equilibria. Whether the [last-quote support theorem](research/foundations/Equilibria.md) extends to the full tuple $\Gamma$ — arbitrary $Q$, $R$ and capacities — is the central open problem of the programme, and the [precise obstructions](Research.md#precise-obstructions-and-open-problems) record why it cannot be settled by a single existence theorem.
