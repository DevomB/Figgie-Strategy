# Choose a policy across opponent models

[Canonical parameters, admissibility and settlement](../Figgie.md).

**Use when** uncertain seller selection or future reactions could change the preferred action.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Stress-test one trade

An uncertain likelihood can be tested without choosing a precise opponent model. If its largest feasible value is at most $\kappa$ times its smallest, the worst-case numerator puts weight $\kappa$ on losses and weight one on gains after rescaling. A positive edge survives every such reweighting exactly when $\mathbb E[X_+]>\kappa\mathbb E[X_-]$. With positive expected losses, the ratio $\mathbb E[X_+]/\mathbb E[X_-]$ gives the break-even size of the selection distortion. This is a sensitivity analysis of a proposed trade. It applies to the specified likelihood set and can change when considering multiple actions by a persistent opponent. [Likelihood derivation](../research/foundations/Inference.md#sensitivity-to-seller-behavior).

## Stress-test a continuation

Evaluate an opponent type that persists through the round against the same complete contingent policy. A worst case chosen afresh after each observation can give a different guarantee.

Consider two finite models of the same observable actions, with terminal utility in an interval of width $R$. Include settlement as the last chance outcome. Suppose the conditional distributions of the next observation differ by at most $\delta$ in total variation at every common history and chosen action. Then the value of any fixed policy differs between the two models by at most
$$
e=R\bigl[1-(1-\delta)^T\bigr]
$$
over at most $T$ remaining chance steps. Here total variation is half the sum of absolute probability differences on a finite outcome set. Couple the two models by matching the common mass $\sum_o\min(p_o,q_o)$. That mass is at least $1-\delta$. While the histories match, the policy can choose the same actions and the coupling can match again. The chance of any disagreement is at most $1-(1-\delta)^T$. Terminal utilities differ by at most $R$ on those paths.

If you optimize in one model and deploy against the other, the regret against the latter model's optimal response is at most $2e$. One error term pays for incorrectly valuing the true best policy and the other for incorrectly valuing the policy you chose. The fitted model's optimum closes the middle comparison. This explains why small errors about fills can matter more early in the round, where they can compound. The bound requires uniform control over conditional transition laws, including price-dependent response branches. The opening deal law gives the initial inventory distribution; a calibrated response model also supplies the action-dependent transitions.[^model]

With only marginal cue probabilities, the [selective-probe model](../PartialIdentification.md) gives sharp trade values and a fee cap for observing a second cue.

## Evidence and boundaries

In the [persistent-type example](../MarketInference.md#robust-strategies-when-the-opponent-type-persists), the worst-case value is $\max\{0,(a-b)/2,a/2-c\}$ for mismatch gain $a$, match loss $b$ and probe fee $c$. Allowing the worst case to reselect after each observation gives zero. The ambiguity set determines the guarantee. [Robustness proofs](../proofs/Figgie/Robustness.lean).

[^model]: The total variation coupling comes from matching the pointwise minima of the two probability vectors and assigning the remaining probability separately. Lean checks the two-error implication in [best_response_error_bound](../proofs/Figgie/Decision.lean).
