# Expected value under opening quote models

A position-aware trade rule improves both sides of a \$5 opening quote under the stated quote law. At four seats it raises expected buying profit from \$0.105 to \$4.842 per scheduled opportunity. For selling it turns an expected loss of \$2.070 into a gain of \$1.040. These are incremental chips against passing, averaged over all deals and quote suits in the specified model. [Terminal trade playbook](strategies/terminal-trades.md).

<a name="trading-model"></a>
<a name="exact-enumeration"></a>

- [Trading assumptions and exact opening sums](research/opening/BenchmarkMethod.md#trading-model)

## Strategy comparison at five dollars

Write $D$ for the quote mass, $Q$ for its goal-suit part, and $A,C$ for the joint gross purchase gain and sale cost. These are unnormalized per-hand quantities from the [enumeration](research/opening/BenchmarkMethod.md#exact-enumeration).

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

Optimal expected chips per trial under the one-card gate follow below. The offer and bid models have separate posting laws.

| Price | Four seats buy | Four seats sell | Five seats buy | Five seats sell |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 6.189 | 0.238 | 5.774 | 0.174 |
| 5 | 4.842 | 1.040 | 4.447 | 0.956 |
| 8 | 3.215 | 2.635 | 2.921 | 2.640 |
| 12 | 1.574 | 5.219 | 1.475 | 5.154 |
| 20 | 0.244 | 11.780 | 0.208 | 11.225 |

For each hand and suit, the best buying increment is $(A-pD)_+$ and the best selling increment is $(pD-C)_+$. Each is the maximum of zero and an affine function of price. Consequently the aggregate curve is convex and piecewise linear, decreasing on the buy side and increasing on the sell side over the affordable price range for a fixed gate. The derivative away from a reservation price is minus the probability of buying or plus the probability of selling. This follows by differentiating the active margins and dividing the slope by the same trial denominator. These curves value the right to **take** an exogenous quote. Choosing a **posted** price changes who responds and requires the separate fill calculation.[^curves]

## Strategic cost of a wrong posterior

The [last-quote equilibrium model](research/foundations/Equilibria.md#equilibrium-of-a-last-quote) gives a larger selection effect. There the buyer's prior value averages just below \$50, and a buyer who uses it after every quote will accept integer asks up to \$49. Against that policy the low-cost seller wants \$49 and the high-cost seller passes. Upon seeing the \$49 offer, the true seller type is therefore low and the buyer loses $49-130/3=17/3$ dollars in expectation if it executes.

The buyer's best unilateral deviation is to pass when that offer appears. The ex ante improvement is $(32/53)(17/3)=544/159$ dollars at four seats and $(8/13)(17/3)=136/39$ dollars at five. The seller is already best responding to the prior-based acceptance threshold. The outside seats have no actions, so this is also the sum of unilateral deviation gains in this protocol. In the separating equilibrium, the buyer conditions on the quote and the low type asks \$43. A baseline that ignores the act of quoting can lose several chips in a strategic model even where the two-card gate's correction was small.[^deviation]

[^risk]: At \$5 the set of losing realized buy outcomes is exactly the set of executed non-goal buys. Divide the two exact execution masses computed by [openingQuoteTrials](proofs/Figgie/Benchmarks.lean) before rounding.
[^deviation]: [ignoring_quote_regret](proofs/Figgie/Equilibrium.lean) checks the two ratios and the upper bound on the prior-based integer cap. At the single reached quote, the buyer knows the low type and can improve only by switching to pass. The seller can do no better than the top accepted offer when low and a pass when high.
[^curves]: A pointwise maximum of affine functions is convex. A nonnegative weighted sum preserves convexity. Between the finite set of hand-specific caps or floors, the set of positive margins stays fixed and the slope follows directly.
