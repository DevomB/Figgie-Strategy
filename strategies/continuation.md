# Build a position or wait

**Use when** taking, selling, or passing changes the chance of future fills, a majority position, or the cash available for later actions.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Compare complete paths to a tie or lead

Track the specific rivals whose holdings need to fall, the cash needed in sequence, and the chance of new offers after each reset. Compare the best continuation after taking with the best continuation after passing. The [target feasibility formulas](../research/positions/AccumulationBounds.md#planning-for-a-tie-or-a-lead) give the inventory restrictions by seller.

For a finite trading model, state $I$ includes your cash, inventory, time left, the book, and beliefs over hidden holdings and opponent behavior. For each legal action $a$, list its possible next observations $o$ with probabilities conditional on $I,a$. The optimal expected terminal utility satisfies
$$
J(I)=\max_{a\in A(I)}\sum_o\Pr(o\mid I,a)J(I^{a,o}).
$$
At settlement, $J$ is the posterior expectation of terminal utility. To derive the recursion, fix the first action and condition on its observable outcomes. Within each outcome choose the best remaining admissible plan, then compare the first actions. A random mixture of first actions cannot beat the best value because its expectation is a convex combination of their values. The Lean proof verifies both dominance and attainability for finite observation trees. Its chance branches must be observations the player receives. Invisible holdings must be integrated in the branch probabilities and payouts.[^bellman]

## Worked sequence

In the [two-trade puzzle](../Sequences.md), the first fill loses \$10 at immediate settlement. Under the stated quote law, taking it and then only the favorable follow-up earns \$3.75 in expectation. Starting requires at least \$50 for both payments, and the stated reset window must survive with probability above $8/11$. The same puzzle derives the downside penalty at which passing becomes optimal.

The [two-window equilibrium](../CommonInformation.md#the-g2-continuation-externality) shows when the first seller bears a future bonus loss and when downstream repricing removes the buyer’s incentive to start the path.

## When to wait

Passing one trade preserves the option to act later. Waiting throughout the round has a [full-table Nash result](../research/foundations/Equilibria.md#a-nash-equilibrium-with-universal-waiting) when every seat waits and a [unilateral freeze guarantee](../Regimes.md#two-player-variant) in the two-seat variant. At a live multiplayer table, waiting permits rivals to trade. If the value of acting comes specifically from blocking their execution, see [defensive resets](defensive-resets.md).

[^bellman]: [DecisionTree.dominates and DecisionTree.optimal_attainable](../proofs/Figgie/Decision.lean) use structural induction. At chance nodes nonnegative branch weights preserve the induction inequalities. At choice nodes one of the attaining child values is maximal.
