# Figgie strategy playbook

Use the [canonical parameters and constraints](Figgie.md) and the information available at the action. Expected net chips is the default objective. The [official rules](RULES.md) supply the standard parameter specialization.

## Strategy families

| Decision | Playbook | What to calculate |
| --- | --- | --- |
| You face an executable quote and it is the last relevant action | [Take or hit a terminal quote](strategies/terminal-trades.md) | Conditional payout change against the named counterparty and the signed cash payment. |
| You control the price and someone else controls the fill | [Post or penny a quote](strategies/post-quotes.md) | Fill probability, fill-selected value, and which fills change after repricing. |
| The current trade opens or closes a path to a better position | [Build a position or wait](strategies/continuation.md) | Reachable positions by seller, cash, and continuation values after taking or passing. |
| An outstanding order can erode your lead | [Clear the book to defend a position](strategies/defensive-resets.md) | The payout at risk and the change in rival fill probability after the reset. |
| A new observation could change a later action | [Pay for information](strategies/information.md) | The improvement in later decisions after seeing the observation, including the cost of obtaining it. |
| Others can infer your position from your price or action | [Signal or protect private information](strategies/strategic-signaling.md) | How their response changes, what the signal costs, and which types would imitate it. |
| The preferred action depends on uncertain opponent behavior | [Choose a policy across opponent models](strategies/robust-play.md) | Sensitivity of one trade or the worst-case value of a contingent policy over the stated models. |

The terminal and quote-pricing rules solve the stated final-fill decision. Continuation, reset, and acquisition values use specified response laws. Signaling and robust play give equilibrium or worst-case results for the protocols and opponent models in their evidence sections.

The [unified mathematical strategy](OptimalStrategy.md) gives the finite-horizon decision theorem, the exact conditions for reducing it to each regime, and the separate requirements for equilibrium and robust play.

## The six mathematical families

The playbook above is organised by decision. The research is organised by mathematical object, and the two groupings meet at the decision rule. For each family this section gives the objective, the assumptions under which the general result holds, the exact formulas, the thresholds they produce, when optimality holds, when it fails, and the robustness guarantee. Proofs are not repeated: each entry points at its authoritative location.

### Information

**Objective.** The posterior over the hidden world, and how fast it responds to evidence.

**Assumptions.** A finite world $\Omega$, a likelihood $L$ with $L_\omega>0$ on the support, a prediction step that may be a positive operator.

**Formulas.** Odds multiply and log-odds translate under a likelihood ([Belief dynamics](research/advanced/BeliefDynamics.md) Theorem 1); the update is an exact isometry of Hilbert's projective metric (Theorem 6), which is why log-ratio coordinates are the natural state for filtering; the binary map has exact total-variation Lipschitz constant $\max\{\ell,\ell^{-1}\}$ ([Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 6), so it is *not* globally nonexpansive; for a general finite $\Omega$ the constant is $M_L/m_L$ and the composite filter contracts at $(M_L/m_L\cdot\delta(P))^t$ (Corollary 7), the prediction step contracting at the Dobrushin coefficient $\delta(P)$.

**Thresholds.** The filter forgets the prior iff $\delta(P)<1$; the composite bound improves only when $M_L/m_L\cdot\delta(P)<1$, and the chapter states the regime in which it genuinely grows.

**Failure modes.** A state-independent observation carries no information and must not be used ([Belief dynamics](research/advanced/BeliefDynamics.md) Theorem 12). Without a mixing prediction step, projective distance is preserved rather than contracted ([Obstruction 16](research/advanced/ProjectiveGeometry.md)), so no forgetting is available. Log-likelihood increments are neither independent nor identical unless the state and the evidence law make them so; no chapter assumes it.

**References.** [Inference](research/foundations/Inference.md), [Market inference](MarketInference.md), [Inventory conditioning](InventoryConditioning.md), [Dependent signals](research/advanced/DependentSignals.md), [Fourier signals](research/signals/FourierSignals.md).

### Valuation

**Objective.** The expected settlement of a position: $U_i(D,K)=\sum_sr_s(D)K_{is}+B(D)\alpha_i(D,K)$.

**Assumptions.** Nonnegative redemptions, a bonus pool $B=P-\sum_sr_sd_s\ge0$, an admissible share rule $\alpha\in\Delta(I)$.

**Formulas.** Conservation $\sum_iU_i=P$ for any seat list, capacities and share rule ([`settle_general_conservation`](proofs/Figgie/General.lean)); the price-integrated value identity $\int_0^\infty(J_{\mathcal G}(p)-(\mathbb E V-p)_+)\,dp=\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$ ([Hilbert spaces](research/advanced/HilbertSpaces.md) Theorem 6); the grid identity with uniform error at most $\delta^2/8$ (Theorems 7–8, Corollary 9); call dominance at all strikes plus equal means equivalent to dominance for every convex payoff ([Convex order](research/advanced/ConvexOrder.md) Theorem 2); the exact directional sensitivity of the optimised value and its one-sided derivatives ([Policy sensitivity](research/advanced/PolicySensitivity.md) Theorems 1–2).

**Thresholds.** A transaction is worth taking iff its conditional payoff change exceeds the signed cash paid, at the belief current at the action; the boundary is the tie set of the action menu.

**Failure modes.** The bonus is digital, so no convex-order comparison ranks it ([Convex order](research/advanced/ConvexOrder.md) Counterexample 9); a single payoff's dominance forces nothing (Theorem 6); the goal-suit marginal is a push-forward on $\Delta_4$, not $\mathbb E[d_s]/40$ ([Möbius information](research/advanced/MobiusInformation.md) §5).

**References.** [Valuation](research/foundations/Valuation.md), [Benchmarks](Benchmarks.md), [Bargaining](Bargaining.md), [Coalition externalities](CoalitionExternalities.md).

### Feasibility

**Objective.** Which inventories are attainable and at what cost.

**Assumptions.** Integer prices and unit transactions for the integer results; arbitrary directed edges for the flow results; a monotone rival supply schedule for the affordability results.

**Formulas.** Feasibility is exactly the family of cut conditions ([Transfer networks](research/advanced/TransferNetworks.md) Theorem 1, and Theorem 3's single-set certificate); the fixed-target problem has an integral optimum (Theorem 2) because the incidence matrix is totally unimodular; the single-seat reachability interval is sharp (Theorem 5); attainable inventory under a budget is $\Phi(p)=K_i+\min\{\lfloor H/p\rfloor,S(p)\}$ (Theorem 8), quasiconcave in $p$ under a monotone supply schedule; the deck-composition and hidden-world simplices have dimensions $3$ and $\lvert\Omega\rvert-1$ ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md) §1).

**Thresholds.** The expenditure threshold for a target $h$ is the $h$-th order statistic of rival reserves (Theorem 6); the purchase threshold under a digital objective is a step condition in $p$ ([Obstruction 9](research/advanced/TransferNetworks.md): buy three iff $p\le50$ in the worked case).

**Failure modes.** Integrality is a statement about a linear objective with a fixed right-hand side; it does not survive a nonlinear bonus (Theorem 4), leader constraints or timing (Obstruction 10), and reachability is not transitive (Obstruction 11). The digital objective is non-concave, so the exchange argument behind the integrality theorem does not apply.

**References.** [Reachability](Reachability.md), [Majorization](Majorization.md), [Tropical reachability](research/positions/TropicalReachability.md), [Accumulation bounds](research/positions/AccumulationBounds.md).

### Robustness

**Objective.** How far the preferred decision can move when the belief or the model is wrong.

**Assumptions.** Strictly positive nominal belief; a contrast $G$ with both signs for the finite-radius results; a bounded ambiguity radius of the stated type.

**Formulas.** Six geometries, each with the strongest available characterisation ([Decision robustness](research/advanced/DecisionRobustness.md)):
1. Hilbert projective: the exact radius to make a profitable transaction marginal is $R_H(G;\mu)=\log(A/B)$ with $A=\mathbb E_\mu[G_+]$, $B=\mathbb E_\mu[G_-]$, infinite when $B=0<A$ (Theorem 2); the least favourable posterior is explicit (Theorem 4); the guaranteed value over a ball is an exact minimum over the $N+1$ ordered payoff prefixes (Theorem 6), with the closed bound $e^{-r}(A-e^rB)$ valid only for $r\le\log(A/B)$ (Corollary 6a).
2. Total variation: the decision-boundary distance is $m/\operatorname{osc}(d)$ exactly under a capacity condition and otherwise the transportation optimum ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md) Theorem 6).
3. Kullback–Leibler: the four-regime formula for the distortion that breaks a profitable trade ([Entropic robustness](research/advanced/EntropicRobustness.md) Theorem 3); the robust value is convex and the discount concave, with the reverse statements false (Corollary 10, [Robust duality](research/advanced/RobustDuality.md) Theorem 4).
4. Euclidean: $m/\lVert\tilde d\rVert_2$ in the affine hull when the projection stays in the simplex (Theorem 6(5) of [Polyhedral strategy](research/advanced/PolyhedralStrategy.md)).
5. Wasserstein and 6. Fisher–Rao: exact on a binary support (Theorem 10 of [Decision robustness](research/advanced/DecisionRobustness.md)), open in general ([OpenProblems](OpenProblems.md) §8).

**Thresholds.** An action $a$ that is optimal at the nominal belief is optimal at *every* belief in the closed ball of radius $r$ iff $r\le R_{\mathrm{val}}(a,\mu)=\min\{R_H(u_a-u_b;\mu):u_b\ne u_a\}$ (Corollary 7) — the inequality is not strict, because at $r=R_{\mathrm{val}}$ the least favourable posterior is a tie, not a reversal; strict optimality over the ball needs $r<R_{\mathrm{val}}$ and no second label carrying $a$'s payoff vector. Without the nominal-optimality premise the threshold is meaningless, since a strictly dominated action has $R_{\mathrm{val}}=0$. Under an entropic budget the trade survives iff $\rho<\rho^\ast(G)$.

**Failure modes.** Ambient duality radii are lower bounds on belief distances, never the radius itself ([Polyhedral strategy](research/advanced/PolyhedralStrategy.md) Theorem 7); a radius against one rival is not the radius against all rivals; projective distance is invariant under a likelihood, so it cannot see a change that total variation does.

**References.** [Optimal transport](OptimalTransport.md), [Partial identification](PartialIdentification.md), [Robust play](strategies/robust-play.md), [Projective geometry](research/advanced/ProjectiveGeometry.md).

### Dynamic optimality

**Objective.** When to buy, sell, quote, wait, accumulate, disclose or intervene.

**Assumptions.** A finite horizon (Figgie has no discounting); a stated quote or reset kernel for the continuation values.

**Formulas.** The finite-horizon decision theorem and its regime reductions in [Optimal strategy](OptimalStrategy.md); Bellman's operator is a $\beta$-contraction, and without discounting the horizon error is linear, $nL\varepsilon$, not geometric ([Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 9); the price-integrated value of an observation for a convex payoff ([Hilbert spaces](research/advanced/HilbertSpaces.md) Theorem 6); the optimal-stopping and impulse-control inequalities ([Martingales](Martingales.md), [Research](Research.md)).

**Thresholds.** Take the quote iff the continuation value of the resulting position is no lower; reset iff the at-risk payout exceeds the change in rival fill probability; pay for an observation iff the improvement in later decisions exceeds its cost.

**Failure modes.** The nominal value of a transaction is a martingale in the posterior, so an observation has no value unless the *action* can change ([`bayes_martingale`](proofs/Figgie/Belief.lean)); no geometric convergence rate is available without discounting; a threshold computed at the nominal belief is not robust without a radius from the previous family.

**References.** [Sequences](Sequences.md), [Regimes](Regimes.md), [Market reset](research/resets/Defense.md), [Filtering](research/resets/Filtering.md).

### Strategic equilibrium

**Objective.** What happens when every seat adapts.

**Assumptions.** A stated protocol (last quote, two windows, paid reset) or a finite stage game with a finite evidence kernel.

**Formulas.** Existence of an equilibrium-consistent belief by Kakutani on the *strategy* simplex ([Belief dynamics](research/advanced/BeliefDynamics.md) Theorem 9); uniqueness under a contraction on the composite map (Theorem 10); the last-quote support and price characterisation ([Equilibria](research/foundations/Equilibria.md)); the two-window and paid-reset classifications ([Common information](CommonInformation.md), [Strategic signals](StrategicSignals.md)); unilateral-deviation bounds ([Equilibrium refinements](EquilibriumRefinements.md)); the impossibility side ([No trade](NoTrade.md), and Myerson–Satterthwaite as cited in [Asymmetric bargaining](research/advanced/AsymmetricBargaining.md) Theorem 8).

**Thresholds.** The support of a last-quote equilibrium is the set of prices at which no rival can profitably undercut given the induced belief; the paid-reset classification is a finite table of regimes.

**Failure modes.** Fixed-opponent optimisation is not equilibrium analysis ([Policy sensitivity](research/advanced/PolicySensitivity.md) §6); off-path beliefs are needed and are not supplied by the existence theorem; the equilibrium correspondence is upper hemicontinuous but has no Lipschitz rate ([Perturbation theory](research/advanced/PerturbationTheory.md) Theorem 10); multiplicity is genuine, with two consistent beliefs exhibited at one discontinuity (Theorem 11).

**References.** [Algebraic equilibria](AlgebraicEquilibria.md), [Repeated games](RepeatedGames.md), [Equilibrium refinements](EquilibriumRefinements.md), [OpenProblems](OpenProblems.md) §5–§6.

## When several families apply

Use the same starting information, cash, and passing alternative for every candidate. A single execution can change inventory, cancel a rival order, and change what both sides learn. Evaluate the resulting branches together. Counting each effect separately can count the same settlement chips twice.

For a worthless-card purchase, ask where the value comes from. Canceling an order belongs under [defensive resets](strategies/defensive-resets.md). Learning from reposts belongs under [information acquisition](strategies/information.md). Making your later quote credible belongs under [strategic signaling](strategies/strategic-signaling.md).

## Shared foundations and evaluation

| Need | Reference |
| --- | --- |
| Goal-suit posterior and seat-by-seat trade ledger | [Inference and evidence](research/foundations/Inference.md#the-opening-posterior) |
| Leader gap, lock, tie size and viable endpoints | [Position and table-size regimes](Regimes.md) |
| What quote evidence identifies and how to condition on it | [Market inference](MarketInference.md) · [Inventory conditioning](InventoryConditioning.md) · [Selective probes](PartialIdentification.md) |
| Exact opening expected values by action and price | [Opening quote models](Benchmarks.md) |
| Equilibrium of a stated protocol | [Last-quote games](research/foundations/Equilibria.md#equilibrium-of-a-last-quote) · [Two-window trading](CommonInformation.md) · [Paid-reset equilibrium](StrategicSignals.md) |
| Continuous-time filtering and reset models | [Quote-reset research](Research.md) |
| Inventory targets, constrained accumulation and concentration | [Reachability](Reachability.md) · [Majorization](Majorization.md) · [Tropical reachability](research/positions/TropicalReachability.md) |
| Reservation prices, participation and parties bearing the loss | [Bargaining](Bargaining.md) · [Coalition externalities](CoalitionExternalities.md) · [No-trade](NoTrade.md) |
| When to wait or pay for an observation | [Martingales and stopping](Martingales.md) · [Information synergy](InformationSynergy.md) |
| Which combinations of quote cues matter | [Fourier analysis](research/signals/FourierSignals.md) · [Three-mark Figgie example](research/signals/ParityPosition.md) |
| Sensitivity to posterior error | [Optimal transport](OptimalTransport.md) |
| Decision robustness across six geometries | [Decision robustness](research/advanced/DecisionRobustness.md) · [Entropic robustness](research/advanced/EntropicRobustness.md) · [Projective geometry](research/advanced/ProjectiveGeometry.md) |
| Equilibrium regions, refinement and deviation bounds | [Algebraic equilibria](AlgebraicEquilibria.md) · [Equilibrium refinements](EquilibriumRefinements.md) |
| Learning and incentives across rounds | [Repeated games](RepeatedGames.md) |
| Open mathematical problems and their obstructions | [OpenProblems](OpenProblems.md) |

## Lean modules

Run **lake build** from the repository root. [The umbrella module](proofs/Figgie.lean) imports the following components.

| Module | Scope |
| --- | --- |
| [Rules](proofs/Figgie/Rules.lean) | Suits, decks, bonus sizes, prior. |
| [Inference](proofs/Figgie/Inference.lean) | Pascal and Vandermonde, suit-swap likelihood order, prior-weighted finite means and ledger feasibility. |
| [Settlement](proofs/Figgie/Settlement.lean) | Arbitrary pool and redemption conservation, share invariance, strict locks, pivotal criteria and parity. |
| [Decision](proofs/Figgie/Decision.lean) | Take or pass, regret, selection sensitivity, pennies, Bellman verification. |
| [Opening](proofs/Figgie/Opening.lean) | Heterogeneous slot allocations with exact support and normalization, weighted recurrence and named quote moments. |
| [Examples](proofs/Figgie/Examples.lean) | Worked positions and card bundles. |
| [Equilibrium](proofs/Figgie/Equilibrium.lean) | Symbolic last-ask and fixed-fill price inequalities, with a parameterized settlement witness. |
| [Benchmarks](proofs/Figgie/Benchmarks.lean) | Nonnegativity of joint quote-cell regret for any finite experiment and randomized decision rule; no bound on its size. |
| [Sequence](proofs/Figgie/Sequence.lean) | Symbolic follow-up and survival thresholds with a computed continuation witness. |
| [MarketReset](proofs/Figgie/MarketReset.lean) | Optimal timed resets, reposting, and exact hazard examples. |
| [OrderFlow](proofs/Figgie/OrderFlow.lean) | Timing-based inference, probe thresholds, and the effect of seller repricing. |
| [Signaling](proofs/Figgie/Signaling.lean) | Symbolic sender and receiver thresholds with a costly-reset settlement witness. |
| [Identification](proofs/Figgie/Identification.lean) | Exact cue interaction and the value of joint observation. |
| [Robustness](proofs/Figgie/Robustness.lean) | Exact guarantees under persistent and branch-specific ambiguity. |
| [InventoryFiber](proofs/Figgie/InventoryFiber.lean) | Disconnected quote-conditioned support and its pricing effect. |
| [LikelihoodBounds](proofs/Figgie/LikelihoodBounds.lean) | Minorization for an independent inventory proposal. |
| [ContinuationExternality](proofs/Figgie/ContinuationExternality.lean) | Symbolic markup and tick bounds with two-window settlement witnesses. |
| [PartialIdentification](proofs/Figgie/PartialIdentification.lean) | Finite payoff certificate, binary intervals and probe thresholds. |
| [Reachability](proofs/Figgie/Reachability.lean) | Bounded integer allocation, mandatory-sale inequalities, sorted-prefix feasibility. |
| [Bargaining](proofs/Figgie/Bargaining.lean) | Pooled-bid thresholds, allocation incentives, minimum payments, reset incentives. |
| [InformationValue](proofs/Figgie/InformationValue.lean) | Positive-part identity and weighted binary signal refinement. |
| [Transport](proofs/Figgie/Transport.lean) | Linear bound on the total transport gain from a uniform per-move slope bound, a cancellation showing the bound is attained, and one computed payout witness. |
| [FourierSignals](proofs/Figgie/FourierSignals.lean) | Signed posterior margin value and integrated binary signal variance, plus two computed parity witnesses. |
| [Sums](proofs/Figgie/Sums.lean) | List sum algebra and dot-product linearity shared by the quantitative modules. |
| [General](proofs/Figgie/General.lean) | Settlement conservation, payout and pivotal gain for arbitrary seats, capacities, goal totals, redemption vectors and share rules; prior-weighted average bounds. |
| [ConvexOrder](proofs/Figgie/ConvexOrder.lean) | Call dominance at every strike plus equal means implies dominance for every convex piecewise-linear payoff, with the converse instantiation. |
| [Covariance](proofs/Figgie/Covariance.lean) | Exact linear-tilt sensitivity: the tilted expectation moves by ε times the covariance and the tilted score by ε times the Fisher information. |
| [Belief](proofs/Figgie/Belief.lean) | Bayes consistency as a martingale identity, and posterior normalization for arbitrary finite signal sets. |
| [Projective](proofs/Figgie/Projective.lean) | Projective break-even for an arbitrary finite state list: a likelihood reweighting with factor in [1, r] keeps the payoff above A − rB, the extremal reweighting attains it, and the transaction is exactly marginal at rB = A. |
