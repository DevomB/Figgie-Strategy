# Strategy evaluation

[Playbook](../Strategy.md) · [Opening benchmark](../Benchmarks.md).

## Compare policies on the same opportunities

The first comparison uses a final quote drawn by a declared policy from the exact deal distribution. It computes incremental chips, execution frequency, and the frequency of trades in the wrong suit. It compares the optimal contingent action with face-value pricing, restricting purchases to a most likely goal, and ignoring an inventory-dependent quote rule. The calculations cover both taking offers and hitting bids at four and five seats. [Exact opening benchmarks](../Benchmarks.md).

With live rounds, compare methods on the same information regime. A skipped terminal trade can be scored from a complete revealed ledger if the candidate sale was feasible and both choices would have settled immediately. A counterfactual continuation needs evidence about what would have followed the action. In a controlled final-window trial with a recorded randomized action probability $b(a\mid I)>0$, the value of a deterministic rule $\pi$ can be estimated from
$$
\frac{1}{N}\sum_{j=1}^N
\frac{\mathbf 1\{A_j=\pi(I_j)\}R_j}{b(A_j\mid I_j)} .
$$
Conditional on $I_j$, the probability of the matching action cancels its denominator. This gives an unbiased mean when action assignment is randomized as recorded and the action has support wherever the rule uses it. For full-round testing, use simulated or controlled tables with specified execution and response policies. Exact improvement in an opening experiment gives a benchmark under its stated distribution.[^measurement]

[^measurement]: The expectation identity conditions first on the state and then on the randomized action. For state $I$, each action $a$ has expected contribution $b(a\mid I)\mathbf 1\{a=\pi(I)\}\mathbb E[R\mid I,a]/b(a\mid I)$. It holds for a tested opportunity distribution and a model in which the prescribed action produces the same outcome law as in the trial.
