# Expected value of opening trade rules

A position-aware trade rule improves both sides of a \$5 opening quote in this experiment. At four seats it raises expected buying profit from \$0.105 to \$4.842 per scheduled opportunity. For selling it turns an expected loss of \$2.070 into a gain of \$1.040. These are incremental chips against passing, averaged over all deals and quote suits in the specified model. [Terminal trade playbook](strategies/terminal-trades.md) · [Evaluation method](strategies/evaluation.md).

## Trading experiment

Fix one focal seat and a named counterparty. Deal as in the supplied rules at four or five seats. Select one suit uniformly, independently of the deal. Schedule exactly one terminal quote at price $p$ in that suit.

- In the **offer experiment**, the counterparty offers one card if they hold at least $k$ cards of the sampled suit. The focal seat can buy or pass.
- In the **bid experiment**, the counterparty bids for one card if they already hold at least $k$ cards of the sampled suit. The focal seat can sell or pass if they hold one.
- With no execution the opening holdings settle as dealt. A scheduled opportunity that produces no quote or no legal fill contributes zero incremental chips.

The counterparty's inventory threshold $k$ is either one or two. It is the complete posting policy in the experiment. Price and suit selection follow the stated design. The focal player observes their complete hand and any quote. The post-ante bankroll is a hard cash limit in this experiment. At the tested prices it can cover any one purchase.

This model isolates the consequences of getting the final action right. It specifies the quote-generating policy as an input and evaluates an optimal response to that policy. Equilibrium selection belongs to the separate strategic model in which the quoting player can choose price and participation. [Last-quote equilibrium](Figgie.md#equilibrium-of-a-last-quote).

## Exact enumeration

Fix the focal hand $h$, the sampled suit $s$, deck $d$, and number of seats $n$. Each initial hand has size $m=40/n$. Let $Y$ be the named rival's count of $s$, $r=d_s-h_s$, and $w_d(h)=\prod_v\binom{d_v}{h_v}$. The probability the quote appears is
$$
F_k(d,h,s)=\Pr(Y\ge k\mid d,h)
=\frac{\sum_{y=k}^{\min(m,r)}\binom{m}{y}\binom{(n-2)m}{r-y}}
       {\binom{(n-1)m}{r}}.
$$
Omit decks with $w_d(h)=0$. The numerator chooses the named seat's slots and all other rivals' slots independently given $y$. Summing over $y$ counts the allowed selections. For a whole rival count vector $a$, its weight conditional on $d,h$ is $\prod_j\binom m{a_j}/\binom{(n-1)m}{r}$. This gives the different bonus shares before and after the transfer.

Define the unnormalized quote mass $D$, goal-and-quote mass $Q$, buy value $A$, and sale cost $C$ for this hand and suit:
$$
\begin{aligned}
D &= \sum_d w_d(h)F_k(d,h,s),\\
Q &= \sum_{d:g(d)=s} w_d(h)F_k(d,h,s),\\
A &= \sum_{d:g(d)=s} w_d(h)\mathbb E_d[\mathbf 1\{Y\ge k\}(P_i(K^{\rm buy})-P_i(K^{\rm old}))\mid h],\\
C &= \sum_{d:g(d)=s} w_d(h)\mathbb E_d[\mathbf 1\{Y\ge k\}(P_i(K^{\rm old})-P_i(K^{\rm sell}))\mid h].
\end{aligned}
$$
In the payout subscripts, the superscripts indicate the goal-count vectors before and after the specified transfer. Evaluate the sale only when $h_s>0$. The bonus changes account for both transacting seats, and $P_i$ includes the \$10 face value. The joint margins are $A-pD$ for buying and $pD-C$ for selling. The optimal conditional action takes the trade if and only if the applicable joint margin is positive. The threshold follows by dividing by $D$ when $D>0$.[^enumeration]

The average chip gain per scheduled trial is the sum of the accepted joint margins over $h,s$, divided by
$$
4\cdot12\binom{40}{m}.
$$
The factor four comes from the uniform choice of suit. Each of the 12 decks has the same number of possible focal hands. The benchmark passes at exact indifference. Adding $D$ for each accepted hand and suit before dividing gives execution probability. Adding $D-Q$ gives the probability a trial executes a non-goal trade. The ratio of these two quantities is the probability of a non-goal conditional on execution.

## Strategy comparison at five dollars

The **bonus-aware** rule uses the full joint margin. The **face-only** rule uses $10Q-pD$ for buys and $pD-10Q$ for sales. **Goal-first** uses the full margin for a purchase and also requires the offered suit to be tied for highest goal probability from the starting hand. **Possession only** computes the full bonus-aware margin as if $k=1$, then realizes the payoff under the true gate.

The following values are chips per scheduled opportunity. Goal-first applies to purchases. The passive baseline is zero in every row.

| Seats | Quote gate | Side | Bonus-aware | Face-only | Goal-first | Possession only |
| --- | ---: | --- | ---: | ---: | ---: | ---: |
| 4 | 1 | Buy | 4.842 | 0.105 | 3.178 | 4.842 |
| 4 | 1 | Sell | 1.040 | −2.070 | | 1.040 |
| 5 | 1 | Buy | 4.447 | 0.121 | 2.603 | 4.447 |
| 5 | 1 | Sell | 0.956 | −1.441 | | 0.956 |
| 4 | 2 | Buy | 4.041 | 0.092 | 2.662 | 4.028 |
| 4 | 2 | Sell | 0.875 | −1.552 | | 0.875 |
| 5 | 2 | Buy | 3.158 | 0.026 | 1.903 | 3.158 |
| 5 | 2 | Sell | 0.768 | −0.797 | | 0.758 |

Three comparisons matter.

1. **Use the bonus on both sides.** At \$5 with the one-card gate, the four-seat buyer gains about \$4.74 over the face rule. The four-seat seller gains about \$3.11 by retaining cards whose payout contribution exceeds the bid. The sale rule that ignores the bonus can be worse than passing on all bids.
2. **Price the action in every suit.** Restricting to the hand's most likely goals costs about \$1.66 at four seats and \$1.84 at five in the same \$5 ask trial. It excludes profitable buys where the bonus is more accessible in a less likely suit.
3. **Model selection to the extent that it changes decisions.** For the two-card gate, assuming mere possession costs roughly \$0.013 on the four-seat \$5 ask and \$0.010 on the five-seat \$5 bid. Three-decimal rounding hides some smaller differences. Here adding the bonus changes the strategy much more than correcting this particular gate. That comparison is specific to these posting rules and prices.

Expected profit can be driven by infrequent bonuses. With the one-card gate and a \$5 ask, the optimal rule buys on about **61.3%** of trials at four seats and **61.1%** at five. Among executed buys, about **73.49%** at four and **73.80%** at five buy non-goal cards and lose their \$5. Every goal purchase at this price gains at least \$5 on settlement. Thus the same rule that maximizes expected chips can lose money on most of the trades it executes.[^risk]

## Price sensitivity

Optimal expected chips per trial under the one-card gate follow below. The two sides are separate experiments.

| Price | Four seats buy | Four seats sell | Five seats buy | Five seats sell |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 6.189 | 0.238 | 5.774 | 0.174 |
| 5 | 4.842 | 1.040 | 4.447 | 0.956 |
| 8 | 3.215 | 2.635 | 2.921 | 2.640 |
| 12 | 1.574 | 5.219 | 1.475 | 5.154 |
| 20 | 0.244 | 11.780 | 0.208 | 11.225 |

For each hand and suit, the best buying increment is $(A-pD)_+$ and the best selling increment is $(pD-C)_+$. Each is the maximum of zero and an affine function of price. Consequently the aggregate curve is convex and piecewise linear, decreasing on the buy side and increasing on the sell side over the affordable price range for a fixed gate. The derivative away from a reservation price is minus the probability of buying or plus the probability of selling. This follows by differentiating the active margins and dividing the slope by the same trial denominator. These curves value the right to **take** an exogenous quote. Choosing a **posted** price changes who responds and requires the separate fill calculation.[^curves]

## Strategic cost of a wrong posterior

The [last-quote equilibrium model](Figgie.md#equilibrium-of-a-last-quote) gives a larger selection effect. There the buyer's prior value averages just below \$50, and a buyer who uses it after every quote will accept integer asks up to \$49. Against that policy the low-cost seller wants \$49 and the high-cost seller passes. Upon seeing the \$49 offer, the true seller type is therefore low and the buyer loses $49-130/3=17/3$ dollars in expectation if it executes.

The buyer's best unilateral deviation is to pass when that offer appears. The ex ante improvement is $(32/53)(17/3)=544/159$ dollars at four seats and $(8/13)(17/3)=136/39$ dollars at five. The seller is already best responding to the prior-based acceptance threshold. The outside seats have no actions, so this is also the sum of unilateral deviation gains in this protocol. In the separating equilibrium, the buyer conditions on the quote and the low type asks \$43. A baseline that ignores the act of quoting can lose several chips in a strategic model even where the two-card gate's correction was small.[^deviation]

[^enumeration]: [openingQuoteTrials](proofs/Figgie/Benchmarks.lean) implements the sums. It uses an integer common multiple of the slot-count denominators and 60 units per chip, since every possible tie denominator at four or five seats divides 60. The Lean evaluation checks the grid and selected exact fractions against an independently computed rational enumeration. The sign rule and pointwise regret have deductive proofs in [Decision](proofs/Figgie/Decision.lean).
[^risk]: At \$5 the set of losing realized buy outcomes is exactly the set of executed non-goal buys. Divide the two exact execution masses computed by [openingQuoteTrials](proofs/Figgie/Benchmarks.lean) before rounding.
[^deviation]: [ignoring_quote_regret](proofs/Figgie/Equilibrium.lean) checks the two ratios and the upper bound on the prior-based integer cap. At the single reached quote, the buyer knows the low type and can improve only by switching to pass. The seller can do no better than the top accepted offer when low and a pass when high.
[^curves]: A pointwise maximum of affine functions is convex. A nonnegative weighted sum preserves convexity. Between the finite set of hand-specific caps or floors, the set of positive margins stays fixed and the slope follows directly.
