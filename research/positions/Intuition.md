# Quantifying Figgie intuition

[Canonical parameters, admissibility and settlement](../../Figgie.md).

These diagnostics use the [private deck posterior](../foundations/Inference.md), [table-size geometry](../../Regimes.md) and a stated quote model. [Unified decision theorem](../../OptimalStrategy.md).

## Putting numbers on intuition

For a named feasible buy, let $q$ be the posterior that the suit is the goal, $\rho$ the probability it raises your share conditional on the suit being the goal, and $\ell$ the mean dollar bonus increment conditional on both. Then the terminal buy cap is
$$
q(\bar r+\rho\ell).
$$
Here $\bar r$ is the expected redemption conditional on the quote and the suit being the goal. When a conditioning event is impossible, its term contributes zero. The formula follows by splitting the face and bonus payments and conditioning on the worlds where the bonus actually moves. It separates three different reads. “This is the suit” is $q$. “My next card matters” is $\rho$. “It matters a lot” is $\ell$. To estimate $\rho$ from imperfect information, count posterior mass on the tie, one-behind, and two-behind-with-sole-leader rows. A sale uses the corresponding probability and size of lost share.

The formula also gives a break-even pivotal probability. At an offer of $p$ dollars, with $q,\ell>0$, buying has positive value precisely when
$$
\rho>\frac{p/q-\bar r}{\ell}.
$$
A lower-confidence suit is the better buy exactly when its additional pivotal premium exceeds its conditional face-value deficit. [^intuition]

| Regime | What to quantify | How to play it |
| --- | --- | --- |
| Trade for face value | Small expected bonus increment and little chance of reaching a better position before settlement | Trade against the conditional $q\bar r$ value, with a small bonus adjustment if warranted. |
| Contest the bonus now | High pivotal probability, especially against a specific seat | Compare the bonus change by seller, then take or quote against that cap. A higher price from the leader can be the better trade. |
| Build a position | An attainable tie or lead with multiple fills | Count the required cards by seller. Pay to start the sequence when the chance-weighted payout covers its costs. |
| Protect the lead | Probability a sale gives away any share, and the size of the loss | Sell where your lead survives. For a two-card lead, demand a premium from a top rival or find another buyer. |
| Test a noisy read | How strongly a quote or fill could select particular worlds | Compute the maximum likely selection bias the trade can withstand. Pass if the estimated edge depends on a fragile read. |

These regimes can coexist under an uncertain deck. A single bid might pay face value in some goal worlds, win the whole pot bonus in others, and pay nothing in non-goal worlds. Weight the branches and compare the proposed action against passing. Near the deadline use the one-transfer figures when both taking and passing lead directly to settlement. Earlier, decide whether the executable paths to a better position change that choice. Opening probabilities describe a fixed feasible seller. Taking an observed quote or posting a bid calls for conditioning on the seller's behavior as well.

The quadratic scoring identity for a forecast over any finite suit set $\hat p$ is
$$
\mathbb E\!\left[\sum_s(\hat p_s-\mathbf 1\{g=s\})^2\right]
=1-\sum_s p_s^2+\sum_s(\hat p_s-p_s)^2,
$$
where $p$ is the true conditional goal distribution. Expanding the square shows that the expected loss is minimized by reporting $p$. The same argument applies to the binary event that an identified trade would change your bonus share.

[^intuition]: The three factors come from the law of total expectation. The break-even inequality is checked by [quote_pivot_threshold](../../proofs/Figgie/Decision.lean#L40). The worst-case likelihood calculation in the main derivation quantifies the last table row using $\mathbb E[Y_+]/\mathbb E[Y_-]$, where $Y$ is the transaction gain.
