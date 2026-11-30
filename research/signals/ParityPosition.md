# A Figgie trade priced by the parity of three quotes

Five seats hold an eight-card goal suit. The focal player has two cards and the seller A has one. A offers it for \$30. The other seats, B, C and D, can each emit one visible, nonexecuting quote mark. In this observation protocol B marks on holding zero goal cards, C marks on holding zero or two, and D marks on holding three or four. These are specified local signaling rules. All eight rows below share the same fixed focal hand and a fixed legal deck.

| Marks $(B,C,D)$ | Goal cards at B, C, D | Gross value of buying A's card |
| --- | --- | ---: |
| $000$ | $(4,1,0)$ | \$10 |
| $001$ | $(1,1,3)$ | \$70 |
| $010$ | $(3,2,0)$ | \$70 |
| $011$ | $(1,0,4)$ | \$10 |
| $100$ | $(0,3,2)$ | \$70 |
| $101$ | $(0,1,4)$ | \$10 |
| $110$ | $(0,0,5)$ | \$10 |
| $111$ | $(0,2,3)$ | \$70 |

Buying brings the focal holding to three. An odd number of marks means one outsider has three, so the buyer ties for half the \$120 bonus. An even number means an outsider has four or five, so the buyer gets only the card's \$10 face value. A loses \$10 in all eight rows and will voluntarily honor the \$30 offer. Each row sums to eight after adding the focal player's two and A's one. Fill the remaining slots with the other suits, which gives a legal deal in each row.

Condition on a public signal selecting these eight rows with equal probability. This can be produced under uniform dealing by retaining row $j$ with probability $w_{\min}/w_j$, where $w_j>0$ is its nominal conditional probability and $w_{\min}$ is the smallest of the eight. The public signal reveals that the selection occurred and no row identity. This is a deliberately constructed observation law. Typical order flow need not have these frequencies or rules.

## What the viewer learns from each reveal

1. **Hide the marks.** Four rows gain \$40 net and four lose \$20. Buying is worth \$10.
2. **Show any two columns of marks.** For every pair, the hidden third mark flips the result and remains fair. The buy is still worth \$10. One mark is also worth zero.
3. **Show all three.** Buy on odd parity and pass on even. The gain averages \$20, so the third mark is worth \$10 given the other two.
4. **Add independent reporting errors.** If every displayed bit is wrong with probability $e$, the decision changes on some reports exactly when
   $$
   30(1-2e)^3>10\quad\Longleftrightarrow\quad
   e<\frac{1-3^{-1/3}}{2}\approx15.3\%.
   $$
   The information is worth \$2.68 at a 10% error rate and zero at 20%. Under this model, making all three signals somewhat less accurate can erase their entire decision value.

For the on-screen derivation, encode a missing or present mark by $+1$ or $-1$. The payoff is $10-30U_BU_CU_D$. Showing fewer than three marks averages one fair factor to zero. Each noisy mark multiplies its factor by $1-2e$, giving the cube in the threshold. [General Fourier theorem](FourierSignals.md) · [Lean payoff checks](../../proofs/Figgie/FourierSignals.lean).

For a price sweep with the same observation law, plot information value against the ask. The curve is a triangle centered at \$40 with half-width $30(1-2e)^3$ and a height of half that width. At 20% error the triangular region shrinks to asks between \$33.52 and \$46.48. The \$30 ask is outside it, while at \$40 the marks are still worth \$3.24. The area scales as $(1-2e)^6$. [Price-integration proof](FourierSignals.md#integrating-information-value-across-prices).
