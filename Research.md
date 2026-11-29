# Quote resets as control and information in Figgie

A Figgie execution cancels every quote across all four suits. A player can therefore change the book by trading a card with zero settlement value. There are two payoffs to measure. Removing a standing order can delay a rival trade. The order flow after the reset can also reveal information that changes a later decision.

The supplied research brief points to both effects. This note isolates them in continuous-time models with fixed opponent response laws. The first has an optimal reset time strictly between the opening and settlement. The second has a paid experiment that is profitable when you see the exact quote time and unprofitable when you see only whether a quote arrived. Both use legal Figgie positions and a non-goal reset purchase. [Supplied rules](RULES.md) · [Earlier finite-window reset example](Sequences.md#value-a-reset-that-protects-the-lead).

The follow-on studies derive a [strategic signaling equilibrium](StrategicSignals.md), show [what marginal order flow can identify and how persistent opponent types change robust value](MarketInference.md), and construct a [disconnected inventory posterior](InventorySampling.md).

The [defensive reset](strategies/defensive-resets.md) and [information acquisition](strategies/information.md) pages give the two corresponding decision rules.

## Treat waiting as an observation

Let $w$ index a finite set of hidden worlds consistent with the focal hand and transfer ledger. It can encode the deck, inventories and a persistent opponent type. Fix opponent policies. Between observed events assume $w$ is static, with elapsed time and mechanical changes to the public state tracked separately. Let $\lambda_m(t,w)$ be the conditional intensity of observable mark $m$, such as a named seat posting a bid, reposting an offer or executing a trade. The intensity depends on the public history and on what the focal player has chosen to do. Evaluate it along the public history where no new mark has occurred. Put $\Lambda(t,w)=\sum_m\lambda_m(t,w)$.

Given belief $b_w(t)$, the first draw of a mark has two components. The probability of surviving without a mark through $u$ conditional on the world is
$$
S_w(t,u)=\exp\!\left[-\int_t^u \Lambda(v,w)\,dv\right].
$$
This follows from the infinitesimal survival equation $dS_w/du=-\Lambda(u,w)S_w$. Conditional on that survival, the probability of mark $m$ in the next $du$ is $\lambda_m(u,w)\,du+o(du)$. Dividing the joint probabilities by their sums gives the updates
$$
b_w^0(u)=\frac{b_w(t)S_w(t,u)}{\sum_v b_v(t)S_v(t,u)},
\qquad
b_w^m(u)=\frac{b_w^0(u)\lambda_m(u,w)}
                   {\sum_v b_v^0(u)\lambda_m(u,v)} .
$$
A marked trade also transfers the holdings in each feasible world, updates cash and clears the quote book. A hidden transition conditional on the mark can be applied after the likelihood update.

During silence, differentiation gives $\dot b_w=b_w(\bar\Lambda-\Lambda(t,w))$, where $\bar\Lambda=\sum_v b_v\Lambda(t,v)$. For two worlds with constant total rates $\lambda_H,\lambda_L$, posterior log odds drift by $-(\lambda_H-\lambda_L)$ per unit time. The log likelihood ratio of the arrival mark is then added when it arrives. This makes the time of a quote a component of the signal. Coarsening the record to “quoted by the deadline” can discard the distinction between early and late arrivals.[^filter]

Your own decision enters the response law as an intervention. Other players can learn from that same decision. For example, a public observer who thinks your reset policy plays a given action $a$ with probability $\sigma(a\mid w,\mathcal H)$ reweights their belief by $\sigma(a\mid w,\mathcal H)$ on seeing it. The two updates address different observers. In a strategic model, their new beliefs can change their prices and intensities.

## Write the reset as a stopping problem

With fixed rival policies, let $I$ contain belief, live holdings known to the focal player, cash, the book and any public memory needed for future mark rates. Value $V(t,I)$ in future trading cash flows plus settlement. Current cash determines feasibility and is outside that payoff sum. While the focal player waits, a mark can change $I$ and realize cash flow $r_m$. If $z$ denotes the deterministic public coordinates, the waiting generator acting on $V$ has terms
$$
\mathcal L_t V
=\dot b\cdot\nabla_b V+\dot z\cdot\nabla_z V+
  \sum_m \bar\lambda_m\bigl(\mathbb E[V(t,I^m)+r_m]-V(t,I)\bigr),
\qquad \bar\lambda_m=\sum_w b_w\lambda_m(t,w).
$$
For an executable intervention $e$, pay its signed cash cost $c_e$ and update to $I_e$, including the cleared book and any observation from execution. The intervention value is
$$
(\mathcal M V)(t,I)=\max_e\{-c_e+\mathbb E[V(t,I_e)]\}.
$$
An offer that may be taken later remains a public state and affects future mark rates. Immediate execution is an intervention in this formulation.

Expanding one short interval of waiting yields $\partial_t V+\mathcal L_t V$. Where the value is differentiable, the local equations take the form
$$
\max\{\partial_t V+\mathcal L_t V,\ \mathcal M V-V\}=0.
$$
The waiting term is zero in a waiting region. The intervention term is zero where executing is optimal. At the state **after the last permitted action**, the terminal value is expected settlement. If there is a separate final take opportunity, take its maximum before applying settlement. This argument specifies the control equations for a given transition law. The two models below solve the decisions directly.[^control]

## A reset that delays a rival fill

Take a known eight-card goal suit and holdings $(3,2,2,1)$. The focal seat leads. A two-card rival who buys from the other two-card rival takes half of the \$120 bonus from the focal player. The resulting loss is $L=60$ dollars. A separate standing offer lets the focal player pay $c$ for a non-goal card and clear the rival's order. Suppose the focal offer remains available until settlement or one of those two executions. Allow at most one reset, and absorb the game upon the harmful fill. Under these rules, until the harmful event the only new observation is elapsed time.[^position]

Let $\lambda$ be the rate of the harmful fill before the reset, and let $\mu$ be the effective rate afterward, with $0<\mu<\lambda$. A reset scheduled at elapsed time $a$ is executed only if the threat has not filled. Put $T$ for the remaining round length at the start and $r=T-a$ for the time remaining at execution. The no-reset expected loss is $L(1-e^{-\lambda T})$. With the schedule, the harmful fill is avoided with probability $e^{-\lambda a-\mu r}$, and the reset fee is paid with probability $e^{-\lambda a}$. The gain over never resetting is therefore
$$
G(a)=e^{-\lambda a}\bigl[L(e^{-\mu r}-e^{-\lambda r})-c\bigr].
$$
The first factor accounts for whether you get the chance to reset at all. Any deterministic policy before the first fill specifies a reset time or never, since every surviving path has the same observed history. A randomized policy is an average over those schedules and cannot beat the best one.

For $\lambda=2\mu$ set $K=e^{\mu T}$ and $v=e^{\mu r}$. Then
$$
G(a)=\frac{Lv-L-cv^2}{K^2},\qquad 1\le v\le K .
$$
For $c>0$ the optimal scheduled reset uses the vertex $L/(2c)$ clipped to $[1,K]$. Use it only if its gain is positive. Completing the square gives the unconstrained maximum numerator $L^2/(4c)-L$. At $L=60$, a fee of \$15 or more cannot yield a strict gain at any horizon under this hazard law.[^timed]

For example, let $c=10$ dollars and $\mu=\log 2$ per minute. The best positive schedule resets when time remaining is $\log_2 3$ minutes, provided the round starts at or before that point and the adverse order is still live.

| Time at start | Gain from an immediate reset | Gain from the best timed reset | When to reset, if still feasible |
| ---: | ---: | ---: | --- |
| 2 minutes | \$1.250 | \$1.875 | About 24.90 seconds after the start |
| 3 minutes | −\$3.4375 | \$0.46875 | About 84.90 seconds after the start |

With three minutes left, buying the reset now loses money against never resetting, yet waiting and buying later has positive expected value. The delayed policy buys a more effective remaining window and avoids paying in worlds where the adverse trade has already happened.[^timed]

### Require a repost and then a fill

An alternative model follows the quote rule more literally. The old bid needs one fill at rate $\beta$. After a reset a fresh bid must first be posted at rate $\alpha$, then filled at rate $\beta$. Assume the two waiting times are independent and that posting alone causes no loss. The fresh-book probability of no harmful execution over time $r$ is
$$
S_{\rm fresh}(r)=e^{-\alpha r}+
  \int_0^r \alpha e^{-\alpha u}e^{-\beta(r-u)}\,du
=\frac{\beta e^{-\alpha r}-\alpha e^{-\beta r}}{\beta-\alpha}
\quad(\alpha\ne\beta).
$$
The first term covers no repost. The integral covers a repost at $u$ whose fill has yet to arrive. If $\alpha=\beta$ the expression becomes $e^{-\alpha r}(1+\alpha r)$. The small-window probability of both steps is $lphaeta r^2/2+O(r^3)$, while an old order fills with probability $eta r+O(r^2)$. This follows by expanding the exponential factors in the convolution.

For $\beta=2\alpha$, subtracting old-book survival gives $2(e^{-\alpha r}-e^{-2\alpha r})$. The same quadratic schedule now uses $2L$ in its numerator, with old survival still $e^{-\beta a}$. At the previous \$60 loss, \$10 fee and $\alpha=\log 2$ per minute, the new vertex is six. With two minutes available $K=4$, the optimum is **reset immediately**, earning **\$12.50** over never resetting. With three minutes available the optimum waits until $\log_2 6$ minutes remain and earns **\$3.75**. At that horizon resetting immediately earns \$3.125. The distinction between an effective post-reset fill rate and a separately timed repost can change the action even when both use the same rate parameters.[^repost]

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

## Distinguish the mechanisms with data

These models suggest two measurements for a replayable, controlled trial.

1. Record book states, timestamps, quote identities, executions, resets and right-censoring times. After reveal, use the signed transfer ledger to reconstruct the earlier goal positions. Estimate separately the time from a live bid to its fill, the time from a reset to a fresh matching bid, and the time from that repost to a fill. A one-clock post-reset model and a two-clock model predict different near-zero fill probabilities and different actions in the timed example.
2. Keep the underlying deals, response laws and execution opportunities fixed while comparing four treatments at matched decision states. In replay, cross whether the intervention clears a designated threat with whether the focal seat sees exact marker timing or a specified coarsening. Holding the threat live after an execution defines a counterfactual rule for the control arm. For each treatment compute net chips including fees, posterior calibration for the pivotal-transfer event, and regret relative to that treatment's optimal conditional action. The difference between the timing effects in the two clearing arms measures their interaction. A controlled replay can mask timestamps while leaving the other seats' information unchanged.

For a constant rate $\lambda$ in a labeled risk set, one observation contributes $\lambda^d e^{-\lambda t}$, where $d=1$ if the mark was observed and zero if censored after exposure $t$. With independent observations or a fixed conditional point-process risk set, the log likelihood for the rate is $N\log\lambda-\lambda S$, where $N$ counts marks and $S$ sums exposure. Its maximizer is $N/S$ for $S>0$, including the zero-count boundary. This gives a first check using quotes that never filled as well as executed trades. Voluntary resets select private states, so a raw comparison of reset and no-reset logs does not identify the effect of clearing. Randomize within eligible states in the controlled experiment, and keep distinct histories for calibration and performance evaluation.[^empirical]

When the opponent chooses whether to reset, the likelihood must come from seller incentives and buyer beliefs together. A follow-up solves a two-route setting in which a seller pays for a reset to make their quote credible. Allowing both price and repost time to be chosen would add another strategic margin. [Paid-reset signaling](StrategicSignals.md).

[^filter]: Each posterior divides a world-specific event likelihood by the mixture likelihood. The silence derivative follows from the quotient rule. The exact survival and mark posteriors of the two-world example are checked in [OrderFlow](proofs/Figgie/OrderFlow.lean).
[^control]: Conditional on waiting for $dt$, the chance of a single mark is $\bar\lambda_m\,dt+o(dt)$, and deterministic state motion contributes a directional derivative. The local equation assumes finite rates and well-defined admissible interventions. It is an argument for the displayed operator, with no global regularity claim about the value function.
[^position]: [reset_threat_loss](proofs/Figgie/MarketReset.lean) verifies the \$60 loss from the one rival transfer, including a zero-goal fifth seat.
[^timed]: [MarketReset](proofs/Figgie/MarketReset.lean) proves the optimum of the clipped rational quadratic and checks the gains for the two horizons. The change of variables and its timing interpretation are derived in the text.
[^repost]: [repost_gain_reduction and repost_model_values](proofs/Figgie/MarketReset.lean) verify the reduction to the same score and the new optima. The survival convolution uses the independent repost and fill clocks in the model.
[^probe]: [probe_figgie_values](proofs/Figgie/OrderFlow.lean) checks the two Figgie payoffs and their persistence at five seats. The equal prior uses equal hand sizes and the interchange of A and B under a uniform deal.
[^timing]: [OrderFlow](proofs/Figgie/OrderFlow.lean) proves the buy-on-early-mark inequality and the completed-square identity for the information value. It checks the exact net figures for both observation protocols.
[^price]: [probe_gain_at_cutoff](proofs/Figgie/OrderFlow.lean) verifies the maximizing cutoff's quadratic identity. The fee condition follows by multiplying the positive denominator and solving $9\delta^2-126\delta+25=0$ on the active interval.
[^voluntary]: [OrderFlow](proofs/Figgie/OrderFlow.lean) checks seller costs, both prior weights, the four gross gains, and the one-tick bound for the accepted monopoly price. The event-density sign gives the policy and the quadratic payoff integral gives its value.
[^empirical]: Differentiating $N\log\lambda-\lambda S$ gives $N/\lambda-S$, decreasing for $N>0$. The right-censored observation likelihood uses survival through the exposure. The controlled comparison holds the selected position distribution fixed across treatments.
