# Majorization and the cost of catching the leader

Fix the focal player's current goal holding $x$ and the total number of rival goal cards. Sort rival holdings in decreasing order. Write $y\succeq z$ if the first $k$ sorted holdings of $y$ sum to at least those of $z$ for every $k$, with equality for the full sum. This is majorization on the **rivals**, conditional on the focal hand. [Hardy, Littlewood and Pólya, convex inequalities](https://books.google.com/books?id=du3L0AEACAAJ).

**Proposition.** If $y\succeq z$, then for every purchase count $k$ and for either a tie-or-better or a sole lead,
$$
\sum_j(y_j-x-k+\eta)_+\ \ge\ \sum_j(z_j-x-k+\eta)_+.
$$
Under unrestricted access the minimum number of required purchases is therefore weakly higher for $y$. At a common nonnegative unit price, the cheapest cost of a given lead target is also weakly higher.

**Proof.** The positive-part sum is the maximum over sorted prefix sums minus the prefix length times $(x+k-\eta)$. Each term for $y$ exceeds or equals its counterpart for $z$. The test for feasibility is thus harder in $y$ for every $k$. Minimizing over feasible $k$ preserves the ordering. □

The full family of stop-loss sums also characterizes majorization. For each $k$ strictly between zero and the number of rivals,
$$
Y_k=\min_{u\in\mathbb R}\left[ku+\sum_j(y_j-u)_+\right].
$$
Each bracket is at least the sum of the largest $k$ holdings. Choosing $u$ between the $k$-th and $(k+1)$-st sorted holdings realizes equality. Thus a comparison of positive-part sums for **all** thresholds is equivalent to majorization at equal total. A given focal holding and a finite set of reachable purchases inspect only some thresholds and need not recover the whole order. [Lean sorted-prefix witness](proofs/Figgie/Reachability.lean).

Nonnegative access capacities that match player names generally destroy this ordering. The same sorted inventory $(3,2,1)$ with $x=2$ allows a sole lead in one fill only if the permitted seller is the three-card rival. Merely reassigning the three to an inaccessible rival produces a failure at that budget. The comparison can be strict under unrestricted access. With $x=2$ and $G=10$, the rivals $(4,2,2)$ require two purchases and $(6,1,1)$ require three. Both fit legal deals.

**Distributional extension.** If two rival-inventory posteriors with the same focal count admit a coupling $(Y,Z)$ with $Y\succeq Z$ almost surely, the minimum required purchases under $Y$ first-order stochastically dominate those under $Z$. Thus every increasing function of that minimum has weakly larger expectation under $Y$. At a common nonnegative price $p$, the probability of reaching a lead at a budget $W$ is weakly smaller under $Y$. This follows pointwise and then by averaging. A comparison of mean sorted prefix sums alone does not give the coupling or the ordering of the threshold event.

**Limit for economic valuation.** Holding the same focal count, a purchase from a given rival can have gross value \$130 in $(2,3,2,1)$ and \$70 in $(2,2,3,1)$ for an eight-card goal. The two rows have identical concentration statistics. Owning three after the purchase is a sole lead in the first and a tie in the second. Concentration orders a family of acquisition problems. Pricing still uses named counterparties, who currently receives the bonus, and executable prices. [Reachability](Reachability.md) · [Terminal settlement](Figgie.md).
