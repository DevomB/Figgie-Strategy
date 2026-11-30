# Wasserstein robustness for named Figgie trades

[Canonical parameters, admissibility and settlement](Figgie.md).

Fix the player's information, a candidate trade, and a finite set $\Omega$ of legally feasible worlds where it can execute. Write $f(y)$ for its gain over passing, including the payment. A posterior on hidden inventories can have a small error in total transport cost even when moving one goal card across rivals changes a prize by dozens of dollars. Let $d$ be a metric on $\Omega$ and $\hat\mu$ the nominal posterior. For fixed focal count and goal total, a possible distance on projected goal rows is half their $\ell^1$ distance. It counts the number of goal cards reassigned among rivals. Changes to hidden deck identity or opponent policy require an explicit model of their own. Structural impossibilities and facts privately observed by the player stay outside the transport space.

## Exact finite dual and break-even radius

Write $v(\varepsilon)=\min_{W_1(\mu,\hat\mu)\le\varepsilon}\mathbb E_\mu f$. With coupling variable $\gamma_{xy}$, constrain the source marginals to $\hat\mu(x)$ and total cost to $\varepsilon$. The target marginal can be any distribution induced by $\gamma$. Then
$$
v(\varepsilon)=\max_{\lambda\ge0}
\left\{\sum_x\hat\mu(x)\min_{y\in\Omega}(f(y)+\lambda d(x,y))-\lambda\varepsilon\right\}.
$$
For a multiplier $\lambda$ on the budget, the rowwise minimum places the row's mass on minimizing destinations. Finite linear programming duality gives equality since the diagonal coupling is feasible and the primal objective is bounded. An optimal plan only moves mass to such minimizing destinations for an optimal multiplier, and a strictly positive multiplier implies that its transport budget is tight. This follows from the equality of primal and dual slacks. The value is nonincreasing, convex, and piecewise affine in $\varepsilon$. [Gao and Kleywegt, Wasserstein distributionally robust optimization](https://arxiv.org/abs/1604.02199).

For an executable purchase of gross payoff $g$ at fixed price, the strict robust buy threshold is $p<\min_{\mu}\mathbb E_\mu g$. A sale with gross loss $c$ requires $p>\max_\mu\mathbb E_\mu c$. To calculate the exact radius at which a profitable purchase ceases to be strictly robust, minimize transport cost over nonnegative couplings with the same source marginal and impose $\sum_{xy}\gamma_{xy}f(y)\le0$. If infeasible, the robust margin stays positive at every radius. Otherwise, compactness and the defining constraints imply that the minimizing cost is the break-even radius.


### Exact slopes at every radius

For each source world $x$ of positive nominal mass, form the lower convex boundary of the points $(d(x,y),f(y))$ over all destinations $y$, starting at $(0,f(x))$. Stop its decreasing part at the first minimum payoff. Each segment converts additional row budget into expected payoff decline at a fixed nonnegative rate. Scale its budget length by $\hat\mu(x)$; its rate is unchanged. Order all decreasing segments by decreasing rate and spend the total budget across these segments in that order, honoring the earlier segments within a row at ties. The resulting slope is minus the active segment's rate, and the robust value is constant once all decreasing segments are used.

A conditional transport row is a convex combination of destination points; any point on its boundary is attained by mixing two neighboring endpoints. Nondecreasing convex slopes within each row ensure the stated order is feasible. Exchanging a unit of budget from any used lower rate to an unfilled higher rate weakly improves the objective, proving optimality under the common budget. This is an exact structural solution of the finite dual. Higher restrictions on the target marginal can couple rows and invalidate this ordering.

On fixed-deck inventory space take $d(K,K')=\tfrac12\sum_{i,s}|K_{is}-K'_{is}|$ when only total per suit is fixed. It equals the smallest number of unit card reassignments with unrestricted transfers: every move changes the distance toward the target by at most one, and matching surplus to deficit seat by suit attains it. To respect history, cash or fixed capacities, use a path metric on allowed moves or an explicitly defined cost in the coupling, including distances between components as appropriate. A disconnected path graph gives infinite cost between components, which constrains the admissible couplings. On the unit integer metric under fixed deck, two feasible transfer margins with the same cash leg differ by at most $B$ for equal splitting, hence their worst nominal downside slope is at most $B$ per unit transport. Their exact cliff slope can be much larger than the continuous acquisition threshold's sensitivity. [Tropical reachability](research/positions/TropicalReachability.md).

## Sharp sensitivity at the nominal posterior

Define
$$
L_- = \max_{x:\hat\mu(x)>0,\ y\ne x}\frac{(f(x)-f(y))_+}{d(x,y)}
$$
with an empty maximum of zero. For all radii $v(\varepsilon)\ge\mathbb E_{\hat\mu}f-L_-\varepsilon$. In a coupling every decrement satisfies $f(x)-f(y)\le L_-d(x,y)$ and summing gives the bound. If $L_->0$, choose a maximizing pair $(x^*,y^*)$ and move only $\varepsilon/d(x^*,y^*)$ from $x^*$ to $y^*$. The bound is an equality for every $0\le\varepsilon\le\hat\mu(x^*)d(x^*,y^*)$. Thus the exact initial downside sensitivity is governed by a single feasible state change, weighted by its transport cost. If $L_-=0$ the nominal value is the robust value at every radius. The analogous upside slope gives a worst-case sale bound.[^certificate]

**Named-seller cliff.** Use goal rows $(2,3,2,1)$ and $(2,2,3,1)$ with the same named seller at seat two. They are one reassignment apart. The gross values are $r+B$ and $r+B/2$. With nominal probability $q$ on the higher state and an ask $p$, the robust margin is $r+B/2+(B/2)(q-\varepsilon)_+-p$ on the two-state support. If $B>0$ and $r+B/2<p<r+B/2+(B/2)q$, the break-even radius is $q-2(p-r-B/2)/B$. The payoff geometry has an official realization. The observation mechanism requires a committed ask if a seller in the high state would refuse it at this price.

In multiple periods, ambiguity about a persistent opponent should be defined over complete feasible models or path distributions. Taking an independent worst-case distribution after every observation can introduce a different problem, even if each step uses a valid Wasserstein dual. A dynamic decomposition requires a suitable recombination property of the ambiguity set. [Persistent versus branchwise uncertainty](MarketInference.md) · [Unified strategy](OptimalStrategy.md).

[^certificate]: [Transport](proofs/Figgie/Transport.lean) formalizes the lower-bound summation, equality for a move at maximal slope, and the valuations of the two example rows.
