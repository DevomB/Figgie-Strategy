# Figgie-Strategy

A mathematical monograph on Figgie — the four- or five-seat trading game with unequal suit inventories, a settlement bonus and a finite trading horizon — and on the class of finite-horizon trading games it belongs to. The repository is research mathematics plus a Lean proof library. It contains no game engine, no simulator, no bot, no reinforcement-learning agent and no trading infrastructure, by design.

## What is here

| Part | Contents |
| --- | --- |
| [Advanced monograph](Advanced.md) | The spine: sixteen research chapters, their weakest hypotheses, their obstructions, and what is machine-checked. |
| [Canonical model](Figgie.md) | The parameter tuple $\Gamma=(I,S,D,N,h,X,K,\Delta,C,a,P,g,r,\alpha,\mu_0,\sigma_{-i},Q,R,\mathcal A,p)$, the admissibility conditions, and the official specialization as a single point of it. |
| [Strategy synthesis](Strategy.md) | The playbook by decision, and the same research organised into six mathematical families: information, valuation, feasibility, robustness, dynamic optimality, strategic equilibrium. |
| [Peer review record](PeerReview.md) | The audit trail: disposition of two external reviews, every repaired defect with file and theorem, witnesses recomputed, sufficient-but-not-necessary hypotheses, sharpness ledger, formalisation match. |
| [Open problems](OpenProblems.md) | Eleven unresolved questions with their partial results and the precise obstruction. |
| [Proofs](proofs/Figgie.lean) | 29 Lean modules, 184 theorems and lemmas, no `sorry`. |

## Reading order

The documents are written to be read in this order; each stage depends on the ones before it.

1. [Foundations](Figgie.md) — the game, the admissibility conditions, the official constants.
2. [Probability and inventory inference](research/foundations/Inference.md) — the opening posterior, seat-by-seat evidence, [conditioning](InventoryConditioning.md), [sampling](InventorySampling.md).
3. [Terminal and continuation valuation](research/foundations/Valuation.md) — settlement, the bonus, continuation values, [optimal stopping](Martingales.md).
4. [Inventory reachability](Reachability.md) — [transfer networks](research/advanced/TransferNetworks.md), [majorization](Majorization.md), [tropical reachability](research/positions/TropicalReachability.md).
5. [Information theory and filtering](research/advanced/BeliefDynamics.md) — [belief dynamics](research/advanced/BeliefDynamics.md), [projective geometry](research/advanced/ProjectiveGeometry.md), [dependent signals](research/advanced/DependentSignals.md).
6. [Mathematical economics](research/advanced/AsymmetricBargaining.md) — [bargaining](Bargaining.md), [coalition externalities](CoalitionExternalities.md), [no trade](NoTrade.md).
7. [Robust optimisation and geometry](research/advanced/DecisionRobustness.md) — [decision robustness](research/advanced/DecisionRobustness.md), [entropic robustness](research/advanced/EntropicRobustness.md), [robust duality](research/advanced/RobustDuality.md), [polyhedral strategy](research/advanced/PolyhedralStrategy.md).
8. [Stochastic control](OptimalStrategy.md) — [sequences](Sequences.md), [market resets](research/resets/Defense.md), [filtering](research/resets/Filtering.md).
9. [Strategic equilibrium](research/foundations/Equilibria.md) — [common information](CommonInformation.md), [repeated games](RepeatedGames.md), [equilibrium refinements](EquilibriumRefinements.md).
10. [Unified strategy theory](Strategy.md) — the six families and the decision rules they imply.

## Principal contributions

- **Exact Hilbert-projective decision robustness.** For a strictly positive nominal posterior and a transaction with expected gain $A=\mathbb E_\mu[G_+]$ and loss $B=\mathbb E_\mu[G_-]$, the minimum projective distortion that makes the transaction non-profitable is $R_H(G;\mu)=\log(A/B)$ when $A>B>0$, $0$ when $A\le B$, and $+\infty$ when $A>0$, $B=0$; the least favourable posterior is explicit, and the guaranteed value over a ball of radius $r$ is an exact minimum over the $N+1$ ordered payoff prefixes ([Decision robustness](research/advanced/DecisionRobustness.md), with the finite-arithmetic core in [`Projective.lean`](proofs/Figgie/Projective.lean)).
- **A robustness dictionary.** The same question — how far must the belief move before a decision reverses — answered in six geometries, exactly where an exact answer exists and with the obstruction stated where it does not ([Decision robustness](research/advanced/DecisionRobustness.md) §6, [OpenProblems](OpenProblems.md) §8).
- **Corrected Bayesian sensitivity.** Bayesian updating is an isometry of Hilbert's projective metric, is not non-expansive in total variation, and has exact binary Lipschitz constant $\max\{\ell,\ell^{-1}\}$; the general finite bound is $M_L/m_L$ ([Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 6, [Belief dynamics](research/advanced/BeliefDynamics.md) Theorems 2 and 6).
- **A general parameterized model.** Settlement conservation, the bonus condition $B\ge0$, pivotal gains, opening slot allocations and reachability are proved for arbitrary finite seat sets, capacities, deck compositions, priors, redemption vectors and share rules; the official game is an instantiation ([General.lean](proofs/Figgie/General.lean), [Advanced.md](Advanced.md) §"Official Figgie versus its extensions").
- **A documented correction phase.** Two external reviews produced more than twenty findings; each is repaired with the file and theorem named, or rebutted with the computation that shows it was not a defect ([PeerReview.md](PeerReview.md)).

## Formal verification

```
$ cd proofs && lake build      # or: lake build from the repository root
Build completed successfully (32 jobs).
```

- Toolchain: `leanprover/lean4:v4.31.0`, pinned in [`lean-toolchain`](lean-toolchain); no external Lake dependency.
- 29 modules under [`proofs/Figgie/`](proofs/Figgie), 184 theorems and lemmas, no `sorry` and no `admit`.
- `#print axioms` on the principal theorems returns only `propext`, `Classical.choice`, `Quot.sound`.
- What is formalised: finite algebra, finite probability, arrow and utility algebra for arbitrary seat lists, call-payoff dominance, exact covariance identities, Bayes consistency as a martingale identity, and the projective break-even theorem.
- What is not: measure theory, real analysis, derivatives, non-finite supports, coupling theory, max-flow integrality, and Hilbert's projective metric in its metric form (it needs a real logarithm). Each chapter states which of its results are checked.

Absence of `sorry` is not offered as evidence of mathematical correctness: the build is reported as the verification it is, and the prose claims are audited in [PeerReview.md](PeerReview.md).

## Limitations

- The monograph does **not** solve unrestricted Figgie and does **not** establish full-game game-theoretic optimality. It contains exact results for stated protocols and exact bounds for stated constraints; those are not a global optimality proof.
- Equilibrium results are existence and characterisation for specific protocols, plus one two-belief multiplicity example; equilibrium existence over the full parameter tuple is open ([OpenProblems](OpenProblems.md) §5).
- Numerical values in the documents are witnesses, counterexamples or verification cases for general formulas, never instance-specific derivations standing in for theory.
- Two reviewed robustness questions — analytic Wasserstein and Fisher–Rao radii for general support, and a Danskin subdifferential for the robust value — are unresolved and recorded as such rather than approximated.

## Repository layout

```
Figgie.md            canonical model and admissibility
Advanced.md          monograph spine: chapters, hypotheses, obstructions
Strategy.md          decision playbook + six mathematical families
PeerReview.md        audit trail of both external reviews
OpenProblems.md      unresolved questions with obstructions
RULES.md             the official game rules, as data
research/advanced/   16 research chapters
research/foundations/ valuation, inference, equilibria
research/positions/  reachability, sequence risk, opening geometry
research/signals/    Fourier and parity analyses
research/resets/     filtering, defence, probes
strategies/          one note per operational decision family
proofs/              Lean 4 library (29 modules)
```
