# Capacitated transfer networks and inventory dominance

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Fix a suit $s$ and suppress it from the notation. Seat $i\in I$ holds $K_i\in\mathbb Z_{\ge0}$ cards, targets $K_i'$ are admissible profiles with $\sum_iK_i'=\sum_iK_i$ (column sums are invariant under internal transfers, by the [canonical model](../../Figgie.md#parameters-and-admissibility)), and $c_i\ge0$ is the number of cards seat $i$ can part with — a credit limit, or the quantity a rival will sell at the quoted price. Write $z_i=K_i-K_i'\in\mathbb Z$ for the surplus; $\sum_iz_i=0$. Throughout, $B$ is the settlement bonus ($B=120$ when the goal total is $8$, $B=100$ when it is $10$) and $H$ is a seat's cash.

## 1. The general directed network

Let $G=(V,E)$ be a directed multigraph with arc capacities $u:E\to[0,\infty)$ and node imbalances $b:V\to\mathbb R$, $\sum_vb_v=0$; a flow $x\ge0$ is *feasible* if $x_e\le u_e$ and $\operatorname{out}_x(v)-\operatorname{in}_x(v)=b_v$ for all $v$. For $S\subseteq V$ write $\delta^+(S)$ for the arcs leaving $S$ and $b(S)=\sum_{v\in S}b_v$.

**Theorem 1 (Hoffman's circulation condition, directed form).** A feasible flow exists iff
$$
b(S)\ \le\ u\bigl(\delta^+(S)\bigr)\qquad\text{for every }S\subseteq V .
$$

*Proof.* Necessity: sum the divergence equations over $S$; the net outflow $b(S)$ can use only arcs of $\delta^+(S)$, each of capacity $u_e$. Sufficiency: add a super-source and super-sink and apply max-flow min-cut; the cuts separating them are exactly the sets above after subtracting the artificial arcs, whose capacities are $b_v^\pm$. $\square$

The previous version's condition, $\sum_{i\in S}z_i\le\sum_{i\in S}c_i$, is the special case $V=I$, arcs $i\to j$ for $i\ne j$ of infinite capacity, and a per-seat outflow cap $\sum_{j\ne i}x_{ij}\le c_i$: it coincides with Theorem 1 only because every arc starting at a seat of $S$ leaves $S$. With bounded arc capacities, or with an intermediate node such as a broker who warehouses cards, the cut capacity $u(\delta^+(S))$ and the sum of node outflow caps differ, and only the former is correct — a set $S$ can have generous per-seat caps and still be cut off by a thin bottleneck arc.

**Theorem 2 (fixed-target integrality).** If $b$ and $u$ are integral and $G$ has an integer node-arc incidence matrix (which every directed graph does), then a feasible flow implies an integral feasible flow.

*Proof.* The node-arc incidence matrix of a directed graph is totally unimodular; adjoining the identity for $x\le u$ preserves total unimodularity; an integral right-hand side then yields integral vertices [Hoffman]. $\square$

**Theorem 3 (cut certificate).** Infeasibility is certified by a single set $S$ with $b(S)>u(\delta^+(S))$ (Theorem 1), and the certificate can be taken as $\mathbf 1_S$; equivalently the minimum cut of the augmented network is a dual optimum of the flow problem.

*Proof.* Farkas' lemma applied to $\{x\ge0,\ x\le u,\ \operatorname{div}x=b\}$ produces a dual vector; by the max-flow min-cut theorem on the augmented network a dual optimum is attained at a cut, and by Theorem 1 that cut is violated exactly when the flow is infeasible. $\square$

**Theorem 4 (what integrality does not survive).** Theorems 2–3 concern a *fixed* right-hand side and a *linear* objective. They fail for

1. **Cash or cross-position budgets.** Let $V=\{1,2\}$ and let the only route be two parallel arcs $1\to2$ with unit prices $2$ and $3$ and cash $H=3$: the LP relaxation buys $1.5$ units on the cheap arc at cost $3$, a non-integral optimum strictly better than the unique integral value $1$. The row $(2,3)$ adjoined to the incidence matrix destroys total unimodularity, so the constraint matrix is no longer a network matrix.
2. **Leader constraints.** If a leader chooses capacities $u$ under a budget and the follower solves the flow, the leader's feasible set is the *projection* of a polyhedron; projections of integral polyhedra need not be integral, and the bilevel problem contains 0–1 programming.
3. **Nonlinear bonus payoffs.** The settlement value is not linear in the holding vector (§4), so the min-cut duality of Theorem 3 has no counterpart and the optimum need not be a vertex.

## 2. Fixed-target reachability in Figgie

**Theorem 5 (single-seat reachability, sharp).** Let the goal total be $G\in\{8,10\}$ and seat $i$ hold $K_i$ goal cards. With cash $H$ and unit purchase price $p>0$, and a rival supply schedule $S_j(p)$ (cards rival $j$ will sell at price $p$), the target $G$ is attainable iff
$$
G-K_i\ \le\ \min\Big(\Big\lfloor\frac{H}{p}\Big\rfloor,\ \sum_{j\ne i}S_j(p)\Big).
$$

*Proof.* The receiver is a single node, so every binding cut of Theorem 1 is $\{i\}$ (supply) or the cash side (budget); both are necessary and jointly sufficient because receipts are free. $\square$

Since $G\le10$ and $K_i\ge0$, the target involves at most ten purchases, so the constraint set of Theorem 5 is small; whether the supply or the budget term binds depends on $(H,p,S)$, and at the canonical scale ($H=200$, $p=20$) the budget allows ten cards, the largest possible purchase, so it is slack whenever any rival sells.

**Theorem 6 (minimum expenditure).** Let rivals post reserve prices $p_1\le\dots\le p_M$, one per card. The minimum expenditure to acquire $d$ cards is $\sum_{k\le d}p_k$, attained by buying the $d$ cheapest; the function is convex and piecewise linear in $d$ with nondecreasing slopes $p_d$.

*Proof.* Any purchase of $d$ cards pays at least the $d$ smallest reserves; buying those is feasible. $\square$

**Theorem 7 (supply is nondecreasing in price).** Each rival's supply $S_j(p)$ — the quantity offered at price $p$ — is nondecreasing in $p$: from a posted book, $S_j(p)=\sum_k q_k\mathbf 1\{a_k\le p\}$ over ask orders $(q_k,a_k)$, and a rival's reservation price is the level below which it will not sell.

*Proof.* Each indicator is nondecreasing. $\square$

The previous version asserted that "seller supply decreases with the offered purchase price" and derived that the attainable quantity $\Phi(p)$ is nonincreasing in $p$. Both are wrong: supply rises with the price, affordability falls, and the attainable quantity is neither monotone nor concave — it is quasiconcave.

**Theorem 8 (supply–affordability trade-off).** Let $A(p)=\lfloor H/p\rfloor$ and $S(p)=\sum_{j\ne i}S_j(p)$, with $A$ nonincreasing and $S$ nondecreasing, both $\mathbb Z_{\ge0}$-valued. Then $\Phi(p)=K_i+\min(A(p),S(p))$ satisfies
$$
\{p:\Phi(p)\ge d\}=\bigl[p_S(d),\,p_A(d)\bigr],\qquad p_S(d)=\inf\{p:S(p)\ge d\},\quad p_A(d)=\sup\{p:A(p)\ge d\},
$$
so $\Phi$ is quasiconcave, its superlevel sets are intervals (possibly empty), and the prices at which $d$ cards are attainable form exactly this interval.

*Proof.* $\{\Phi\ge d\}=\{A\ge d\}\cap\{S\ge d\}$; $A$ nonincreasing makes the first a down-set and $S$ nondecreasing makes the second an up-set, so the intersection is the interval displayed. $\square$

If $S$ is continuous and strictly increasing and $A$ continuous and strictly decreasing, the maximiser set of $\Phi$ is the interval where they cross.

*Admissible witness.* $G=8$, $r=10$, cash $H=200$; rivals post $4$ cards at $60$ and $2$ more at $100$. Then $\Phi(20)=\min(10,0)=0$, $\Phi(60)=\min(3,4)=3$, $\Phi(100)=\min(2,6)=2$: the attainable count rises and then falls, and each attainable count occupies an interval of prices.

## 3. Comparative statics, signs corrected

1. **Supply** is nondecreasing in $p$ (Theorem 7) and in every ask quantity $q_k$.
2. **Affordability** $\lfloor H/p\rfloor$ is nondecreasing in $H$, nonincreasing in $p$, and a step function of both; it is neither concave nor convex in $H$.
3. **Attainable count** is quasiconcave in $p$ (Theorem 8), not monotone; it is nondecreasing in $H$ ($+1$ per $p$ units of cash while the budget binds) and in each $S_j$, and constant once the supply cap binds.
4. **Coalition capacity.** By Theorem 1 a coalition $S$ can raise its joint holding by exactly $\sum_{i\in S}z_i$ while that surplus stays below $u(\delta^+(S))$; members individually liquid can still be jointly constrained when cards must move between them, because the cut capacity counts only arcs leaving the coalition.
5. **Switching price.** The binding constraint switches from supply to budget at the crossing in Theorem 8; below it the seat is supply-constrained and pays for volume, above it the seat is budget-constrained and pays for cash.

## 4. The bonus is not a flow objective

**Obstruction 9 (non-concavity).** Take the admissible configuration $G=8$, $r=10$, $B=120$: seat $1$ holds $1$ goal card, rivals hold $3,2,2$ (sum $8$), every rival card is offered at price $p$. The rivals' maximum is $3$, so seat $1$ wins outright only from $K_1=4$ and ties at $K_1=3$. With $h=1+d$ its settlement value is
$$
V(d)=\begin{cases}10h,&h\le2,\\ 10h+60,&h=3,\\ 10h+120,&h\ge4,\end{cases}
$$
so $V(0)=10$, $V(1)=20$, $V(2)=30+60=90$, $V(3)=40+120=160$: the increments are $10,70,70$, they *increase*, and $V$ is not concave. No concave-programming relaxation applies and the purchase rule is a threshold with a gap: buying three is optimal iff $160-3p\ge\max\{10,\,20-p,\,90-2p\}$, i.e.\ iff $p\le50$, and for $p>50$ nothing is bought — the seat never buys exactly one or two cards. The problem is a discrete knapsack, not a flow.

With a tie the jump is half the pool. Take $G=10$, $B=100$, seat $1$ holding $3$ and one rival holding $3$ (others $2,2$): at $K_1=3$ the seat ties and receives $30+50$; at $K_1=4$ it wins and receives $40+100$. The marginal value of the fourth card is $10+\tfrac12\cdot100=60$, not the whole bonus. The previous version's example used $G=2$, which is not an admissible goal total, and omitted the half-pool the seat already collects at the tie, overstating the third card's marginal value as $130$ instead of $70$.

**Obstruction 10 (leader constraints and timing).** If the seat bids before rivals' asks are revealed, the feasible set is a projection of the flow polytope and Theorem 2 does not apply; if a card bought at one reset cannot be resold before settlement, the time-expanded network is still a network only while every capacity is linear in time — "one trade per reset" or "no short sale" is a knapsack-type restriction and breaks total unimodularity as in Theorem 4(1).

**Obstruction 11 (reachability is not an order).** "Seat $i$ can reach $K'$ from $K$" is not transitive when capacities are per-transaction budgets, because two feasible transfers can compose into an outflow exceeding one seat's capacity. With unlimited capacities it degenerates to an equivalence on profiles with equal column sums. Inventory dominance in the [majorization](../../Majorization.md) sense is a different relation: it compares sorted holding vectors under convex functions and needs no flow. Majorization ranks settlement exposure; the flow relation ranks feasibility of a target.

[Hoffman, Some recent applications of the theory of linear inequalities to extremal combinatorial analysis](https://doi.org/10.1090/psapm/010) · [Gale, The Theory of Linear Economic Models](https://www.worldcat.org/oclc/1072009).
