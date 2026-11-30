# Using a quote reset to delay a rival fill

This defense model starts with a live rival quote and an executable non-goal purchase. The timing calculation uses the [reset stopping framework](Filtering.md).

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
The first term covers no repost. The integral covers a repost at $u$ whose fill has yet to arrive. If $\alpha=\beta$ the expression becomes $e^{-\alpha r}(1+\alpha r)$. The small-window probability of both steps is $\alpha\beta r^2/2+O(r^3)$, while an old order fills with probability $\beta r+O(r^2)$. This follows by expanding the exponential factors in the convolution.

For $\beta=2\alpha$, subtracting old-book survival gives $2(e^{-\alpha r}-e^{-2\alpha r})$. The same quadratic schedule now uses $2L$ in its numerator, with old survival still $e^{-\beta a}$. At the previous \$60 loss, \$10 fee and $\alpha=\log 2$ per minute, the new vertex is six. With two minutes available $K=4$, the optimum is **reset immediately**, earning **\$12.50** over never resetting. With three minutes available the optimum waits until $\log_2 6$ minutes remain and earns **\$3.75**. At that horizon resetting immediately earns \$3.125. The distinction between an effective post-reset fill rate and a separately timed repost can change the action even when both use the same rate parameters.[^repost]

[^position]: [reset_threat_loss](../../proofs/Figgie/MarketReset.lean) verifies the \$60 loss from the one rival transfer, including a zero-goal fifth seat.
[^timed]: [MarketReset](../../proofs/Figgie/MarketReset.lean) proves the optimum of the clipped rational quadratic and checks the gains for the two horizons. The change of variables and its timing interpretation are derived in the text.
[^repost]: [repost_gain_reduction and repost_model_values](../../proofs/Figgie/MarketReset.lean) verify the reduction to the same score and the new optima. The survival convolution uses the independent repost and fill clocks in the model.
