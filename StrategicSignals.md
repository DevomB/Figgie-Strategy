# An equilibrium with a paid quote reset

A quote reset can reveal information even when opponents choose their actions strategically. In the game below, a seller voluntarily spends \$30 to reset the book and thereby makes a \$95 goal-suit offer credible. The ordinary offer at the same price is rejected. The proof derives who is willing to pay for the signal and what the buyer learns from it.

This is a finite trading protocol using the Figgie deck, settlements and quote resets. It gives the seller two ways to bring a fixed-price offer to market and solves their incentives. [Rules](RULES.md) · [Continuous-time reset study](Research.md) · [Signaling playbook](strategies/strategic-signaling.md).

## The two privately observed seller types

The goal suit has eight cards. A focal buyer holds two, a named seller A holds two or three, and B and C are outsiders. At five seats append a zero goal holding for the fifth seat. Public information fixes the buyer's starting hand and limits the goal-count vector to the rows below. Other suits fill the remaining hand slots. A observes their own goal count, which identifies their type. The buyer sees the same hand in every row.

| Seller type | Goal counts in buyer, A, B, C order | Buyer's gross value | A's gross sale cost |
| --- | --- | ---: | ---: |
| Strong | $(2,2,2,2)$ | \$100 | \$40 |
| Weak | $(2,3,0,3)$ or $(2,3,3,0)$ | \$70 | \$70 |

In the strong state, the buyer's bonus share jumps from one quarter to one. A's share falls from one quarter to zero. In the weak states, A loses half the bonus, and the buyer goes from behind to a two-way tie with the outsider holding three. Adding the \$10 face amount gives the table. In the strong state the buyer and A can jointly gain \$60 at the outsiders' expense. In the weak states their transfer has zero joint surplus.[^positions]

With uniform original deals and the stated public announcement, the strong row has weight $\binom m2^3$, and the two weak rows have total weight $2\binom m3^2$. This counts the residual goal slots after conditioning on the buyer's hand. Hence the strong prior $q$ is $405/533$ with four seats and $7/9$ with five. Both are below $5/6$.[^prior]

## Solve the signaling game

The seller can pass, offer directly at \$95, or execute a \$30 purchase of a non-goal card from an outsider to clear the book and then offer at \$95. These are mutually exclusive routes. The public protocol makes the non-goal purchase available on the paid route. In each feasible state the supplier has a non-goal card, and any card-specific information on that route arrives after the seller has chosen it. The buyer sees whether the execution occurred. The opportunity settles after the buyer takes or passes, and the supplied stakes cover each permitted purchase.

At \$95 the buyer gains \$5 in the strong state and loses \$25 in the weak states. If the buyer assigns probability $b$ to the strong type after the quote, the expected increment is $30b-25$. Thus they take at $b>5/6$. The strong seller earns \$55 on a direct execution or \$25 after paying for the reset. The weak seller earns \$25 on a direct execution or loses \$5 after a reset. In particular, even guaranteed acceptance cannot make the weak type willing to pay for the reset.[^incentives]

There is a separating equilibrium. The strong seller pays for the reset and posts, while the weak seller posts directly. The buyer takes only after the reset. Both routes occur with positive probability, so Bayes' rule assigns the correct type in each route. The strong seller prefers earning \$25 to passing or offering directly and facing rejection. The weak seller gets zero on the direct route and would lose at least \$5 by resetting. Once the reset is sunk, the strong seller optimally posts and the buyer optimally takes. These comparisons also give sequential rationality in the two-route protocol. On a realized strong-state execution, the buyer earns \$5, the seller retains \$25, and the reset payment transfers \$30 to the supplier.[^incentives]

### Characterize every equilibrium with trade

The result extends to any fixed price $p$ and reset fee $c$ satisfying
$$
70<p<100,\qquad p-70<c<p-40,\qquad q<\frac{p-70}{30}
$$
with both types possible and sufficient cash. The first inequality makes the receiver's signs opposite. The middle inequalities make a sure reset execution strictly profitable for the strong type and strictly unprofitable for the weak type. The last inequality makes an uninformative offer unprofitable to take.

To see why all equilibria with trade have the same outcome, suppose a direct offer is accepted with positive probability. Then the weak type strictly prefers offering directly to either passing or paying the fee, and so always offers directly. The strong type's direct posting probability can be at most one. Bayesian conditioning therefore gives a strong posterior of at most the prior $q$ upon seeing a direct offer. The buyer must reject, contradicting positive acceptance. Trade can thus occur only on a paid route. If the paid route is reached, the weak type's strict loss excludes them, the buyer takes, and the strong type submits through that route with probability one. The reasoning allows arbitrary mixed play on the available actions.[^characterization]

There can also be a no-trade equilibrium supported by a pessimistic belief after an unused paid route. Supposing both types initially offer directly, the buyer passes at the prior. A belief assigning the reset to the weak type can sustain rejection there as well. This belief can arise as the limit of weak-type reset trembles that vanish more slowly than strong-type trembles. Feasible paid-route details can have common support across the types, for example when the supplier randomizes over the non-goal suits they can deliver. The conclusion about all active equilibria is independent of this off-path selection.

If the buyer rules out an off-path type for whom the deviation could never improve utility, the pessimistic belief is unavailable. The weak seller could not recover the fee even with acceptance. The strong seller could profit if taken. Applying that restriction selects the trading outcome in this model. The mathematical point is that the reset fee creates a credible difference in incentives, even though the purchased card itself carries no payoff.

[^positions]: [costly_reset_holdings](proofs/Figgie/Signaling.lean) checks each buyer value and seller cost for four and five seats.
[^prior]: [costly_reset_priors](proofs/Figgie/Signaling.lean) checks the exact prior masses and the pooling threshold.
[^incentives]: [Signaling](proofs/Figgie/Signaling.lean) checks both sides' best responses, the rejection margin on the free route, and the exact gains. The proof in the text supplies the beliefs and the route protocol.
[^characterization]: If the weak type posts directly with probability one and the strong type does so with probability $r\le1$, the direct offer's joint buyer margin is $qr(100-p)+(1-q)(70-p)$, bounded above by its value at $r=1$. The stated upper bound on $q$ makes that quantity strictly negative.
