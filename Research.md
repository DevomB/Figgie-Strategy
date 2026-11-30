# Research map and scope

The [canonical model](Figgie.md) supplies notation, admissibility and the official specialization. The [strategy reference](Strategy.md) maps every decision and Lean module to its mathematical result.

A reset can delay a rival fill or generate action-relevant evidence. The survival and signed-density formulas give the exact fee and time thresholds under their specified response laws. [Defended order model](research/resets/Defense.md) · [Probe model](research/resets/Probe.md).

The follow-on studies derive a [strategic signaling equilibrium](StrategicSignals.md), show [what marginal order flow can identify and how persistent opponent types change robust value](MarketInference.md), and construct a [disconnected inventory posterior](InventorySampling.md).

The [defensive reset](strategies/defensive-resets.md) and [information acquisition](strategies/information.md) pages give the two corresponding decision rules.

<a name="treat-waiting-as-an-observation"></a>
<a name="write-the-reset-as-a-stopping-problem"></a>

- [Quote arrivals, silence and impulse control](research/resets/Filtering.md#treat-waiting-as-an-observation)

<a name="a-reset-that-delays-a-rival-fill"></a>
<a name="require-a-repost-and-then-a-fill"></a>

- [Using a quote reset to delay a rival fill](research/resets/Defense.md#a-reset-that-delays-a-rival-fill)

<a name="a-reset-that-buys-information"></a>
<a name="charge-for-revealing-the-probe"></a>
<a name="let-the-seller-consent-in-every-world"></a>

- [Using a quote reset to buy information](research/resets/Probe.md#a-reset-that-buys-information)

<a name="inference-from-the-duration-of-each-book-state"></a>

- [Inference from the duration of each book state](research/resets/Filtering.md#inference-from-the-duration-of-each-book-state)


## Scope and formal verification

| Area | Results and audit disposition |
| --- | --- |
| Rules, definitions and opening laws | The official constants are localized in the [official specialization](Figgie.md#official-specialization), [public rules](RULES.md) and proof witnesses. The foundation and [deal law](research/foundations/Inference.md) cover arbitrary admissible capacities and suit sizes. Unequal-capacity slot coefficients and strategic likelihoods replace separate opening derivations. |
| Settlement, pricing and benchmarks | The [transfer cells](research/foundations/Valuation.md), [position regimes](Regimes.md), [ranking geometry](research/positions/OpeningGeometry.md), [price functions](Benchmarks.md) and [quote likelihood formula](research/opening/BenchmarkMethod.md) replace opening censuses and selected price sweeps. Conditional loss probabilities and bounds remain available under any specified quote law. |
| Accumulation and defensive action | The [integer reachability interval](Reachability.md), [majorization](Majorization.md) and [tropical envelope](research/positions/TropicalReachability.md) are preserved. [Acquisition bounds](research/positions/AccumulationBounds.md), [two-window thresholds](Sequences.md), [risk](research/positions/SequenceRisk.md) and [reset defense](research/positions/SequenceDefense.md) use the same settlement and feasibility tests. |
| Strategic interaction | The [last-quote support theorem](research/foundations/Equilibria.md), [signaling strata](AlgebraicEquilibria.md), [paid-reset witness](StrategicSignals.md), [bargaining](Bargaining.md), [coalitions](CoalitionExternalities.md) and [no-trade](NoTrade.md) distinguish bilateral consent, aggregate surplus and equilibrium. The [public filter](CommonInformation.md), [sequence-form bounds](research/foundations/Equilibria.md#a-finite-model-for-active-play) and [refinement bounds](EquilibriumRefinements.md) retain full deviation incentives. |
| Information and ambiguity | [Conditioning](InventoryConditioning.md) preserves the row-factorized recurrence and extends equivariance. [Inventory sampling](InventorySampling.md) derives cycle and support connectivity and preserves the disconnected witness. [Partial identification](PartialIdentification.md), [market inference](MarketInference.md) and [transport](OptimalTransport.md) give sharp certificates for finite ambiguity. [Martingale stopping](Martingales.md), [synergy](InformationSynergy.md), [Fourier and channel spectra](research/signals/FourierSignals.md), [parity](research/signals/ParityPosition.md) and [repeated inference](RepeatedGames.md) quantify what an observation buys. |
| Continuous time | The [marked filter](research/resets/Filtering.md) retains survival and mark likelihoods, adds hidden transitions, and gives sufficient verification conditions. [Defensive schedules](research/resets/Defense.md) and [timed probes](research/resets/Probe.md) derive analytic regions under explicit hazards. |
| Strategy and Lean | [The strategy reference](Strategy.md) connects each of the seven action notes to its theorem and each Lean module to its scope. Kernel-checked arithmetic witnesses are used for specific settlement realizations, including disconnected support, complementarity, parity and selected paths. They do not supply premises for the general probability, valuation or equilibrium theorems. |

The Lean project checks Pascal and Vandermonde, unequal-capacity allocation support and normalization, weighted recurrences, settlement conservation and transfer lemmas, decision and regret inequalities, finite payoff certificates, reachability sublemmas and parameterized thresholds. It also checks listed finite witnesses. Labeled-deal counting and the multivariate generating functions, general equilibrium existence and consistency, transport and robust-policy duality, Markov-basis connectivity, and continuous-time verification are mathematical proofs in the text. A passing build does not by itself verify those arguments.

### Precise obstructions and open problems

- **Official market equilibrium from public rules.** Timing, priority, execution information and credit details are incomplete in the public specification. They are among the parameters of the extensive form. Even compact price intervals can fail to yield a maximizing action at a strict acceptance discontinuity. Finite perfect-recall existence and finite support classification apply to specified games. An unrestricted continuous-time equilibrium theorem would require an independently justified strategy space, information structure, regularity and a solution concept at nearly simultaneous executions. [Refinement and existence](EquilibriumRefinements.md).
- **A scalar probability, concentration ranking or seat count as a sufficient price statistic.** The piecewise trade cells distinguish named sellers even for equal sorted holdings. Public histories with the same inventory posterior can lead to different quote laws. A larger table without a specified capacity/deal coupling has no intrinsic valuation order. [Majorization](Majorization.md) · [Public-state counterexample](CommonInformation.md#when-the-belief-vector-is-insufficient) · [Seat splitting](Regimes.md#table-size-as-an-operation-on-the-deal).
- **Unfactored priors and quote likelihoods.** Two laws with identical marginal cues can place the same quote on opposite sides of break-even. Row local likelihoods justify products and the residual recurrence. Arbitrary hard information can yield disconnected support, and arbitrary persistent ambiguity defeats independent branchwise minimization. Use the full weighted coefficient representation or the stated sharp bounds. [Finite identification](PartialIdentification.md) · [Disconnected support](InventorySampling.md#three-local-quotes-can-disconnect-the-global-posterior).
- **An allocation-independent bonus regime.** With two players and a positive bonus, an admissible allocation function can award the whole bonus to one player exactly on any stipulated subset of feasible inventories and to the other player elsewhere. That freedom can reverse the rankings of arbitrary inventories. Conservation and difference formulas apply to all such functions. Winner thresholds, concentration and monotonicity require structural assumptions on the allocation rule. [General settlement](Figgie.md#settlement-and-objective) · [Equal-split regimes](research/foundations/Valuation.md#unit-purchase-and-sale-regimes).
- **A universal intervention or cooperation threshold in quoted price alone.** The additive price cutoff assumes a fixed continuation and feasibility law. Prices can signal a type or cross a future credit threshold. A terminal coalition surplus does not guarantee voluntary implementation at every prefix, since a seller prices the entire induced continuation and parties observe distinct signals. [Valuation](research/foundations/Valuation.md#posterior-price-and-continuation-thresholds) · [Continuation consent](CommonInformation.md#the-g2-continuation-externality).
- **Analytic solutions from unrestricted kernels.** Even a one-window extension with arbitrary quote likelihoods can encode an arbitrary finite payoff-by-signal decision problem and a general marginal polytope. Arbitrary motion and impulse kernels need not have a monotone stopping or intervention boundary. Exact finite polyhedral constraints, verification inequalities and comparative statics under the stated hypotheses are the available characterizations. [Finite policy duality](PartialIdentification.md#joint-robust-policy-with-arbitrary-finite-signals) · [Control verification](research/resets/Filtering.md#verification-for-admissible-impulses).
