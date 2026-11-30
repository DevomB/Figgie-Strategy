# Inventory reachability and minimum-cost accumulation

[Canonical parameters, admissibility and settlement](Figgie.md).

Consider a fixed goal suit and a known terminal inventory. The focal player owns $x$ cards, the $r$ named rivals own $y_1,\ldots,y_r$, and $G=x+\sum_j y_j$. The focal player can buy at most $b_j\le y_j$ cards from rival $j$ in successive one-card executions. Unless specified otherwise, rivals make no other trades, prices and capacities are committed, and the deadline permits all purchases under consideration. A capacity describes access to actual executions after any necessary reposts. [Earlier lead-gap and fixed-quote results](research/positions/AccumulationBounds.md#planning-for-a-tie-or-a-lead).

## The entire reachable interval

Write $\eta=1$ for a sole lead and $\eta=0$ for a tie-or-better. Let $Y_{\ell}$ be the sum of the $\ell$ largest rival holdings. For $G>0$, a plan of exactly $k$ purchases reaches the specified lead precisely when
$$
L_\eta\le k\le \sum_j b_j,qquad
L_\eta=\max\left\{0,\ \max_j(y_j-x+\eta-b_j),\quad
\max_{1\le \ell\le r}\left\lceil\frac{Y_{\ell}-\ell(x-\eta)}{\ell+1}\right\rceil\right\}.
$$

**Proof.** Each rival must sell at least $\ell_j(k)=(y_j-x-k+\eta)_+$. An integer vector of sales with sum $k$ exists iff $\ell_j(k)\le b_j$ for every $j$ and $\sum_j\ell_j(k)\le k\le\sum_jb_j$. After assigning the mandatory sales, distribute any remainder among unused capacities. The per-rival inequalities are exactly the second lower bound. The other lower bound follows from
$$
\sum_j (y_j-x-k+\eta)_+
=\max_{0\le \ell\le r}\big[Y_{\ell}-\ell(x+k-\eta)\big],
$$
where $Y_0=0$. The left side sums all positive entries, and the maximum over subsets of a fixed size uses the largest holdings. For the exceptional zero-own strict target, the displayed lower constraints already fail because $G>0$. With unrestricted access every positive deck admits a sole lead, achieved at the latest by buying all remaining goal cards. □

The tight term identifies a group of rivals that forces the transaction count. At $x=1$ and $(4,4,1)$ in a ten-card goal, the largest two force three purchases. One rival by itself only forces two. At $k=3$ the focal player becomes a sole leader by buying at least one from each four-card rival. Adding a zero rival with zero access leaves the interval unchanged when the focal target level is positive. Additional nonzero holdings can change the binding subset. [Lean interval and sorted-prefix lemmas](proofs/Figgie/Reachability.lean) · [Tropical geometry and card-movement stability](research/positions/TropicalReachability.md).

## Exact settlement targets and prices

Let $M=x+k$ and $A$ be a proposed set of rivals who tie the focal player for the win. For $j\in A$ the number of sales is fixed at $y_j-M$. For $j\notin A$ it is at least $(y_j-M+1)_+$. All bounds intersect $[0,b_j]$. For every $M$, integer allocations exist precisely when every resulting interval is nonempty and the sum of lower bounds is at most $k$ and the sum of upper bounds is at least $k$. The proof is the same remainder allocation. A loss is the union of cells with a specified witness rival who remains at least $M+1$ and adding the upper bound $y_j-M-1$ for that rival. When $M=0$ and $G>0$, all feasible zero-own plans lose. At $G=0$, every count is zero and the sole possible allocation shares the bonus among all seats. With no rivals the empty sums vanish and the focal seat is the sole leader even at zero.

For any such target, write $P_j(a)$ for the cost of the first $a$ purchases from seller $j$. If marginal prices are nonnegative and nondecreasing within each seller, first buy the mandatory prefixes. Then select the cheapest remaining marginal prices up to $k$, breaking ties in favor of earlier increments from the same seller. This minimizes cost. The global ordering honors all prefixes and attains the lower bound given by the cheapest increments when prefix constraints are dropped. The exchange argument is the separable convex resource-allocation principle. For arbitrary committed prices, the exact cost is the min-plus convolution of the $P_j$ restricted to their feasible intervals. Indeed, conditioning on the last seller's quantity leaves the identical problem for the preceding sellers. [Fox, discrete optimization by marginal analysis](https://pubsonline.informs.org/doi/abs/10.1287/mnsc.13.3.210).

Let $C(k,A)$ denote this minimum, $w$ the initial bonus share, and use the canonical $B(D)$ and redemption $r_g=r_{g(D)}$. The exact net value of a winning target is
$$
r_g k+B\left(\frac1{1+|A|}-w\right)-C(k,A).
$$
Use share zero for a losing target. With nonnegative purchase prices and a fixed cash balance $W$, a target is affordable iff $C(k,A)\le W$. Thus a profitable plan exists iff some affordable target has strictly positive net value. Comparing all affordable targets, including waiting, also gives the optimal accumulation plan in this protocol.

An official instance has goal row $(1,3,3,1)$. Two sellers with three each offer one card each at \$45. One purchase leaves the buyer with two while the other seller still holds three, so either first fill loses \$35 in immediate settlement value. The pair leaves the buyer sole leader with three and has net value $20+120-90=50$. Each seller initially owns half of the bonus, but whether they consent at \$45 depends on timing and their continuation. This example assumes committed fills. [Continuation externalities](CommonInformation.md).

## When a whole accumulation bundle is voluntary


In complete information, fix a buy-only bundle and its joint no-bundle fallback. Let $W_j$ be seller $j$'s terminal loss from the whole bundle, $R$ the buyer's gross gain, and $C\ge0$ the buyer's spending limit. An individual seller's share can rise if another seller loses more holdings. For example, starting from buyer and sellers $(0,6,9)$, buying one from the first and four from the second gives $(5,5,5)$. The first seller's bonus gain is $B/3$, so its net settlement loss is $r_g-B/3$.

Assume enforceable execution, continuous nonnegative prices and no per-fill caps. Each seller's total payment $a_j\ge0$ must satisfy $a_j>W_j$. Set $A=\sum_j(W_j)_+$. If some $W_j\ge0$, all participants can strictly gain exactly when $A<\min(R,C)$; each binding strict lower bound can be exceeded by a sufficiently small positive increment. If all $W_j<0$, zero payments already satisfy all sellers and the buyer strictly gains iff $R>0$. On a grid replace each term by the least feasible payment total strictly exceeding $W_j$ when attained, then check that the sum is strictly below $R$ and at most $C$. Each total must be implementable along its own prefix; additional cross-seller constraints need a joint payment check. [Bilateral reservation prices](Bargaining.md) · [Coalition payouts](CoalitionExternalities.md).


A legal terminal sequence can have positive continuation value and satisfy voluntary participation even when the first isolated purchase loses money. In the row $(1,2,2,3)$, let the middle two seats offer in order A, B, A, one card at \$25 each, with no other trades before settlement. The buyer ends with four after all fills and gains $30+120-75=75$. Fixing the offer price and giving each named seller a pass option, each willing fill gains the seller \$15 since neither starts or can finish with a share of the bonus along any path. In the last window the buyer takes only after at least one previous fill. In the first two windows a fill is optimal if the other available fills follow. After any one prior fill, taking both remaining fills gives \$90 relative to the current settlement, versus \$45 from only one. With zero prior fills and two windows remaining, taking both gives \$30, versus zero from skipping now and passing later. At the initial choice taking all three gives \$75, versus \$30 after an initial pass. Each quote is posted anew in its window after the reset. The known state and committed price grid are features of this reduced protocol.

## Hidden inventories

Let $\omega$ range over finitely many feasible inventory states with the same focal count. For a **single** named allocation of exactly $k$ that must work in every state, replace each lower bound by $\max_\omega\ell_j^\omega(k)$ and each capacity by $\min_\omega b_j^\omega$. Use the same interval test. Taking the maximum individual-state minimum answers a different question, in which the focal player learns the state before choosing counterparties.

For example, with focal count two and goal total eight, the rival rows $(3,1,2)$ and $(1,3,2)$ both allow a sole lead with one purchase. Each state requires a purchase from a different named rival. No common one-card plan works, even though all three rivals own a card in each state. Both states can share the same focal hand. If future rivals may trade freely after the focal plan, the model changes again. When rival cards can all be consolidated, a lead survives every such continuation iff the focal holding exceeds $G/2$. [Inventory support](InventoryConditioning.md) · [Majorization](Majorization.md) · [Unified strategy](OptimalStrategy.md).
