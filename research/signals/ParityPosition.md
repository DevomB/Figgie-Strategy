# A Figgie trade priced by the parity of three quotes

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Five seats hold an eight-card goal suit. The focal player has two cards and the seller A has one. A offers it at a committed price $p$ with $r<p<r+B/2$. The other seats, B, C and D, can each emit one visible, nonexecuting quote mark. In this observation protocol B marks on holding zero goal cards, C marks on holding zero or two, and D marks on holding three or four. These are specified local signaling rules. All eight rows below share the same fixed focal hand and a fixed legal deck.

| Marks $(B,C,D)$ | Goal cards at B, C, D | Gross value of buying A's card |
| --- | --- | ---: |
| $000$ | $(4,1,0)$ | $r$ |
| $001$ | $(1,1,3)$ | $r+B/2$ |
| $010$ | $(3,2,0)$ | $r+B/2$ |
| $011$ | $(1,0,4)$ | $r$ |
| $100$ | $(0,3,2)$ | $r+B/2$ |
| $101$ | $(0,1,4)$ | $r$ |
| $110$ | $(0,0,5)$ | $r$ |
| $111$ | $(0,2,3)$ | $r+B/2$ |

Buying brings the focal holding to three. An odd number of marks means one outsider has three, so the buyer ties for half the \$120 bonus. An even number means an outsider has four or five, so the buyer gets only the card's \$10 face value. A loses \$10 in all eight rows and will voluntarily honor the offer. Each row sums to eight after adding the focal player's two and A's one. Fill the remaining slots with the other suits, which gives a legal deal in each row.

Condition on a public signal selecting these eight rows with equal probability. This can be produced under uniform dealing by retaining row $j$ with probability $w_{\min}/w_j$, where $w_j>0$ is its nominal conditional probability and $w_{\min}$ is the smallest of the eight. The public signal reveals that the selection occurred and no row identity. This is a deliberately constructed observation law. Typical order flow need not have these frequencies or rules.

## What the viewer learns from each reveal


The fair parity experiment gives posterior margins $\bar f\pm B/4$ with $\bar f=r+B/4-p$. Showing at most two exact marks gives the constant $\bar f$, so that experiment has zero decision value. Showing all three yields incremental value $(B/4-|\bar f|)_+/2$. Independent symmetric reporting errors of common rate $e\in[0,1/2]$ reduce the amplitude to $(B/4)(1-2e)^3$; the sign changes on the two reports precisely when this amplitude exceeds $|\bar f|$. The strict interior fee cap is half their positive difference. These are the [pure interaction theorem](FourierSignals.md#exact-value-for-a-pure-interaction) specialized to a legal third-order witness.
