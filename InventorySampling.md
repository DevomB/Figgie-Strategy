# Inventory sampling after strategic quotes

[Canonical parameters, admissibility and settlement](Figgie.md).

The Figgie inventory posterior has an exact combinatorial structure. With mechanical ledger constraints alone, small inventory swaps connect every feasible deal of a fixed deck. A quote likelihood can split that support even when each quote depends only on the trader's own hand. The example below gives a connected mechanical problem, a disconnected conditioned problem, and a nonempty range of asks whose take decision flips if inference gets stuck.

The [inventory-conditioning model](InventoryConditioning.md) derives the exact posterior for row-local evidence, including this disconnected support.

## Reach every mechanically feasible table

Fix the deck $D$ and the focal starting hand $A_i=a$. For the rival seats retain initial suit counts $X_{is}$. Each row sums to its original hand size, and each column sums to the deck count minus the focal holding. The execution ledger requires $X_{is}\ge L_{is}$, where $L_{is}$ is the deepest cumulative deficit for that cell. Subtract those lower bounds and work with $A=X-L$. The resulting tables are nonnegative integers with fixed row and column sums. Each seat and suit pair can hold any nonnegative slack consistent with those margins. [Ledger derivation](research/foundations/Inference.md#what-the-ledger-proves).

A move deletes one unit from cells $(i,j),(\ell,k)$ and adds one to $(i,k),(\ell,j)$, for distinct rows $i,\ell$ and columns $j,k$. Apply it only when both deleted amounts are positive. The move preserves the margins and nonnegativity.

To connect a current table $A$ to a target table $B$, choose a row $i$ where they differ. Equal row sums give an excess cell $j$ and a deficit cell $k$. Because $A_{ik}<B_{ik}$ and the column $k$ sums match, some other row $\ell$ has $A_{\ell k}>B_{\ell k}$. Use the move just described. Both decremented cells remain nonnegative. Three cells get one unit closer to the target, while $(\ell,j)$ can get at most one unit farther away. Thus that move decreases $\sum_{i,s}|A_{is}-B_{is}|$ by at least two. Repeating terminates at $B$ in at most half the initial sum of absolute differences.[^connectivity]

This argument concerns a fixed deck, lower bounds, and the known focal row. A sampler across deck types needs separate transitions or exact averaging over the possible deck margins.


### Structural restrictions and legal moves

When all integer tables satisfy the same entrywise intervals (including structural zeros), subtract their lower bounds. For two feasible tables orient a bipartite edge from row to column where the source has a surplus and in reverse where it has a deficit, repeating edge multiplicities by the absolute differences. At each vertex the oriented degrees balance by the margins, so this difference decomposes into directed alternating cycles. Changing one card along each cycle toward the destination never overshoots an entry, hence preserves every interval including zeros and upper bounds. This proves connectivity under all allowed alternating simple cycles. A chordless allowed cycle of length greater than four can give a fiber with only its two alternating unit matchings (unit margins on its vertices and zero elsewhere); four-cell switches cannot connect those matchings. Strategic row support is richer than entrywise bounds and can require the [balanced row moves in the lifted fiber](InventoryConditioning.md#minimal-balanced-changes-on-restricted-supports). For arbitrary positive filtering, connectivity of the proposal graph induced by positive-posterior vertices is necessary and sufficient for irreducibility of a Metropolis kernel with positive two-way proposals on graph edges. A lazy holding probability guarantees aperiodicity. [Diaconis and Sturmfels, Markov bases](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Diaconis/Diaconis8.pdf).

## Weight the moves by observed actions

The deal weight on a fixed-deck inventory matrix is proportional to $\prod_s d_s!/\prod_{i,s}X_{is}!$. Let $\ell(X)$ be the likelihood of the observed quote record under a fixed policy model. For a feasible move $X\to Y$ as above, cancel every unchanged factorial to get
$$
\frac{W(Y)\ell(Y)}{W(X)\ell(X)}
=\frac{X_{ij}X_{\ell k}}{(X_{ik}+1)(X_{\ell j}+1)}
  \frac{\ell(Y)}{\ell(X)} .
$$
Here the factorials use the actual initial counts $X$, while the proposal may be constructed on the slack table $A$. Substituting slack counts into the likelihood ratio would weight a different distribution.

Choose oriented moves with symmetric proposal probabilities, reject infeasible candidates, and accept a feasible candidate with probability equal to the smaller of one and the target ratio. At distinct positive-weight states $x,y$, the unnormalized mass moved in each direction is the common proposal probability times $\min(W(x)\ell(x),W(y)\ell(y))$. Thus the normalized target is stationary. Adding a probability of staying put makes the chain aperiodic. With strictly positive likelihood on each feasible table, every edge in the connectivity proof has a positive chance of being used, so the stationary distribution is unique.[^balance]

## Three local quotes can disconnect the global posterior

Take four players, the deck $(12,8,10,10)$ in spades, clubs, hearts, diamonds order, and a focal hand $(3,2,2,3)$. Clubs are the goal. The three rival rows have club totals completing six remaining clubs, and the full remaining margins are $(9,6,8,7)$. Consider two entire rival tables.

| Seat | First table $T$ | Second table $U$ |
| --- | --- | --- |
| A | $(3,2,3,2)$ | $(2,3,3,2)$ |
| B | $(3,2,3,2)$ | $(3,1,4,2)$ |
| C | $(3,2,2,3)$ | $(4,2,1,3)$ |

Suppose the quote protocol gives each seat a chance to post a distinctive mark, and each seat posts it exactly when their full hand matches one of their two rows in the table. This policy is local to each seat. Condition on seeing all three marks. Each row must be one of its two candidates. Choosing the second row instead of the first adds
$$
(-1,1,0,0),\quad(0,-1,1,0),\quad(1,0,-1,0)
$$
for A, B and C, respectively. Column conservation forces all three choices to be made together or none at all. Hence only $T$ and $U$ have positive likelihood and satisfy the margins. They differ in six cells. A move touching only four cells cannot connect them, so a sampler limited to such moves stays forever in whichever table was used to initialize it.[^disconnected]

Moving all three rows together is a single cycle of transfers between inventory cells. Its weight ratio is
$$
\frac{W(U)}{W(T)}=\frac{3}{3}\cdot\frac{2}{4}\cdot\frac{2}{4}=\frac14.
$$
The posterior therefore assigns probability $4/5$ to $T$ and $1/5$ to $U$. The underlying proposal can include the six-cell cycle in either orientation. If the two orientations have equal proposal probability, this move accepts from $T$ to $U$ with probability $1/4$ and in the other direction with probability one.[^ratio]


Consider a standing ask $p$ from B. On $T$ all goal counts tie and buying from B makes the focal seat sole leader, giving cap $V_T=r+3B/4$. On $U$ a buy ties A, giving $V_U=r+B/2$. B’s cost is at most $r+B/4$ in either world. For $B>0$ every affordable ask in $(V_U,\Pr(T\mid\text{marks})V_T+\Pr(U\mid\text{marks})V_U)$ yields a strict true posterior buy and a strict pass if the chain sees only $U$. An overpriced quote above the true cap but below $V_T$ gives the reverse error if the chain sees only $T$. This sensitivity requires different component values and posterior selection that gives positive mass to both. [Exact posterior and verified witness](InventoryConditioning.md#the-disconnected-quote-posterior). [^pricing]

## A diagnostic for almost disconnected support

Suppose every feasible four-cell neighbor of $T$ has quote likelihood at most $\epsilon$ relative to $T$, while $U$ keeps its original weight. With positive likelihood everywhere, the four-cell chain is connected but can be slow. Let $M$ bound the deal-weight ratio $W(Y)/W(T)$ for each feasible four-cell neighbor $Y$ of $T$. Each proposed move away from $T$ accepts with probability at most $\epsilon M$. When $\epsilon M\le1$, the probability the chain is still at its initial table after $k$ steps without any exit is at least $(1-\epsilon M)^k$. The expected time to first exit is at least $1/(\epsilon M)$. This follows by summing the survival probabilities. Making a hard quote rule slightly noisy can therefore leave a numerical pricing problem even after restoring formal connectivity.[^slow]

For hard quote constraints, an exact mechanical-deal proposal with positive support over all feasible tables can supply jumps between components. An independent proposal law $q(y)$ requires the acceptance ratio $\pi(y)q(x)/(\pi(x)q(y))$, where $\pi$ is the target posterior mass. A targeted longer cycle can make the critical jump cheaper. The exact two-table posterior identifies which probability mass a local move misses. If the feasible fiber is small enough, exact coefficient extraction and enumeration remain a direct comparison.[^balance]

[^connectivity]: Subtraction of the observed bounds is a bijection between mechanically feasible tables and slack tables with the shifted margins. The three decreasing cells and the fourth changing by at most one give the distance bound.
[^balance]: For a symmetric proposal $\rho(x,y)$, the accepted flow is $\rho(x,y)\min(\pi(x),\pi(y))$. For an independent proposal it is $\min(\pi(x)q(y),\pi(y)q(x))$. Both identities follow by substituting the acceptance probabilities and hold even if some target states have zero mass, when the chain starts on positive support.
[^disconnected]: [disconnected_quote_filter](proofs/Figgie/InventoryFiber.lean) enumerates the eight row choices, checks row and column totals, and checks that the only two retained tables differ in six cells.
[^ratio]: [disconnected_quote_posterior](proofs/Figgie/InventoryFiber.lean) checks the factorial weight ratio and exact posterior mass.
[^pricing]: [disconnected_quote_pricing](proofs/Figgie/InventoryFiber.lean) checks both buyer values and seller costs and verifies the expected \$4 margin.
[^slow]: Each step conditioned on no previous exit is still at $T$, with exit probability bounded by $\epsilon M$. Summing the resulting geometric lower bound gives the expected exit time. Zero escape probability gives infinite waiting time.
