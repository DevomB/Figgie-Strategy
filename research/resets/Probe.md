# Using a quote reset to buy information

Resetting the book can induce new order flow. The following cases vary which events are observed and which fills are voluntarily supplied. [Filtering and reset control](Filtering.md).

## A reset that buys information

Now the reset prevents no damaging rival trade. Its only purpose is to generate order flow. Use a known ten-card goal suit with a \$100 bonus. The public information fixes the focal hand and says the goal counts are one of two legal rows. The two states swap rival seats A and B, so the conditional deal weights are equal. A fifth seat can be added with zero goal cards. The focal seat holds two goal cards in both worlds. A will offer one goal card at \$35 at settlement, independently of what happens earlier.

| World | Goal counts, focal then A, B and C | Gross value of buying from A | Gain at \$35 |
| --- | --- | ---: | ---: |
| $H$ | $(2,4,2,2)$ | \$60 | \$25 |
| $L$ | $(2,2,4,2)$ | \$10 | −\$25 |

In $H$ a purchase from A creates a two-way tie. In $L$ it leaves B ahead. Without a probe, the buyer has zero expected gain at \$35. Before this final offer the focal seat can pay \$3 for a known non-goal card from an unaffected seat, clearing the book. If it does, A may post one nonexecuting marker quote before the final offer. The first marker arrives at rate $2\mu$ in $H$ and $\mu$ in $L$. If the focal seat passes on the reset, there is no marker. The scripted final offer and payoff stay the same. Thus the reset fee purchases a signal about where the cards sit; the deck and immediate payout are already known.[^probe]

Put $u=e^{-\mu t}$. A marker observed at exact time $t$ has likelihood ratio $2u$ for $H$ versus $L$. After silence through $t$ the posterior on $H$ is $u/(1+u)$. A marker observed only as “arrived by $t$” has posterior $(1+u)/(2+u)$. At one half-life the three posteriors are $1/2$ for the exact arrival density, $1/3$ for silence and $3/5$ for the censored arrival. Exact arrival at time $t$ is priced using its density. The censored event pools earlier and later arrivals.

The subsequent trade is profitable when the posterior on $H$ is greater than one half. With the exact trace, buy only if the marker arrived before $t_c=(\log 2)/\mu$. Arrival after $t_c$ and silence both lead to a pass. If the deadline is $T$, write $s=\min(T,t_c)$. The gross value of the experiment is
$$
\frac{25}{2}\left[(1-e^{-2\mu s})-(1-e^{-\mu s})\right]
=\frac{25}{2}(e^{-\mu s}-e^{-2\mu s}).
$$
The first term is expected profit when an accepted mark occurs in $H$. The second subtracts expected loss from accepted marks in $L$. A buyer who sees only the end-of-window bit buys on any arrival and passes on silence. The formula for that buyer uses $s=T$ even when $T>t_c$, so it also takes late marks that are individually bad. A binary observer allowed to choose an earlier observation cutoff can recover the exact trace policy in this particular problem by recording “arrived before $t_c$.”[^timing]

At $\mu=\log 2$ per minute and a two-minute deadline, the precise timing protocol is worth **\$3.125** before the fee and **\$0.125** after the fee. The end-of-window bit is worth **\$2.34375** before the fee and **−\$0.65625** after the fee, so a buyer with only that bit should pass on the reset. Timing adds **\$0.78125** per candidate experiment before deciding whether to run it. Both experiments learn zero bits about the goal suit. The decision depends on the direction and timing of evidence about the rival leader.[^timing]

### Charge for revealing the probe

Suppose A's final price rises by $\delta\ge0$ following a public reset, with the same marker law and the no-reset price remaining \$35. The favorable margin becomes $a=25-\delta$ and the unfavorable loss becomes $b=25+\delta$. A marker justifies buying when $2e^{-\mu t}>b/a$ for $a>0$. For $0\le\delta<25/3$ and a deadline long enough to reach the crossing, integrate up to the remaining survival factor $b/(2a)$. The gross signal value is
$$
\frac12\left[a\left(1-\left(\frac{b}{2a}\right)^2\right)
             -b\left(1-\frac{b}{2a}\right)\right]
=\frac{(25-3\delta)^2}{8(25-\delta)} .
$$
At or above $\delta=25/3$, even the fastest possible mark cannot make the purchase strictly profitable. An added dollar within the active range reduces the gross value in the example to $121/48$ dollars, below the \$3 fee. Solving the gross value equal to \$3 gives a break-even surcharge of $7-\tfrac43\sqrt{26}$ dollars, about \$0.2013. The surcharge is an input to a sensitivity experiment. A strategic account of the seller choosing it needs a model of what the seller learns and how they quote.[^price]

### Let the seller consent in every world

The equal-prior example uses a committed final quote. Its high-value world would cost seller A \$60 to sell, above the \$35 ask. A second probe keeps the information result while giving the seller a positive margin in both worlds. Use an eight-card goal and the two rows $(2,1,3,2)$ and $(2,1,1,4)$, in the same seat order. A holds one goal card and is behind in both worlds, so selling costs A exactly \$10. Buying from A gives the focal seat a tie in the first row and leaves it behind in the second. The gross values are \$70 and \$10. Let B post the marker at rates $2\mu$ and $\mu$, based on B's own goal count of three or one.

Given the focal hand, the first row's weight is $\binom m1\binom m3\binom m2$, and the second's is $\binom m1^2\binom m4$. A reset offer scripted from A's possession of a selected non-goal suit can be conditioned on without changing that ratio. A has the same number of non-goal slots in both worlds and the non-goal cards fill those slots uniformly. The favorable prior $\pi$ is $18/25$ at four seats and $14/19$ at five. Use a fixed final integer ask $p=54$ at four seats or $p=55$ at five. The prior-based buyer passes at either price, and the seller earns a positive margin whenever a sale occurs.

Write $a=\pi(70-p)$ and $b=(1-\pi)(p-10)$ for the weighted gain and loss. The exact timestamp rule buys when $2a e^{-\mu t}>b$. At the clipped optimal cutoff $v=e^{-\mu t}$ the gross value is $a(1-v^2)-b(1-v)$. The following results use the same two-minute deadline and clock rate $\mu=\log 2$ per minute, with a \$2 reset fee.

| Seats | Buy-on-arrival cutoff $e^{-\mu t}>$ | Net gain, exact time | Net gain, terminal arrival bit |
| ---: | ---: | ---: | ---: |
| 4 | $77/144$ | $889/1800\approx0.494$ | $-11/25=-0.44$ |
| 5 | $15/28$ | $407/1064\approx0.383$ | $-79/152\approx-0.520$ |

In both cases the seller can profitably honor the offer regardless of where B's signal points. The result still depends on the price being committed. Suppose instead A and the buyer share the posterior induced by the public signal, A can freely set an affordable integer price afterward, and A has the only sell opportunity. At a profitable accepted quote, the buyer's expected surplus is at most \$1. If it were greater, A could raise the ask by a dollar, still get execution, and earn more. The bankroll is assumed sufficient for that increment. With only this follow-up trade, the buyer cannot recover a \$2 probe cost under that pricing rule. The timing signal needs price commitment, restricted repricing, or a different market structure to deliver the calculated buyer surplus.[^voluntary]

[^probe]: [probe_figgie_values](../../proofs/Figgie/OrderFlow.lean) checks the two Figgie payoffs and their persistence at five seats. The equal prior uses equal hand sizes and the interchange of A and B under a uniform deal.
[^timing]: [OrderFlow](../../proofs/Figgie/OrderFlow.lean) proves the buy-on-early-mark inequality and the completed-square identity for the information value. It checks the exact net figures for both observation protocols.
[^price]: [probe_gain_at_cutoff](../../proofs/Figgie/OrderFlow.lean) verifies the maximizing cutoff's quadratic identity. The fee condition follows by multiplying the positive denominator and solving $9\delta^2-126\delta+25=0$ on the active interval.
[^voluntary]: [OrderFlow](../../proofs/Figgie/OrderFlow.lean) checks seller costs, both prior weights, the four gross gains, and the one-tick bound for the accepted monopoly price. The event-density sign gives the policy and the quadratic payoff integral gives its value.
