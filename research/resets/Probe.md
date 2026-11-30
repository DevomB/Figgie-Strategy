# Using a quote reset to buy information

Use the [canonical settlement](../../Figgie.md) and the [marked process filter](Filtering.md). A probe may be a reset, an observation purchase or another action that changes later evidence. Fix a feasible later trade and a committed price, and compare policies that can afford the probe and the trade. Repricing or changing the later menu is part of the payoff and observation experiment.

## A reset that buys information

Let $w$ have posterior mass $\pi_w$ and let $f_w$ be the later net take margin. An observable mark-and-time pair has a density with respect to counting measure on marks and Lebesgue measure on time. A no-mark deadline observation is an atom. If conditional densities are $l_w(o)$ against the combined reference measure $\nu$, the exact optional take value after probing is
$$
\int \left(\sum_w \pi_w f_w l_w(o)\right)_+\,d\nu(o).
$$
Include availability in the observation and use zero on branches with no trade. For an unchanged trade with no other signal the strict probe fee cap is this value minus $(\sum_w\pi_w f_w)_+$. Under a coarsening, integrate the signed density over each coarsened observation before taking its positive part. The precise trace strictly improves on a finite coarsening exactly when a positive-mass coarse cell contains both positive and negative fine joint margins on sets of positive measure. This follows from the positive/negative-part identity. If possible before the probe, an optimal binary message reporting the sign of the posterior margin recovers the entire value for this one decision; it need not preserve value at other prices or with other actions.

For two payoff classes let $a=\pi_H f_H>0$ and $b=-\pi_L f_L>0$. Let the first mark arrive at rates $\lambda_H>\lambda_L>0$, with no subsequent informative event. Buy on an arrival at $t$ exactly when $a\lambda_H e^{-\lambda_Ht}>b\lambda_L e^{-\lambda_Lt}$. The accepted interval has endpoint
$$
t_*=\min\{T,\max\{0,\log(a\lambda_H/(b\lambda_L))/(\lambda_H-\lambda_L)\}\}.
$$
Add $(a e^{-\lambda_H T}-b e^{-\lambda_L T})_+$ for silence. The total value before fee is $a(1-e^{-\lambda_Ht_*})-b(1-e^{-\lambda_Lt_*})$ plus that silence term. This is obtained by integrating the signed first-mark density over its positive interval. The terminal arrival bit instead chooses whether to act on the whole time interval, so use the positive part of the same signed integral with $T$ substituted for $t_*$. In the region $a\le b$ silence and no-probe value are zero. For $a\lambda_H>b\lambda_L$, a long enough deadline puts both positive and negative times in the arrival cell. A fee strictly between the two values then makes exact observation profitable and the arrival bit unprofitable. This is an open parameter condition.

### Charge for revealing the probe

If a public probe adds a price surcharge $\delta$, replace $f_w$ by $f_w-\delta$ for surviving executable quotes. Holding the evidence and feasibility law fixed, the optimal gross probe continuation is convex and nonincreasing in $\delta$, with slope between minus one and zero. Each posterior branch contributes the positive part of an affine function, and dominated convergence gives the one-sided slopes as execution probabilities with the respective tie conventions. At $a\le b$, a positive arrival margin disappears when $a\lambda_H\le b\lambda_L$. This provides a sharp no-signal region while the shape of the fee threshold follows from the integral.

### Let the seller consent in every world

Suppose all relevant seller floors are at most $W_{\max}$, and the buyer values in two classes are $V_H>V_L$. A committed common ask $p$ is strictly acceptable to sellers in every world and gives the buyer a nonpositive prior gain, but positive early-mark gain, if
$$
p>W_{\max},\quad p\ge\pi V_H+(1-\pi)V_L,\quad
p<\frac{\pi\lambda_H V_H+(1-\pi)\lambda_L V_L}{\pi\lambda_H+(1-\pi)\lambda_L}.
$$
Assume $0<\pi<1$. The upper endpoint is strictly above the pooled cap because the early likelihood favors the high-payoff state. These are the exact conditions for this regime, with a positive remaining interval and $V_L<p<V_H$. Capacity-dependent $\pi$ follows from the [rival column weights](../foundations/Inference.md#rival-column-law-and-marked-coefficients). Official settlement realizes constant seller cost $r$ and buyer values $r+B/2,r$ with goal counts $(2,1,3,2)$ and $(2,1,1,4)$. The price and fee can be chosen from the preceding intervals, with the modeled grid and cash constraints checked separately.

If buyer and seller share the posterior and a single seller can freely reprice after the experiment on an affordable grid of tick $\delta>0$, a profitable applied ask cannot leave buyer margin strictly greater than $\delta$ whenever the next tick is feasible. Raising the price by one tick would preserve strict buyer acceptance and improve seller payoff. Under that hypothesis a fee above $\delta$ cannot be recovered through that one follow-up trade. The information technology and the mechanism allocating its rents are distinct parameters. [Finite signaling](../foundations/Equilibria.md) · [Lean two-rate examples and grid bound](../../proofs/Figgie/OrderFlow.lean).
