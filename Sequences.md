# Sequential accumulation under selected follow-up quotes

Use the [canonical model](Figgie.md). Consider two decision windows and a proposed first purchase at price $a$. Both taking and passing can change the next quote law. Settlement follows the second opportunity. Cash, consent, resets and affordability are in the two branch kernels.

## Terminal quote recursion and first-price thresholds

Let $b=1$ denote taking A and $b=0$ passing. The first purchase adds conditional expected settlement $\bar L$ before the payment. Let $e$ index mutually exclusive feasible follow-up observations, including prices and counterparties. In branch $b$, write $D_b(e)$ for the joint expected margin of taking the final quote:
$$
D_b(e)=\sum_w \mu(w)L_b(e\mid w)\,[V_b(e,w)-p_e].
$$
Unavailable observations contribute zero. Then the first purchase's incremental value is exactly
$$
\bar L-a+\sum_e [D_1(e)]_+-\sum_e [D_0(e)]_+ .
$$
The second-stage choice maximizes each joint margin versus zero. Subtract the two branch values, with any rival changes to baseline settlement included in $\bar L$. Where changing $a$ affects only the debit, take the opener iff it is less than the displayed gross cap. If budgets remove final quotes at some prices, apply the formula with their terms zero. In the case of no intervening receipts, first-branch term $e$ is included iff $C_0\ge a+p_e$, as long as credit or cash is the sole additional constraint. Hence the first-branch gain weakly decreases with $a$ in this case, with downward jumps immediately after the affordability thresholds when the removed follow-up has positive margin.

If favorable and unfavorable worlds have probabilities $\pi$ and $1-\pi$, margin $u_e>0$ and $-v_e<0$, and quote rates $L_H(e)$, $L_L(e)$, the exact follow-up threshold is
$$
 \pi>\frac{L_L(e)v_e}{L_H(e)u_e+L_L(e)v_e},
$$
when the denominator is positive. In arbitrary finite hidden state the follow-up regions are half-spaces of the prior simplex. At fixed quote and feasibility kernels, each branch continuum of prior values is a convex piecewise-affine function, and the first action is a comparison of two such functions. On each intersection of the terminal decision half-spaces it is an affine test. A more expensive quote can be preferred if its likelihood ratio improves enough to offset its less favorable payoff terms. An increase in favorable posterior probability alone preserves the take decision for any quote with the sign pattern just stated.

If the only continuation option is an additional fixed conditional expected gain $v>0$ with feasible probability $q$, and passing has zero continuation gain, an immediate settlement loss $a-\bar L>0$ can be recovered exactly when $q>(a-\bar L)/v$. For an exponential follow-up with rate $\lambda$ and remaining time $\tau$, this becomes $\lambda\tau>-\log(1-(a-\bar L)/v)$ when $0<a-\bar L<v$. If the loss is at least $v$ there is no strict gain. If the execution clock depends on the latent position, multiply its state-dependent availability into $D_1$ before taking positive parts. A more aggressive rival need not lower value if it also provides better prices or reveals more effective opportunities.

## Official witness for an inverted price ranking

An eight-card goal admits two allocations $(1,4,2,1)$, $(1,2,1,4)$, in buyer, A, B, spectator order. The [piecewise transfer theorem](research/foundations/Valuation.md) gives first-card gain $r$ in both and follow-up value $r+B/2$ in the first, $r$ in the second. Before the first purchase a single buy from B gains $r$. The original protocol scripted two asks, a higher price $30$ with favorable and unfavorable likelihoods $3/4,1/8$ and a lower price $25$ with likelihoods $1/8,1/2$. At equal posterior weights, their joint margins after the first buy are $55/4$ and $-15/16$. A first ask of $20$ then yields $-10+55/4=15/4$ expected gain under the optimal continuation. This witness establishes that quoted price can reverse the take decisions even when both quotes have the same seller and suit.

The rows can be weighted under unequal capacities by the named rival slot law. Appending zero goal holdings preserves the valuation because the relevant maxima stay positive. To establish equilibrium one must still verify that the sellers prefer the required quotes given continuation costs. [Continuation externalities](CommonInformation.md) · [Risk of the selected path](research/positions/SequenceRisk.md) · [Lean instance and symbolic decision tree](proofs/Figgie/Sequence.lean).
