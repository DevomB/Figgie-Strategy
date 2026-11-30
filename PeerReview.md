# Statement-by-statement peer review

This document records the review of every mathematical claim in the repository: the fifteen advanced chapters, the three foundation notes, the result documents, the strategy notes and the opening-method note. It states the method, the defects found and repaired, the witnesses recomputed, the hypotheses that are sufficient but not necessary, which constants are proved sharp, and where the formalisation does and does not match the text. The proofs themselves live in the chapters; this record is the audit trail.

## Method

Each claim was put through four passes.

1. **Hypotheses.** Restate the objects the claim quantifies over, and check that the proof uses no property outside them. Where a proof used a stronger hypothesis than the theorem needed, the hypothesis was moved into the proof or the theorem was strengthened.
2. **Exact recomputation.** Every numerical witness was recomputed in exact rational arithmetic from the canonical rules: deck margins summing to $40$, one suit at $12$, the goal suit equal to the colour-mate of the long suit, bonus $B=200-10G$, redemption $r=10$, equal shares. A witness that fails these rules is not a witness.
3. **Finite-grid checking.** Where an object is finite — the transfer table $\varphi$, the pivotal condition, the reachability interval, the parity table — the formula was compared against brute-force enumeration, not against a second symbolic derivation.
4. **Category.** Each claim was labelled *identity*, *probabilistic statement*, *fixed-opponent optimisation* or *equilibrium statement*, and checked against the category its proof actually establishes.

The Lean project was compiled rather than inspected:

```
$ lake build
✔ [29/31] Built Figgie.Sequence (540ms)
✔ [30/31] Built Figgie (177ms)
Build completed successfully (31 jobs).
```

`#print axioms` on `Figgie.stop_loss_dominance`, `Figgie.tilted_sensitivity`, `Figgie.bayes_martingale`, `Figgie.bonus_nonneg_iff` and `Figgie.settle_general_conservation` returns `[propext, Classical.choice, Quot.sound]` for each. The build succeeding is the evidence; the absence of `sorry` is a separate, weaker observation and is not offered as a substitute.

## Defects found and repaired

| Location | Defect | Repair |
| --- | --- | --- |
| `MarketInference.md:62` | The sample-complexity footnote bounded the squared estimation error below by $(\theta-\tfrac12)^2$ on a wrong-side decision. The decision boundary is $\theta_*=b/(a+b)$, not $\tfrac12$. At $r=10$, $B=120$, $p=52$ one has $a=18$, $b=42$, $\theta_*=0.7$; at $\theta=0.65$ a wrong-side decision has $|\hat\theta-\theta|\ge0.05$, so the squared error is at least $0.0025$, while $(\theta-\tfrac12)^2=0.0225$. The asserted bound is false and the rate it would justify is too fast. | Footnote now states the error is at least $(\theta-\theta_*)^2$, matching `MarketInference.md:44`. |
| `Majorization.md:19` | With $x=2$ and $G=10$, the text said rivals $(6,1,1)$ "require three" purchases to be tied. Tying a six needs the focal count to reach $6$, i.e. four purchases from $x=2$. | "require four"; the neighbouring $(4,2,2)\to$ two purchases is unchanged and correct. |
| `AlgebraicEquilibria.md:43` | `\ell=1,qquad` — a missing backslash inside a display, which silently merges the comma and `qquad` and breaks the case split that classifies the costly-mixing row. | `\ell=1,\qquad`. |
| `research/positions/SequenceRisk.md:31` | The \$25 follow-up was reported as surviving distortions up to $\kappa\le4/3$. The criterion is $\mathbb E_0[Y_+]\ge\kappa\,\mathbb E_0[Y_-]$ with $\mathbb E[Y_+]=45/16$ and $\mathbb E[Y_-]=15/4$, so the survivable factor is $3/4$ — the printed $4/3$ is its reciprocal. Since $\kappa\ge1$ throughout, the correct reading is stronger: the follow-up is unprofitable for every admissible distortion. | Prose now states the factor $3/4$ and the stronger conclusion. |
| `proofs/Figgie/Sequence.lean:100` | The same inversion, mirrored: `((1 / 4 : Rat) * 15) / ((1 / 16 : Rat) * 45) = 4 / 3` certified the reciprocal quotient, so the kernel check confirmed the slip instead of catching it. | `((1 / 16 : Rat) * 45) / ((1 / 4 : Rat) * 15) = 3 / 4`; the theorem still closes by `decide +kernel` and the project rebuilds (31 jobs). |
| `Figgie.md:58`, `Research.md:42` | Both described the monograph as ten chapters after the unification phase added five. | Both now say fifteen and name the five. |

A third report was checked and did not survive as a defect. `InventoryConditioning.md` gave the evidence mass as "the sum of the two factorial weights divided by the number of labeled assignments to the remaining hands". With the canonical weight $W(X)=\prod_sd'_s!/\prod_{i,s}X_{is}!$ of `InventorySampling.md:26` this is exactly right: $[W(T)+W(U)]/\mathcal N$ with $\mathcal N=30!/(10!)^3$ evaluates to $17640000/4405553009\approx0.0040$, and the conditional posterior is $4/5$. The report had used the plain tail $\prod_{i,s}1/X_{is}!$ and so divided a mass smaller by $\prod_sd'_s!=5.31\times10^{16}$. The sentence was still ambiguous about which normalization it used, so it now names $d'$ and $\mathcal N$ explicitly; the mathematics is unchanged.

The Sequence defect is the instructive one. Kernel-checked arithmetic witnesses do not protect against a wrong *statement*: `decide +kernel` verifies whatever equation is written. A numeric witness is only as good as the identity it is meant to instantiate, and the identity has to be audited in the prose.

## Witnesses recomputed

| Witness | Where | Recomputed value |
| --- | --- | --- |
| Convex-order reversal | `research/advanced/ConvexOrder.md` Theorem 8 | $M_3\equiv1$ versus $M_1\in\{0,2\}$, both mean $1$; at $p=2$ the calls are $0$ and $\tfrac12$; at $p=1$ they are $0$ and $1$. |
| Non-comparability | same, Theorem 8 | $M_6\in\{0,1,4\}$ with $(3/8,1/2,1/8)$: mean $1$, variance $3/2$; call at $p=3/2$ is $1/4$ versus $5/16$ for $M_1$; at $p=1/2$ it is $11/16$ versus $3/4$. |
| Digital-payoff jump | same, Counterexample 10 | $G=8$, $r=10$, $B=120$, focal holds $3$: rivals $(2,2,1)$ give $\alpha=1$, value $150$; rivals $(3,2,0)$ give a two-way tie, $\alpha=1/2$, value $90$. |
| No complementarity without dependence | same, §7 | $\omega=\sigma_1\sigma_2$ with independent fair bits: $V(\varnothing)=V(\{1\})=V(\{2\})=\tfrac12$, $V(\{1,2\})=1$. |
| Complementarity without independence | `research/advanced/MobiusInformation.md` §3 | $V=T_1T_2$: $v(\{k\})=1/32$, $v(\{1,2\})=3/32$, $\hat v(\{1,2\})=1/32>0$. |
| Substitutability under conditional independence | same | $D$ fair, $V=\mathbf 1_{\{D=A\}}$, conditionally iid signals with $\mathbb P(1\mid A)=9/10$: $\hat v\approx-0.0616<0$. |
| Admissible two-signal correction | same, §4 | $\mathbb E V=5/2$, $\operatorname{Var}V=75/4$; one signal $v(\{1\})=15/8$; two signals $v(\{1,2\})=375/112$; $\hat v=-45/112$. |
| Disconnected fibre | `InventorySampling.md` | Weight ratio $3/3\cdot2/4\cdot2/4=1/4$, posterior $4/5$ vs $1/5$; caps $r+3B/4=100$ and $r+B/2=70$; a price of $90$ earns $(4/5)100+(1/5)70-90=4$. |
| All-tie benchmark | `NoTrade.md` | Cap $r+B(1-1/n)$, floor $r+B/n$, midpoint $r+B/2$: at $n=4$, $B=100$, these are $85$, $35$, $60$, and an outsider loses $25$. |
| Parity table | `research/signals/ParityPosition.md` | All eight rows evaluated; each marker's marginal mean is $r+B/4$, so the third-order expansion is exact, and $A$ loses $10$ in every row. |
| Three-purchase path | `Reachability.md` | Row $(1,2,2,3)$ at \$25 per card: $30+120-75=75$. |
| Four-row inference | `MarketInference.md` four-position parity table | $(2,1,0,0,5)\to r$; $(2,1,0,2,3)\to r+B/2$; $(2,1,2,0,3)\to r+B/2$; $(2,1,1,4,0)\to r$. |
| Transport cliff | `OptimalTransport.md` | Break-even ambiguity $\varepsilon=q-2(p-r-B/2)/B$ from the two named-seller rows $(2,3,2,1)$ and $(2,2,3,1)$, one reassignment apart. |
| Sequence moments | `research/positions/SequenceRisk.md` | $\mathbb E[Y_+]=45/16$, $\mathbb E[Y_-]=15/4$, ratio $3/4$; the \$30 branch $15$ against $5/4$, ratio $12$; the composite $45/4$ against $15/2$, ratio $3/2$. |
| Transfer table | `research/foundations/Valuation.md` | $\varphi$ compared with brute force over all $(x,y,b,\ell)$ with $x,y,b\le6$, $\ell\le3$: no mismatch; the pivotal condition of `Inference.md:57` over the same grid: no mismatch. |

## Hypotheses that are sufficient but not necessary

The review separated what a proof uses from what the theorem statement assumes. Where the gap was closable, the statement was strengthened in the chapter; where it was not, the hypothesis is flagged as sufficient-only.

| Claim | Stated hypothesis | What the proof actually needs |
| --- | --- | --- |
| Convex order, Theorem 2 | equal means plus call dominance at every strike | equal means is needed only for the *converse*; call dominance alone gives dominance for every convex nondecreasing payoff, and the converse is what fails without it. |
| Möbius, Corollary 3 | $\hat v(T)\ge0$ for all $\lvert T\rvert\ge2$ | sufficient only: the second-difference criterion is exact, and the corollary's witness has $\hat v([3])=-1$ with every second difference nonnegative. |
| Dependent signals, Theorem 6 | full support of the deck law | sufficient only: identification is a rank condition on the Gram matrix, and the chapter states the rank form; full support is the easy sufficient route. |
| Belief dynamics, Theorem 9 | continuity of the response in the belief | existence of a consistent belief needs only a fixed point of a map from a compact interval into itself; continuity is used to invoke the intermediate value theorem, and upper hemicontinuity suffices. |
| Transfer networks, Theorem 2 | integer capacities and demands | the cut condition is necessary and sufficient for feasibility by Gale–Hoffman; integrality of the *optimum* is a separate consequence of total unimodularity, not an extra hypothesis. |
| Hilbert spaces, Theorem 6 | $V\ge0$ integrable, unimodal, piecewise $C^1$ | integrability plus monotone convergence gives the price integral; piecewise $C^1$ is needed only for the derivative form and the grid error. |
| Robust duality, Theorem 3 | finite $\Omega$ | finiteness is a convenience; the essential hypothesis is that the moment generating function is finite on a neighbourhood of the relevant $\lambda$, which is what the tail dichotomy isolates. |
| Polyhedral strategy, Theorem 7 | finite action set | finite support is what makes chambers polytopal; the sharp radius $m/\lVert u_a-u_b\rVert_\infty$ uses only the two competing actions. |
| Asymmetric bargaining, Theorem 1 | $C^2$ hazard, full-support density, $v>\bar v$ | the inverse-hazard equation needs differentiability and monotonicity of the virtual value; full support is sufficient for the interiority argument, not necessary for the identity. |
| Policy sensitivity, Theorem 3 | differentiable belief path | only directional differentiability of $W$ at $\mu(0)$ is used. |
| Perturbation theory, Theorem 3 | two actions separated by $m>0$ | the bound is a two-point comparison; no smoothness, no finite action set. |

## Which constants are proved sharp

A bound is called sharp here only when the text exhibits attainment or the exact optimum.

| Bound | Attainment |
| --- | --- |
| Perturbation theory, Theorem 3: $\lVert\mu-\nu\rVert_1\ge m/\lVert\Delta u\rVert_\infty$ | attained with $\Delta u=(c,-c,0,\dots)$ and $\delta=m/(2c)$ mass moved. |
| Polyhedral strategy, Theorem 7: flip iff $\lVert\delta\rVert_1<m/\lVert u_a-u_b\rVert_\infty$ | an equivalence, hence sharp by construction. |
| Hilbert spaces, Corollary 9: grid error $\le\delta^2/8$ | attained at a kink located at a cell midpoint. |
| Transfer networks, Theorem 5: single-seat reachability interval | sharp: the endpoints are attained by explicit allocations. |
| Dependent signals, Theorem 5 | sharp: the residual is the $\ell^2$ norm of the coefficient vector against the pseudoinverse solution. |
| Möbius, Corollary 3 | non-necessity proved by witness, so the corollary cannot be strengthened. |
| Convex order, Corollary 2′ | necessity of equal means proved by the reversal witness. |

Bounds that are *not* claimed sharp are stated as bounds: the payoff error $\max_a\lVert u_a\rVert_\infty(e^r-1)$ of the decision stability radius, the finite-horizon error $nL\varepsilon$ for undiscounted Bellman iteration, and the $\sqrt{2\rho/\lambda_{\max}}$ tube radius of the KL-to-Hilbert comparison. Each is labelled conservative or asymptotic in its chapter.

## Category separation

| Category | Results |
| --- | --- |
| Identities (algebra, no probability) | transfer table and its bounds; conservation $\sum_iU_i=P$; the price integral $\int_0^\infty(J-(EV-p)_+)\,dp=\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$; the dependent Parseval identity; Möbius inversion and Shapley; the Danskin envelope identity; the Schur-complement and normal-cone algebra. |
| Probabilistic statements (any law) | martingale beliefs; the total-variation Lipschitz constant of the binary update; nested-field convex order; Blackwell's theorem; the Dobrushin and Birkhoff contraction rates; Fréchet bounds; the tail dichotomy. |
| Fixed-opponent optimisation | the Bellman recursion of `OptimalStrategy.md`; take-or-pass and regret; the reachability and transport bounds; robust minimax over a finite model set; the entropic break-even radius; the stopping and impulse-control inequalities. |
| Equilibrium statements | last-quote support and price characterization; the five-row paid-reset classification; the pooled-bid and no-trade results; Myerson–Satterthwaite as a cited impossibility; the universal-waiting Nash result, flagged as degenerate; the sequence-form and refinement bounds. |

No result is presented as an equilibrium statement on the strength of a fixed-opponent proof. In particular the robust minimax value of `OptimalStrategy.md` §"Unknown opponents" keeps the adversary's model fixed at the start and is not an equilibrium refinement; the chapter says so.

## Cited versus new

`Advanced.md` §"What is established, what is applied, what is new" carries the classification, with the new results restricted to elementary statements and no priority claimed. The review checked that every "classical" attribution is to a specific named theorem (Hilbert projection, Strassen, Blackwell, Gale–Hoffman, Birkhoff, Dobrushin, Danskin, Hoffman, Berge, Csiszár, Davis) and that no new-result claim rests on one of them.

## Formalisation match

| Lean theorem | Text statement | Match |
| --- | --- | --- |
| `settle_general_conservation` | conservation for any seat list, capacities, redemption vector and share rule summing to one | exact, and strictly more general than the official specialization. |
| `bonus_nonneg_iff` | $B\ge0$ iff $\sum_sr_sd_s\le P$ for any goal total | exact. |
| `stop_loss_dominance` | call dominance at every strike plus equal means implies dominance for every convex piecewise-linear payoff | exact for the finite piecewise-linear class; the general convex case is text-only. |
| `tilted_sensitivity` | $\partial_\varepsilon\mathbb E_{\theta+\varepsilon\xi}[f]=\operatorname{Cov}_\theta(f,\xi)$ at $\varepsilon=0$ | exact as a finite difference identity; the derivative statement is text-only. |
| `bayes_martingale` | $\mathbb E[\text{posterior}]=\text{prior}$ for any finite signal list | exact. |
| `sequence_selection_ratios` | the three survival ratios of the sequence policy | exact after the repair above; the third and first conjuncts were already correct. |

The formalisation covers finite algebra and finite probability only. Coupling theory, non-finite supports, max-flow integrality, Myerson–Satterthwaite, Hilbert's projective metric (it needs a real logarithm), and every derivative statement are outside the Lean project, which has no measure theory and no real analysis. Each chapter says which of its results are checked and which are not; none claims a formalisation it does not have.

## What this review does not establish

- It does not re-prove the cited classical theorems. Where a chapter invokes Strassen, Birkhoff, Gale–Hoffman, Danskin, Berge or Csiszár, the review verified that the hypotheses of the cited theorem are met, not that the theorem is true.
- It does not certify the continuous-time models beyond their displayed formulas: the verification conditions of `research/resets/Filtering.md` are stated for a bounded candidate value function, and no claim is made that such a candidate exists for an unrestricted kernel.
- It does not settle the open problems listed in `Advanced.md`: equilibrium existence over the full tuple, the multiplicity count behind the two-belief example, integrality under a digital objective, the non-degenerate Fisher–Rao domain, and a Lipschitz rate for the equilibrium correspondence.
