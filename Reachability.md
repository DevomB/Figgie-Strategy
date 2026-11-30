# Inventory reachability and minimum-cost accumulation

Consider a fixed goal suit and a known terminal inventory. The focal player owns $x$ cards, the $r$ named rivals own $y_1,\ldots,y_r$, and $G=x+\sum_j y_j\in\{8,10\}$. The focal player can buy at most $b_j\le y_j$ cards from rival $j$ in successive one-card executions. Unless specified otherwise, rivals make no other trades, prices and capacities are committed, and the deadline permits all purchases under consideration. A capacity describes access to actual executions after any necessary reposts. [Earlier lead-gap and fixed-quote results](research/positions/AccumulationBounds.md#planning-for-a-tie-or-a-lead).

## The entire reachable interval

Write $\eta=1$ for a sole lead and $\eta=0$ for a tie-or-better. Let $Y_m$ be the sum of the $m$ largest rival holdings. For $G>0$, a plan of exactly $k$ purchases reaches the specified lead precisely when
$$
L_\eta\le k\le \sum_j b_j,qquad
L_\eta=\max\left\{0,\ \max_j(y_j-x+\eta-b_j),\quad
\max_{1\le m\le r}\left\lceil\frac{Y_m-m(x-\eta)}{m+1}\right\rceil\right\}.
$$

**Proof.** Except for a strict target with $x+k=0$, each rival must sell at least $\ell_j(k)=(y_j-x-k+\eta)_+$. An integer vector of sales with sum $k$ exists iff $\ell_j(k)\le b_j$ for every $j$ and $\sum_j\ell_j(k)\le k\le\sum_jb_j$. After assigning the mandatory sales, distribute any remainder among unused capacities. The per-rival inequalities are exactly the second lower bound. The other lower bound follows from
$$
\sum_j (y_j-x-k+\eta)_+
=\max_{0\le m\le r}\big[Y_m-m(x+k-\eta)\big],
$$
where $Y_0=0$. The left side sums all positive entries, and the maximum over subsets of a fixed size uses the largest holdings. For the exceptional zero-own strict target, the displayed lower constraints already fail because $G>0$. With unrestricted access every positive deck admits a sole lead, achieved at the latest by buying all remaining goal cards. □

The tight term identifies a group of rivals that forces the transaction count. At $x=1$ and $(4,4,1)$ in a ten-card goal, the largest two force three purchases. One rival by itself only forces two. At $k=3$ the focal player becomes a sole leader by buying at least one from each four-card rival. The goal row fits a four-seat deal, and a zero-holding fifth seat also fits. Adding a seat changes the subset constraints when that seat holds cards. [Lean interval and sorted-prefix lemmas](proofs/Figgie/Reachability.lean) · [Tropical geometry and card-movement stability](research/positions/TropicalReachability.md).

## Exact settlement targets and prices

Let $M=x+k$ and $A$ be a proposed set of rivals who tie the focal player for the win. For $j\in A$ the number of sales is fixed at $y_j-M$. For $j\notin A$ it is at least $(y_j-M+1)_+$. All bounds intersect $[0,b_j]$. For $M>0$, integer allocations exist precisely when every resulting interval is nonempty and the sum of lower bounds is at most $k$ and the sum of upper bounds is at least $k$. The proof is the same remainder allocation. A loss can be included by enumerating the rival who remains at least $M+1$ and adding the upper bound $y_j-M-1$ for that rival. When $M=0$ and $G>0$, all feasible zero-own plans lose.

For any such target, write $P_j(a)$ for the cost of the first $a$ purchases from seller $j$. If marginal prices are nonnegative and nondecreasing within each seller, first buy the mandatory prefixes. Then select the cheapest remaining marginal prices up to $k$, breaking ties in favor of earlier increments from the same seller. This minimizes cost. The global ordering honors all prefixes and attains the lower bound given by the cheapest increments when prefix constraints are dropped. The exchange argument is the separable convex resource-allocation principle. For arbitrary committed prices, the exact cost is the min-plus convolution of the $P_j$ restricted to their feasible intervals. Indeed, conditioning on the last seller's quantity leaves the identical problem for the preceding sellers. [Fox, discrete optimization by marginal analysis](https://pubsonline.informs.org/doi/abs/10.1287/mnsc.13.3.210).

Let $C(k,A)$ denote this minimum, $w$ the initial bonus share, and $B=200-10G$. The exact net value of a winning target is
$$
10k+B\left(\frac1{1+|A|}-w\right)-C(k,A).
$$
Use share zero for a losing target. With nonnegative purchase prices and a fixed cash balance $W$, a target is affordable iff $C(k,A)\le W$. Thus a profitable plan exists iff some affordable target has strictly positive net value. Comparing all affordable targets, including waiting, also gives the optimal accumulation plan in this protocol.

For four or five seats take the goal row $(1,3,3,1)$, appending zero at five seats. Two sellers with three each offer one card each at \$45. One purchase leaves the buyer with two while the other seller still holds three, so either first fill loses \$35 in immediate settlement value. The pair leaves the buyer sole leader with three and has net value $20+120-90=50$. Each seller initially owns half of the bonus, but whether they consent at \$45 depends on timing and their continuation. This example assumes committed fills. [Continuation externalities](CommonInformation.md).

## When a whole accumulation bundle is voluntary

In complete information, fix a buy-only bundle and a joint no-bundle fallback at the current allocation. For each participating seller $j$, let $D_j$ be their terminal loss from the **whole** bundle. It is at least the face value of their sales since reducing their own count and increasing the buyer's cannot improve their bonus share. Write $R$ for the buyer's gross settlement gain and $W$ for the buyer's current spending limit. With continuous nonnegative prices, no per-fill limits and enforceable execution, all participants can gain strictly iff
$$
\sum_j D_j < \min\{R,W\}.
$$
Every seller must receive strictly above $D_j$. Conversely distribute a sufficiently small positive increment to each seller and split their assigned total over their fills. The sum can lie below both $R$ and $W$. With ticks or per-fill price restrictions, replace each $D_j$ by the smallest executable seller total strictly above it, and require their sum to be strictly below $R$ and weakly below $W$. A seller's minimum must be evaluated on the whole bundle and the stated fallback. [Bilateral reservation prices](Bargaining.md) · [Coalition payouts](CoalitionExternalities.md).

A legal terminal sequence can have positive continuation value and satisfy voluntary participation even when the first isolated purchase loses money. In the row $(1,2,2,3)$, let the middle two seats offer in order A, B, A, one card at \$25 each, with no other trades before settlement. The buyer ends with four after all fills and gains $30+120-75=75$. Fixing the offer price and giving each named seller a pass option, each willing fill gains the seller \$15 since neither starts or can finish with a share of the bonus along any path. In the last window the buyer takes only after at least one previous fill. In the first two windows a fill is optimal if the other available fills follow. After any one prior fill, taking both remaining fills gives \$90 relative to the current settlement, versus \$45 from only one. With zero prior fills and two windows remaining, taking both gives \$30, versus zero from skipping now and passing later. At the initial choice taking all three gives \$75, versus \$30 after an initial pass. Each quote is posted anew in its window after the reset. The known state and committed price grid are features of this reduced protocol. The example also fits five seats by appending zero.

## Hidden inventories

Let $\omega$ range over finitely many feasible inventory states with the same focal count. For a **single** named allocation of exactly $k$ that must work in every state, replace each lower bound by $\max_\omega\ell_j^\omega(k)$ and each capacity by $\min_\omega b_j^\omega$. Use the same interval test. Taking the maximum individual-state minimum answers a different question, in which the focal player learns the state before choosing counterparties.

For example, with focal count two and goal total eight, the rival rows $(3,1,2)$ and $(1,3,2)$ both allow a sole lead with one purchase. Each state requires a purchase from a different named rival. No common one-card plan works, even though all three rivals own a card in each state. Both states can share the same focal hand. If future rivals may trade freely after the focal plan, the model changes again. When rival cards can all be consolidated, a lead survives every such continuation iff the focal holding exceeds $G/2$. [Inventory support](InventoryConditioning.md) · [Majorization](Majorization.md) · [Unified strategy](OptimalStrategy.md).
