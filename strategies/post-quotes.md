# Post or penny a quote

**Use when** you set the price and another player decides whether to fill.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Compare candidate prices and passing

Use the same time window for all candidate prices. If there can be only one remaining fill, use its selection-adjusted margin. With later opportunities, value the filled and unfilled branches with [continuation](continuation.md).

When a posted bid can only change whether one final purchase occurs, the incremental value is
$$
\Pr(F_p)\left(\mathbb E[V\mid F_p]-p\right).
$$
$F_p$ is the fill event at price $p$ and $V$ is the counterparty-specific gross value. A sell offer earns $\Pr(F_p)(p-\mathbb E[C\mid F_p])$. If several seats can fill, the expectation averages over who actually takes it. Evaluating a price using an unconditional value can price the wrong set of counterparties. With continuation, use the value of each observation and execution outcome from the continuation analysis.

Consider a simplified priority model in which a one-dollar improvement preserves all original fills with the same named counterparty and generates additional fills $A$. A buy bid that moves from $p$ to $p+1$ changes EV by exactly
$$
\Pr(A)\bigl(\mathbb E[V\mid A]-(p+1)\bigr)-\Pr(F_p).
$$
The second term is the extra dollar on fills you would already have received. A sell offer improving from $p$ to $p-1$ has the corresponding added-fill margin $\Pr(A)((p-1)-\mathbb E[C\mid A])$ and pays the same one-dollar cost on old fills. For example, a penny that preserves a 25% fill chance and adds a 10% chance at \$3 net on added fills is worth \$0.05 per quote opportunity. If repricing changes counterparties or loses fills, use the difference of the full price-specific expectations.[^penny]

When opposing acceptance depends on fixed reservation thresholds, the set of fills is constant between threshold prices. For a buy quote on such a plateau, the smallest affordable price weakly dominates the others because the cash payment rises and the fills stay fixed. For a sell quote, use the highest price on the plateau. This reduces the price search to threshold changes and the option to abstain. In a signaling model, changing price can change what buyers or sellers believe and must be evaluated with the specified response. The last-quote games give an exact example where the party naming the price captures the surplus. [Last-quote equilibrium](../research/foundations/Equilibria.md#equilibrium-of-a-last-quote).

## Evidence and boundaries

The [opening price sweep](../Benchmarks.md#price-sensitivity) prices taking an exogenous quote. Estimating the best posted price requires a response model for counterparties, quote priority and expiry. When the price itself reveals private information, see [strategic signaling](strategic-signaling.md).

[^penny]: Subtract the gain at the old price from the gain at the improved price, grouping the common fills separately from the added ones. The buy and sell identities are in [Decision](../proofs/Figgie/Decision.lean).
