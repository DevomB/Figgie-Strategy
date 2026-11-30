# Capacitated transfer networks and inventory dominance

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Fix a suit $s$ and suppress it from the notation. Seat $i\in I$ holds $K_i\in\mathbb Z_{\ge0}$ cards, targets $K_i'$ are admissible profiles with $\sum_iK_i'=\sum_iK_i$ (column sums are invariant under internal transfers, by the [canonical model](../../Figgie.md#parameters-and-admissibility)), and $c_i\ge0$ is the number of cards seat $i$ can part with — a cash limit, a credit limit, or the quantity a rival is willing to sell at the quoted price. Write $z_i=K_i-K_i'\in\mathbb Z$ for the surplus of seat $i$; $\sum_iz_i=0$.

## Feasibility is a cut condition

**Theorem 1 (Gale–Hoffman).** An integer transfer from $K$ to $K'$ respecting the out-capacities exists if and only if
$$
\sum_{i\in S}z_i\ \le\ \sum_{i\in S}c_i\qquad\text{for every }S\subseteq I .
$$

*Proof.* Necessity: the net surplus of $S$ can only leave $S$ through transfers, and the total outflow from $S$ is at most $\sum_{i\in S}c_i$. Sufficiency: split each seat into $i_{\mathrm{in}}\to i_{\mathrm{out}}$ with capacity $c_i$, add $i_{\mathrm{out}}\to j_{\mathrm{in}}$ with infinite capacity for $i\ne j$, a source edge of capacity $z_i^+$ and a sink edge of capacity $z_i^-$. A feasible transfer is a flow of value $\sum_iz_i^+$, and the min-cut condition of max-flow min-cut is exactly the displayed family of inequalities. $\square$

The family is finite ($2^{|I|}$ cuts) and the binding cuts are the ones containing a set of seats whose surplus exceeds their joint capacity. Note that *receiving* is free: capacity constrains outflow only, so a cut condition on the complement is automatic from $\sum z_i=0$.

**Theorem 2 (no integrality gap).** The constraint matrix of the transfer polytope is a network matrix, hence totally unimodular. Consequently, if the fractional problem is feasible then the integer problem is feasible, and every vertex of the polytope with integer data is integral.

*Proof.* Network matrices are totally unimodular [Hoffman]; total unimodularity makes the linear-programming relaxation attain an integral optimum at an integral right-hand side. $\square$

So the integer and real versions of the feasibility question coincide, and the transfer problem has no rounding obstruction. This is the structural reason the [reachability interval](../../Reachability.md#the-entire-reachable-interval) is an interval of integers rather than a union of congruence classes.

**Theorem 3 (cut certificates).** Infeasibility is certified by a single cut $S$ with $\sum_{i\in S}z_i>\sum_{i\in S}c_i$, and the certificate can be taken integral, i.e. as a $0$–$1$ vector.

*Proof.* By Theorem 1, an infeasible instance has such an $S$. Conversely, by Theorem 2 the dual of the flow problem has an integral optimum, so the separating dual vector is a cut indicator. $\square$

A certificate is a *coalition that cannot be paid*: a set of seats whose combined surplus exceeds their combined ability to move cards. This is the flow analogue of the pivotal-coalition logic of [settlement](../../Figgie.md#settlement-and-objective).

## The Figgie reachability question

**Theorem 4 (single-seat reachability, sharp).** Seat $i$ can reach $G$ cards of the goal suit at price $p$ with cash budget $B$ if and only if
$$
G-K_i\ \le\ \min\Big(\Big\lfloor\frac{B}{p}\Big\rfloor,\ \sum_{j\ne i}\min\big(K_j,\ c_j(p)\big)\Big),
$$
where $c_j(p)$ is the quantity rival $j$ will sell at price $p$.

*Proof.* The receiver is a single node, so every nontrivial cut is either the source side $\{i\}$, giving the supply bound $\sum_{j\ne i}\min(K_j,c_j(p))$, or the budget side, giving $\lfloor B/p\rfloor$ at unit price $p$ per card. Both are necessary, and together they are sufficient by Theorem 1 with $S=\{i\}$. $\square$

The formula separates the two constraints that a trader faces and are routinely conflated: *supply* (how many cards rivals will part with at this price) and *budget* (how many the trader can pay for). The attainable goal count is the minimum of the two, so the price at which a target becomes feasible is $\max$ of the price at which supply suffices and the price at which the budget suffices.

**Theorem 5 (minimum expenditure).** Suppose rivals post reserve prices $p_1\le\dots\le p_M$ for their goal cards, one per card. The minimum expenditure to acquire $d$ cards is $\sum_{k\le d}p_k$, attained by buying the $d$ cheapest.

*Proof.* Any feasible purchase of $d$ cards pays at least the $d$ smallest reserve prices, and buying exactly those is feasible and costs that amount. $\square$

The minimum-expenditure function is convex and piecewise linear in $d$, with slopes $p_d$ nondecreasing. It is the supply-side cost curve against which the [marginal settlement value](ConvexOrder.md) of the $d$-th card must be compared.

## Comparative statics

1. **Price monotonicity.** The attainable count $\Phi(p)=K_i+\min(\lfloor B/p\rfloor,\sum_j\min(K_j,c_j(p)))$ is nonincreasing in $p$: raising the ask weakly shrinks both the affordable quantity and the supplied quantity. The inverse $\Phi^{-1}(d)$ is the market-clearing price for $d$ cards.
2. **Capacity monotonicity.** $\Phi$ is nondecreasing in every $c_j$ and in $B$, with unit slope in $B$ until the supply constraint binds.
3. **Coalition capacity.** By Theorem 1, a coalition $S$ can *simultaneously* raise its joint holding by $\sum_{i\in S}z_i$ only while that surplus stays below $\sum_{i\in S}c_i$; a coalition whose members are individually liquid can still be jointly constrained when the cards must move *between* members.
4. **Exactness of the two-bound form.** The two bounds in Theorem 4 are independent: a trader can be supply-constrained at a low price and budget-constrained at a high price, with the binding constraint switching at $p$ where $\lfloor B/p\rfloor=\sum_j\min(K_j,c_j(p))$. The attainable count is concave in $B$ and nonincreasing in $p$, and the switching price is where the marginal card's cost equals the marginal supply.

## Where the network model stops

**Obstruction 6 (the bonus is not a flow objective).** Theorem 4 answers a *feasibility* question. Optimising is different, and the bonus breaks the flow structure. Take two rivals each holding one goal card at reserve price $1$, a focal player holding one card, a goal total of $2$, and a bonus paid only when the player's holding is at least $2$. Buying one card leaves a tie (share $\tfrac12$) and buying two wins outright. The marginal settlement value of the second card is the entire bonus, not the sum of the marginal redemptions, so the value function is not linear in the flow and the minimum-cost-flow formulation is invalid. The optimal purchase is discontinuous in the price: below half the bonus the player buys both cards, above it none, and the cut condition of Theorem 1 is satisfied in both cases and distinguishes neither.

**Obstruction 7 (transitivity of dominance).** "Seat $i$ can reach profile $K'$ from $K$" is not transitive when capacities are per-transaction budgets, because two feasible transfers can compose into an outflow exceeding a single seat's capacity. Reachability is therefore a relation, not an order, unless capacities are unlimited — in which case, by Theorem 1, every profile with the same column sums is reachable and the relation degenerates to an equivalence. Inventory dominance in the [majorization](../../Majorization.md) sense is a *different* order: it compares sorted holding vectors under convex functions and does not require any flow at all. The two must not be conflated: majorization ranks positions by their settlement exposure, the flow relation ranks them by attainability.

[Hoffman, Some recent applications of the theory of linear inequalities to extremal combinatorial analysis](https://doi.org/10.1090/psapm/010) · [Gale, The Theory of Linear Economic Models](https://www.worldcat.org/oclc/1072009).
