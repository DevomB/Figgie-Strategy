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
| Equilibrium regions, refinement and deviation bounds | [Algebraic equilibria](AlgebraicEquilibria.md) · [Equilibrium refinements](EquilibriumRefinements.md) |
| Learning and incentives across rounds | [Repeated games](RepeatedGames.md) |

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
