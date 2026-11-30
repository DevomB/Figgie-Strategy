# Opening strategy geometry at four and five seats

These frequencies apply to the declared uniform opening model. The valuation uses the [named transfer](../foundations/Valuation.md#the-final-transfer) and the [leader-gap rules](../../Regimes.md#one-trade-and-the-leader-gap).

## How often the opening heuristics disagree

For every legal starting hand, the **most likely goal set** contains all suits tied for highest goal posterior. The **best buy set** contains all suits tied for highest final-transfer cap, with a fixed named opening seller, conditional on that seller holding the suit. A suit is eligible for the buy ranking when the seller can hold it with positive probability. The calculation conditions on possession alone.

| Seats | Cards per seat | Legal count vectors | Goal and buy leaders disjoint | Some strict rank reversal | Bonus dominates face in every best buy |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2, variant | 20 | 1,291 | 13.57% | 44.21% | 91.67% |
| 4 | 10 | 286 | 19.81% | 63.39% | 91.84% |
| 5 | 8 | 165 | 35.92% | 84.04% | 92.71% |
| 8, variant | 5 | 56 | 67.82% | 94.89% | 99.79% |

A strict rank reversal means that one eligible suit has a higher goal probability and a lower buy cap than another eligible suit. Possession conditioning can also contribute to a reversal. For the rightmost column, the expected bonus increment strictly exceeds the expected \$10 face leg for each suit tied for the highest cap. Each frequency weights a count vector by its probability of being dealt. For a hand $h$ let $w(h)=\sum_d\prod_s\binom{d_s}{h_s}$. Add $w(h)$ when the event holds and divide by $12\binom{40}{m_i}$. The denominator comes from counting all size-$m_i$ hands on each deck. The numerator for a buy cap sums the statewise transfer values over seller possession and divides by its probability, as in the main derivation. The four rows use exact rational comparisons before rounding.[^census]

For a four-seat example, take $(S,C,H,D)=(0,4,3,3)$. Spades are the most likely goal at 36.68%, yet the spade buy cap is \$3.66. Hearts and diamonds each have a 26.56% goal probability and a \$16.20 buy cap. In the spade worlds you cannot win or tie the bonus with a single card. Three hearts or diamonds can be a contested position. A suit forecast by itself cannot express that difference.

We can also fix the goal size and ask how often a **randomly dealt, feasible** opening goal transfer from one named seller would improve the buyer's bonus share. Here the buy and sell seats are fixed before the deal and the sample is conditioned on the seller holding at least one goal card. This is a geometry calculation, independent of the goal-inference calculation.

| Seats | Pivotal if $G=8$ | Pivotal if $G=10$ |
| --- | ---: | ---: |
| 2, variant | 53.59% | 50.52% |
| 4 | 45.31% | 46.22% |
| 5 | 48.54% | 45.12% |
| 8, variant | 53.00% | 50.20% |

For this table, sum the slot counts $\prod_j\binom{m_j}{k_j}$ over allocations satisfying the pivotal condition and seller possession. The number of feasible allocations of the labeled **slots** is $\binom{40}{G}-\binom{40-m_{\rm seller}}{G}$. Dividing gives the displayed probability. Four to five seats raises the pivotal rate with eight goal cards and lowers it with ten. The large change in the opening rank reversal rate cannot be read off a single pivotal frequency. That ranking also depends on which suits are likely for the hand you see and how much share a pivotal trade gains.[^geometry]

[^census]: [openingCensus](../../proofs/Figgie/Opening.lean#L74) performs the finite rational sums. The four Lean evaluation guards check the weighted numerators, legal hand counts, and total masses. The decimals are rounded for display.
[^geometry]: The same slot-counting argument used for the opening posterior gives the finite sum shown here. Lean evaluates the four pairs of integer numerators in [openingPivotalMass](../../proofs/Figgie/Opening.lean#L110). An independent rational tally by the realized bonus change also matches the values.
