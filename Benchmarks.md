# Opening policy value as a function of price

Following the [parameterized model](Figgie.md), fix the pre-decision information experiment and the quote-generation mechanism, with no subsequent opportunities. This section compares policies under one common law. Its functions apply to any capacities, deck prior and price domain.

## Bayes value, regret and execution rates

For observable quote cells $e$, let $m_e\ge0$ be their joint masses including feasibility, with $\sum_e m_e\le1$. Write $v_e$ for the conditional buy cap and $c_e$ for the conditional sell floor. Unavailable or infeasible trials have zero incremental payoff. At a common tested price $p$, in the range where the cell law and feasibility are unchanged,
$$
A(p)=\sum_e m_e(v_e-p)_+,\qquad S(p)=\sum_e m_e(p-c_e)_+.
$$
These are convex piecewise-linear for finite cells. The one-sided slopes of $A$ are $-\sum_{v_e\ge p}m_e$ on the left and $-\sum_{v_e>p}m_e$ on the right. For $S$ they are $\sum_{c_e<p}m_e$ and $\sum_{c_e\le p}m_e$, respectively. Each cell contributes one kink, proving the identities. The strict-taking execution probability is therefore $-A'_+(p)$ or $S'_-(p)$. The same expectation formulas and one-sided derivatives hold for general distributions by dominated convergence. Where quote behavior or cash feasibility changes with $p$, compute the new joint law before comparing prices; slope identities within a fixed experiment do not order endogenous execution rates.

For conditional gain $g_e$, a policy taking with probability $q_e$ loses $m_e[(g_e)_+-q_e g_e]$ relative to optimal in that cell. A deterministic policy therefore pays precisely $m_e|g_e|$ on sign disagreements. If it trades by the sign of $\hat g_e$, the loss is at most $m_e|g_e-\hat g_e|$ because a regretful sign difference places zero between the two margins. A cap that ignores a nonnegative purchase premium can only introduce false negatives when calibrated to the same face posterior. A selling rule ignoring the bonus can only introduce false positives. A restriction to a set of eligible suits forfeits the sum of positive opportunity margins in excluded cells. These are exact comparisons on the same law and price.

For a buy with $0<p<\inf r$ over goal worlds under the equal-split rule, every goal fill yields a positive settlement gain net of price and every off-goal fill loses. Its loss probability conditional on execution is the quote-selected non-goal mass divided by executed mass. Both loss probability and net expectation are needed to characterize this decision. A positive expectation is consistent with arbitrarily high loss probability across models when the rare prize is allowed to grow and the posterior and pool move together.

## Evaluation under modeled quote laws

The [quote-cell formula](research/opening/BenchmarkMethod.md) computes the masses and joint moments. A gate based on a counterparty's holding at least $k$ cards is one likelihood family. The [strategic selection analysis](research/foundations/Equilibria.md) explains why possession alone can be a poor approximation when prices are chosen by an informed seller. Quote experiments are parameterized extensions of the official settlement and deal.
