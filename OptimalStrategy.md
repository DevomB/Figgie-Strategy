# Optimal Figgie as one decision problem

The common object behind the strategy families is the continuation payoff of a feasible policy, evaluated from a player's actual information. A named trade can simultaneously change the bonus race, transfer cash, clear every quote, signal a type and enable a later plan. These effects belong in the same continuation comparison. The correct immediate threshold, multi-trade plan, information purchase or equilibrium response follows from the specification of that comparison. [Rules](RULES.md) · [Seven strategy families](Strategy.md).

## Exact synthesis for a specified finite protocol

Use risk-neutral net chips unless the objective specifies session wealth or another utility. Fix a finite protocol with specified timing and fill rules. A world records the deck, initial hands, ledger, observed actions, persistent types if modeled, and any hidden history needed by the opponents' policies. A focal information history $h$ records the player's observations and remembered actions. The posterior integrates the mechanical deal with the joint likelihood of the observed behavior. Own actions are interventions chosen from one's information. Opponents' and chance transitions supply the likelihood. Every continuation conditions on the mechanism that generated the record, including the fact that a proposed trade can fill.

For fixed opponents' complete policies let $V_t(h)$ be the maximum conditional total payoff attainable under the remaining horizon, with terminal value the expected settlement plus realized cash less ante. Then
$$
V_t(h)=\max_{a\in A_t(h)}\mathbb E[V_{t+1}(H')\mid h,a].
$$
The action set includes waiting and all its implications for availability, and the successor law includes the full reset and response rules. An empty interval before the next decision can itself carry order-flow information. For bookkeeping, cash can instead be paid at each execution and removed from terminal value. When using session wealth as utility, include the bankroll vector and subsequent rounds in the state where relevant.

**Proof.** At the final date no decision can change the continuation. Given optimizers at later private histories, each current action has the stated conditional attainable value. A randomized choice averages those action values. A maximizing feasible action with its optimal downstream policies therefore attains the optimum. Induction over finitely many dates proves the formula for every reachable history against the fixed policies. This result gives an exact strategy once the conditional response law is specified. [Lean finite decision tree](proofs/Figgie/Decision.lean) · [Safe state compression and exploitability](EquilibriumRefinements.md).

At a named executable terminal ask at price $p$ this reduces to
$$
p < \mathbb E\left[\mathbf1_{\{g(D)=s\}}\left(r_s(D)+B(D)\Delta F_i\right)\mid h,\text{available ask}\right]
$$
for a strict buy. The displayed rule assumes single-goal equal-split settlement; under arbitrary settlement insert the statewise difference of $U_i$. At an earlier *guaranteed* fill, the maximum payment equals the continuation difference before the cash payment only when price enters additively and does not change future feasibility, beliefs, or strategic responses. Otherwise evaluate the whole action at its proposed price. Even a zero-face trade can have positive value if its next state is valuable enough.


## Comparative statics of optimal continuation

Fix a feasible policy set and a response law under which a friction parameter $\lambda$ only charges $\lambda$ per focal execution. The gain of policy $\pi$ is $m_\pi-\lambda q_\pi$, where $q_\pi$ is its expected execution count. With a common bound $q_\pi\le K$, the optimal value is convex, nonincreasing and $K$-Lipschitz in $\lambda$. It is piecewise affine if the pure policy set is finite. The expected count of any optimum at a larger fee is at most the count of any optimum at a smaller fee: add the two optimality inequalities. If costs change affordability or behavior, include the affected kernels and feasible sets explicitly. An exogenous fee that only shrinks feasible policies at a higher level preserves the weak ordering of optimal value under the natural common-law comparison, even when convexity fails.

For a fixed unchanged menu, the conditional value is the maximum of linear functions of the posterior and is convex. A more informative experiment in the Blackwell order increases the average value, since its posterior means refine the coarser ones. This is an ordering of decision opportunities under a common prior and payoff law. If the rival also learns and can reprice, the continuation menu is different and the information surplus can go to the rival. [Information and leakage](InformationSynergy.md) · [Repricing bound](research/resets/Probe.md#let-the-seller-consent-in-every-world).

A larger horizon weakly increases value if every shorter policy can be executed with the same law and can freeze its earlier terminal payoff through the extra interval. Such nesting can fail under rival trading. For example a live opposing order eroding a sole lead can add risk during extra time. Raising a state-independent harmful hazard at fixed loss and no intervention lowers pass value by first-order stochastic dominance of fill time. The decision to reset depends on the difference between two survival laws and has no general monotone ordering if aggressiveness changes both. [Exact reset schedule](research/resets/Defense.md).

## Which exact reductions to use

| Conditions at the decision | Calculation | What governs the switch |
| --- | --- | --- |
| Final executable quote, correct posterior | [Conditional settlement](strategies/terminal-trades.md) | Face value and named-seller bonus increment versus price. |
| Final bid or offer controlled by the focal seat | [Bargaining and selected fills](Bargaining.md) | Joint margin on the set of types that fill. |
| Known goal, committed sellers, sufficiently many fills | [Reachability and minimum cost](Reachability.md) | Largest-rival prefix sums, seller capacities, tie target and cash. |
| Comparing distributions of rival holdings | [Majorization](Majorization.md) | Prefix-sum majorization orders acquisition counts under unrestricted access. |
| Fixed later quote and new observations | [Martingales](Martingales.md), [information synergy](InformationSynergy.md), and [Fourier cue values](research/signals/FourierSignals.md) | Posterior margins crossing zero, joint value of signals, and survival-adjusted continuation. |
| Executing changes the lifetime of a dangerous quote | [Defensive resets](strategies/defensive-resets.md) | Settlement at risk times change in fill probability under the reset protocol. |
| A costly action can change inference about the actor | [Algebraic equilibrium regions](AlgebraicEquilibria.md) | Buyer posterior cutoff and cost relative to type-specific seller rents. |
| Consent among known or uncertain counterparties | [Coalition externalities](CoalitionExternalities.md) and [no-trade](NoTrade.md) | Outsider prize displacement, feasible transfers, and a common veto fallback. |
| Uncertain posterior or persistent response law | [Optimal transport](OptimalTransport.md) and [robust continuation](MarketInference.md#robust-strategies-when-the-opponent-type-persists) | Break-even ambiguity radius or joint worst-case value across complete models. |
| Observations and incentives span several rounds | [Repeated games](RepeatedGames.md) | Identifiability from paired observations, detection and credible continuation differences. |

One quantitative interpretation of intuition is the sign and slack in these comparisons. Relevant numbers include the distance between the best two action values, the extra feasible fills required for a sole lead, the chance of a sign reversal after new information, and the ambiguity radius at which a favorable decision changes. Their units are dollars, transactions, probability, and transport cost respectively. Goal confidence alone omits all four.

## Unknown opponents and equilibrium choices

There are three distinct optimality questions.

1. **Best response.** With a fixed, correctly specified set of opponent policies, the recursion above gives a unique value and allows ties among policies.
2. **Robust response.** With a finite list of persistent models, define $u_{sm}$ for each complete focal pure policy $s$ and model $m$. Randomize over policies before play. The optimal guarantee is
   $$
   \max_{x\in\Delta(S)}\min_{m}\sum_s x_su_{sm}
   =\min_{y\in\Delta(M)}\max_s\sum_m y_mu_{sm}.
   $$
   This follows from finite minimax, equivalently linear programming duality. A least favorable model mixture bounds every response, and a policy achieving the same bound against every model certifies optimality. The equality permits learning within the round because a pure policy specifies a different action at each information set. It keeps the adversary's initial model selection fixed. [Exact persistent-type instance](MarketInference.md#robust-strategies-when-the-opponent-type-persists).
3. **Equilibrium.** Simultaneously impose every seat's sequential best response and consistent beliefs. The responses themselves enter the update law. A finite, fully specified perfect-recall game admits a sequential equilibrium. Parameter geometry can classify classes of such games and reveal multiple outcomes. Mutual best responses do not follow from any single player's conditional optimization. [Equilibrium characterization and refinement](EquilibriumRefinements.md) · [Two-window common information](CommonInformation.md).

## What transfers across table sizes

Settlement conservation, controlled inference and continuation optimization apply to every admissible parameter vector in [Figgie](Figgie.md). A two-player veto produces a zero-sum security value under exchangeability. For more players, compare capacities under an explicit slot coupling and compare the distributions of outsider prize displacement. Neither marginal value nor equilibrium execution frequency is determined by seat count alone. [Table-size regimes](Regimes.md) · [Finite signaling strata](research/foundations/Equilibria.md#equilibrium-of-a-last-quote).

## Established scope and open problems

The strategy is exact for specified finite laws and for the stated reduced regimes. The open problem is a tractable, equilibrium-consistent description of the joint response law for a market where several players can quote, cross, reset and signal at nearly the same time. Priority, quote ownership visibility, per-order credit, stopping behavior and allowed information histories determine the game and can change its equilibria. The continuous-time work gives filtering and impulse-control conditions under modeled hazards, and the finite results give exact restricted equilibria. Neither supplies a global existence and selection proof for an unrestricted continuous-time market. The coalition theorem studies enforceable blocks, while dynamic renegotiation-proof behavior across privately informed seats remains open. [Continuous-time equations and assumptions](Research.md) · [Common-information scope](CommonInformation.md).
