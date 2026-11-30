# Pricing cards, positions and trade bundles

The payoff comparisons below use the [settlement formula](../../Figgie.md#rules-and-objective). The deck and inventories can be known or averaged over a [private posterior](Inference.md).

## Pricing cards and positions

### The final transfer

A proposed purchase in suit $s$ from $j$ changes both counts if $g=s$. In a possible world with current goal counts $k$ and that seller able to deliver, define the buyer's gross marginal value as
$$
V_i(\omega;s,j)=
\mathbf 1\{g=s\}\bigl[10+B(G)\{F_i(k+e_i-e_j)-F_i(k)\}\bigr].
$$
Here $e_j$ is the vector with one at $j$ and zero elsewhere. To evaluate the share, set $x=k_i$, $y=k_j$, and let $M$ be the largest outsider count with multiplicity $a$. The buyer is behind when $x<\max(y,M)$, alone when $x>\max(y,M)$, and otherwise has share $1/(1+\mathbf 1\{y=x\}+a\mathbf 1\{M=x\})$. Recompute with $(x+1,y-1)$. The corresponding cost for a sale to $j$ is
$$
C_i(\omega;s,j)=
\mathbf 1\{g=s\}\bigl[10+B(G)\{F_i(k)-F_i(k-e_i+e_j)\}\bigr].
$$
A transfer toward a seat cannot reduce its bonus share. If it already had a positive share, the extra card and the seller's loss make it the sole leader. If it had zero, any new share is weakly higher. Reversing this argument gives monotonicity for the seller. Conditional on the suit being the goal, either gross marginal is between \$10 and $10+B(G)$.[^shares]

If the game settles after the trade or the pass, the reservation bid is the conditional mean of $V_i$ and the reservation offer is the conditional mean of $C_i$, using the information available at acceptance. A one-dollar tick permits buying at an integer strictly below the cap and selling at an integer strictly above the floor. At indifference both actions give the same expected chips under this model. The \$10 face term has mean $10\Pr(g=s\mid\text{information})$. The bonus term is a probability-weighted change in share. A single common price per suit discards both position and counterparty.

For an open bid, let $J$ be the seat that fills it and let $F$ be the event that it fills. If posting can only change whether this transfer executes and settlement follows the opportunity, the bid's value over standing pat is $\Pr(F)\mathbb E[V_i(\omega;s,J)-p\mid F]$. The fill event is selected by the sellers and competing actions. Likewise an open offer earns $\Pr(F)\mathbb E[p-C_i(\omega;s,J)\mid F]$. A one-dollar improvement in priority is worthwhile only if the resulting changes in the fill distribution and continuation cover its price effect. Quotes in all suits clear together after the first execution, so two displayed prices cannot automatically be valued as two guaranteed fills.

### Who funds the gains from trade

In a known state, let $V_b$ be the buyer's gross gain and $C_s$ the seller's gross loss from the same goal transfer. The buyer gains $V_b-p$ and the seller gains $p-C_s$. Their combined surplus is
$$
V_b-C_s=-B(G)\sum_{j\text{ outside the trade}}\bigl[F_j(k')-F_j(k)\bigr].
$$
The face payments cancel and total bonus share stays one. Both can strictly gain at a continuous price exactly when $C_s<V_b$, and a one-dollar grid requires an affordable integer strictly between them. With $G=10$, positions $(2,2,3,3)$ become $(3,1,3,3)$ when seat one buys from seat two. The seller's cost is \$10 and the buyer's value is $130/3$ dollars. The outsiders' combined bonus share falls from one to $2/3$, funding the $100/3$-dollar surplus. The same buyer at two cards facing the seller at four in $(2,4,2,2)$ has a \$60 value and the seller has a \$60 cost. The same trade now redistributes the bonus only between the two participants.[^surplus]

### Exact opening examples

The buy numbers below condition on a fixed named rival being able to sell a card at the opening. The sell numbers assume a fixed named buyer. They use the hand and mechanical possession only, with no likelihood adjustment for an actual decision to quote or fill. For a buy, sum the value over the feasible seller states and divide by the unconditional probability, given the hand, that the rival holds the suit. For a sell, your own card is already known. With exchangeable rivals at the opening, the answer is the same for any fixed rival. The opening formulas above give all terms in the sums.[^prices]

| Seats and starting hand | Quantity | Spades | Clubs | Hearts | Diamonds |
| --- | --- | ---: | ---: | ---: | ---: |
| 4, $(4,2,3,1)$ | Goal probability | 20.02% | 37.98% | 14.56% | 27.45% |
| | Buy cap | \$3.62 | \$17.68 | \$8.60 | \$3.19 |
| | Sell floor | \$13.80 | \$4.37 | \$7.51 | \$2.75 |
| 5, $(3,1,3,1)$ | Goal probability | 17.72% | 32.28% | 17.72% | 32.28% |
| | Buy cap | \$7.83 | \$5.06 | \$7.83 | \$5.06 |
| | Sell floor | \$11.98 | \$3.23 | \$11.98 | \$3.23 |

The no-trade expected gross payouts are \$48.33 and \$39.22, respectively. Subtracting the antes gives approximately −\$1.67 and −\$0.78. In the five-seat example clubs and diamonds are nearly twice as likely to be the goal as spades and hearts, yet buying spades or hearts is worth more at settlement. The extra card is more often pivotal when added to the three already held.

### Complementarity and continuation

A live position with $x>G/2$ goal cards owns the bonus against any redistribution of the other goal cards. Holding $x=G/2$ guarantees at least half, since at most one other seat can match $x$. These are sufficient conditions under arbitrary rival reallocations. Smaller positions can win outright against particular rival holdings. When the goal is uncertain, average these statewise guarantees over the posterior. This gives a lower bound on the final gross payout if you keep your cards, even while rivals trade among themselves.[^shares]

Marginal values can increase after the first purchase. With $G=8$, take positions $(1,2,2,3)$ and suppose both middle seats will sell a card for \$20, sequentially reposting as needed. Either purchase alone adds \$10 and costs \$20. Together they reach $(3,1,1,3)$ and add \$20 in face value plus half of the \$120 bonus. The two trades gain \$40 net. For the buyer's set of available purchases, the marginal gain of the second rises from −\$10 alone to \$50 after the first. This violates submodularity, which would require marginal gains to weakly decrease as the set grows. The same payout saturates once the bonus is locked, so a fixed per-card premium misses both effects.[^bundle]

If the second \$20 fill is available with probability $q$ after the first in this same state, and otherwise settlement follows, the first decision is worth $-10+50q$ over passing. The break-even probability is $1/5$. Reposting, remaining time, cash, counterparty willingness and intervening executions all affect $q$. Counting the second displayed quote as guaranteed would set $q=1$, valuing the decision to start the sequence at \$40 net.

More generally, for a specified opponent and execution model, let $I$ be everything the seat knows and let $J_t(I)$ be the optimal expected final wealth with $t$ opportunities left. Set the terminal value to cash plus conditional gross settlement. At earlier opportunities,
$$
J_t(I)=\max_{a\in A(I)}\sum_o \Pr(o\mid I,a)\,J_{t-1}(I^{a,o}).
$$
The update $I^{a,o}$ includes cash, holdings, the refreshed belief, and the cleared book after a trade. The sum must cover a failed fill, adverse rival trades, and any information learned by acting or waiting. This recursion follows by optimizing future decisions conditional on each observation and then taking the best current action. It applies to a best response when others' policies are fixed. In a session the terminal utility can instead be an indicator of finishing first with a specified tie convention. That objective generally changes reservation prices.

[^shares]: The Lean theorems starting at [shareAgainst](../../proofs/Figgie/Settlement.lean#L5) prove share bounds, monotonicity under a unit transfer into a seat, and the strict lock. For the half-lock, at a positive half total the other goal cards sum to the seat's own count, so at most one opponent can have that many.
[^surplus]: [strict_mutual_gain_iff](../../proofs/Figgie/Decision.lean#L5) proves the continuous-price condition. The surplus identity follows by subtracting pot conservation before and after the trade, and the examples use the same allocations as the verified last quote.
[^prices]: [opening_valuation_examples](../../proofs/Figgie/Opening.lean#L41) checks exact opening payouts, buy caps and sell floors for both hands against binomial summation. Use the rationals there to reproduce the table.
[^bundle]: [bundle_increments](../../proofs/Figgie/Examples.lean#L5) checks both separate purchase gains and their joint gain. The two-outcome expectation has its strict profitability threshold checked in [bundle_positive_iff](../../proofs/Figgie/Examples.lean#L10).
