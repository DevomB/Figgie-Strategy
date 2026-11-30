# Take or hit a terminal quote

[Canonical parameters, admissibility and settlement](../Figgie.md).

**Use when** you can take an identified offer or hit an identified bid, and both trading and passing settle without another relevant action.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Price the transfer against passing

At your information state $I$, let $Y_a$ be final net chips if you choose action $a$ now and optimize afterward against a specified model of the other players. In the simplest case the round settles after taking or passing, with no intervening action. Then the expected gain from taking a named offer at price $p$ is
$$
\Delta_{\rm take}(I)=
\mathbb E[U_i(D,K')-U_i(D,K)\mid I]-p.
$$
Here $K'$ moves one card in both the buyer's and seller's hands. Use the posterior **after seeing the offer**. The seller taking a standing bid has the analogous gain $p-\mathbb E[U_i(D,K)-U_i(D,K')\mid I]$. Cash and inventory determine which actions are legal before comparing gains. Earlier trading profit and the ante appear in both outcomes and cancel under the linear chip objective.

Suppose the true conditional gain is $\Delta$. Passing earns zero increment, taking earns $\Delta$, and the best possible increment is $\Delta_+=\max(\Delta,0)$. The exact regret of a decision is
$$
\Delta_+-\mathbf 1_{\rm take}\Delta
=\mathbf 1_{\rm take}(-\Delta)_++\mathbf 1_{\rm pass}\Delta_+ .
$$
This gives a quantitative standard for improving a heuristic. Count the hands where the action changes and weight each change by the absolute conditional edge. A method can be right on many low-stakes hands and lose heavily on a few hands near the bonus threshold.[^decision]

For an immediate fill, condition on the named counterparty and split the gross card value as
$$
q(\bar r+\rho\ell).
$$
Here $q$ is the posterior goal probability, $\bar r$ is mean redemption conditional on the suit being the goal and the quote, $\rho$ is the conditional chance of a positive bonus increment given the goal, and $\ell$ is its mean dollar size when positive. For a sale, use the probability and size of a lost share. An expected edge of \$2 could come from a common small gain or a rare large bonus. The cash sign is the same for a single risk-neutral decision, but the two trades can have different loss probabilities and continuation values. The exact leader-gap conditions determine $\rho$ in each possible world. [Leader-gap derivation](../Regimes.md#one-trade-and-the-leader-gap).

## Condition on the quote you saw

Let $W(h,d,k)$ be the deal weight for your hand $h$, deck $d$, and rival counts $k$. Let $L_a(d,k)$ be the probability of the observed quote or fill under the model. For a transaction with world-by-world net payoff $X_a(d,k)$, the normalized conditional edge is
$$
\frac{\sum_{d,k} W(h,d,k)L_a(d,k) X_a(d,k)}
     {\sum_{d,k} W(h,d,k)L_a(d,k)}.
$$
A positive denominator leaves the sign unchanged. This lets you compute the take rule using joint weights, and normalize only when you want the reservation price or the conditional EV. Quote possession gives a hard constraint if the offer is valid. A counterparty's decision to post at a particular price can supply additional likelihood. Your own willingness to trade supplies no new private evidence to you.[^decision]

## Evidence and boundaries

The [opening quote model](../Benchmarks.md#bayes-value-regret-and-execution-rates) gives the expected value of this rule, face-only pricing, a goal-first restriction, and ignoring the posting threshold. The [position and table-size notes](../Regimes.md) give exact bonus changes and the exact conditions for opening ranking reversals.

If a rival can execute after you pass, see [defensive resets](defensive-resets.md). If either branch has useful later fills, see [position building and waiting](continuation.md).

[^decision]: Lean proves [take or pass optimality and regret](../proofs/Figgie/Decision.lean) and the sign equivalence under normalization by positive mass. Average the conditional regret over actually observed opportunities to express regret per trial.
