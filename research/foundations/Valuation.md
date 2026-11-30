# Settlement valuation and transfer regimes

Use the [canonical settlement](../../Figgie.md#settlement-and-objective). Fix a feasible move $K\mapsto K'$ and let $L_i=\sum_s r_s(D)(K'_{is}-K_{is})$. Under any bonus rule the statewise gross gain is $L_i+B(D)(\alpha_i(D,K')-\alpha_i(D,K))$. The explicit regimes below assume equal splitting at the maximum in the goal suit. They apply before averaging over an arbitrary posterior.

## Pricing cards and positions

For a named transfer the buyer cap is $V=U_i(D,K')-U_i(D,K)$, and the seller floor is $W=U_j(D,K)-U_j(D,K')$. With both agents informed of the same state, strict individual gains require $W<p<V$. Intersect this interval with the price domain and cash constraints. For a grid $\eta+\delta\mathbb Z$ with $\delta>0$, the cheapest grid price strictly above $W$ is $\eta+\delta(\lfloor(W-\eta)/\delta\rfloor+1)$; compare it to $V$ after imposing any lower price bound. Both sides may accept at their own equality without a strict gain.

### Unit purchase and sale regimes

Write $x$ for the pre-trade buyer count, $y\ge1$ for the seller count, and $b,\ell$ for the outsider maximum and its multiplicity, with $(-\infty,0)$ for no outsiders. Define
$$
q_o=1+\mathbf1_{\{y=x\}}+\ell\mathbf1_{\{b=x\}},\qquad
q_f=1+\mathbf1_{\{y=x+2\}}+\ell\mathbf1_{\{b=x+1\}}.
$$
The buyer's share increment $\phi(x,y,b,\ell)$ is
$$
\begin{cases}
0 & x>\max(y,b),\\
1-1/q_o & x=\max(y,b),\\
1 & x<\max(y,b),\quad y\le x+1,\ b\le x,\\
1/q_f & x<\max(y,b),\quad y\le x+2,\ b\le x+1,\quad (y=x+2\ \text{or}\ b=x+1),\\
0 & x<\max(y,b),\quad (y\ge x+3\ \text{or}\ b\ge x+2).
\end{cases}
$$
The first two cells cover a pre-trade lead: the buyer is sole leader after the move since every rival weakly decreases while the buyer increases. In the remaining cells the old share is zero. Comparing $x+1$ to $\max(y-1,b)$ gives the strict lead, tie or failure inequalities. Integer counts make these cells mutually exclusive and exhaustive. The second cell breaks a tie involving the buyer. The fourth creates one involving the buyer, which may include the seller or surviving outsiders.

Apply the same table to the reverse transfer to get the seller's share loss. Thus the buyer cap and seller floor for a goal transfer are
$$
V=r+B\phi(x,y,b,\ell),\qquad W=r+B\phi(y-1,x+1,b,\ell).
$$
The six relevant integer boundaries are comparisons of the initial and final participant counts against one another and the outsider maximum. In particular the buyer can trail an outsider by at most one and the seller by at most two. Seller pivotality follows independently from the reversed inequalities. The leader set is preserved if both comparisons yield the same leaders, which can be read directly from the two participant comparisons and the outsider comparison below. Either participant can be pivotal while the other is not.

For either side $0\le\phi\le1$, and a strictly positive increment is at least $1/n$. This follows from the tie terms and $q_o,q_f\le n$. A move breaking a tie involving the buyer increases the share by at least $1/2$. The full gain is attained exactly in the sole-entry cell. If $n=2$, conserved total $G=2k$ gives gain $1/2$ for $x\in\{k-1,k\}$ and zero elsewhere on the feasible domain. If $G=2k+1$, gain is one at $x=k$ and zero elsewhere. Both are immediate from comparing the two counts before and after. Values as a function of the position can rise at the entry cells and fall to the face value once a sole lead is held.

### Who funds the gains from trade

For each outsider at $b$, its share before the trade is $1/(\ell+\mathbf1_{\{x=b\}}+\mathbf1_{\{y=b\}})$ if $b\ge x,y$, and zero otherwise. Replace $x,y$ by $x+1,y-1$ for its share after. Every other outsider has zero change because they always trail another outsider. With no outsiders set aggregate outsider share to zero. Let $O,O'$ denote aggregate outsider share before and after. The identity $V-W=B(O-O')$ follows from conservation. This yields a signed classification by whether outsiders are eligible:

- They lose the entire pre-trade share if $b\ge x,y$ and $b<\max(x+1,y-1)$.
- They gain the entire post-trade share if $b<\max(x,y)$ and $b\ge x+1,y-1$.
- If eligible on both sides, the sign of $O-O'$ is the sign of the change in the number of eligible participants at $b$, and the exact shares use the two denominators above.
- If ineligible both times, the bilateral surplus is zero.

These cases are an exhaustive disjoint partition. The seller can relinquish a lead in a way that raises outsiders' shares, so bilateral surplus can be negative. In heads-up play $O=O'=0$ even when both participants' margins are large.

## Bundles and coalitions

Let $v\in\mathbb Z^I$ be the goal-column displacement of any feasible bundle, with $\sum_i v_i=0$; the same requirement holds separately in every other column. Fix original leader set $M$. A proposed nonempty final leader set $A$ is realized exactly when $x_i+v_i=x_j+v_j$ for $i,j\in A$ and $x_i+v_i>x_k+v_k$ for $i\in A,k\notin A$. These affine equality and strict inequality cells partition all feasible displacements by the maximal level. On each cell the gross gain is the affine function
$$
L_i+B
\begin{cases}
0 & i\notin M\cup A,\\
1/|A| & i\in A\setminus M,\\
-1/|M| & i\in M\setminus A,\\
1/|A|-1/|M| & i\in A\cap M .
\end{cases}
$$
This is a complete piecewise function for purchases, sales, same-counterparty blocks, and multisuit or multilateral transfers. Focal accumulation with opponents only selling is monotone in its achieved share as the goal purchases accumulate, because each prefix increment is nonnegative. Bundle price is bounded by the conditional expected gain when its cash is additive. Settlement telescopes over feasible prefixes; choice and probability of later prefixes require a continuation model. Reaching a target with restricted seller capacities is a separate [reachability theorem](../../Reachability.md).

For an internal coalition $H\subseteq I$ the aggregate gain on each cell is $B(|A\cap H|/|A|-|M\cap H|/|M|)$ because the face legs cancel within $H$. It equals the negative of the outsiders' aggregate gain. With free enforceable budget-balanced transfers within $H$, positive aggregate gain is necessary and sufficient for all members to gain strictly: redistribute the gross gains to any positive vector with that sum. With bilateral consent at each prefix, grids, credit, or restrictions on cash routes, this criterion is necessary for strict aggregate improvement and need not be sufficient for implementation. [Coalition capture and consent](../../CoalitionExternalities.md).

**Failure of diminishing returns.** Suppose two committed sellers each hold a card of a goal suit and the buyer at $x$ can buy one from either. If in either single-purchase state the buyer still trails, but buying both reaches a tie or lead, the second purchase has strictly greater marginal settlement value after the first whenever $B>0$. This condition follows from the affine leader cells and is realized by any outsider at $x+2$ when each seller starts below that outsider and no higher position exists. For a minimal official illustration use $x=1$ and goal counts $(1,2,2,3)$. The first card earns only face value; the second additionally earns half the bonus. A supermodularity claim also fails when the first of two interchangeable purchases wins the whole prize and it remains locked after the second. Consequently fixed per-card premiums can overprice locked positions and underprice attainable entries.

## Posterior, price and continuation thresholds

For any quote observation $E$ with positive probability, condition on the player's information and quote/feasibility evidence. The buy cap is $\mathbb E[V\mid E,\mathcal F_t]$ and the sell floor is $\mathbb E[W\mid E,\mathcal F_t]$, each with the participant's information. For a single-goal rule the conditional buy cap is $\mathbb E[\mathbf1_{\{g(D)=s\}}(r+B\phi)\mid E,\mathcal F_t]$. For fixed $r,B$ in goal worlds, writing $q=\Pr(g(D)=s\mid E,\mathcal F_t)$ and $\rho=\Pr(g(D)=s,\phi>0\mid E,\mathcal F_t)$ gives the bounds $rq+B\rho/n\le V_{\rm cap}\le rq+B\rho$. The coefficients follow from the piecewise table and can be attained by distributions supported on the corresponding share increments when those cells are feasible. A fixed-seller belief and an execution-selected seller distribution generally give different caps. [Marked coefficient evaluation](Inference.md#rival-column-law-and-marked-coefficients).

At a fixed posterior and redemption, increasing the pool increases each equal-split unit buy cap and sell floor weakly. The slopes in $P$ are the respective conditional expected share increments, and bilateral surplus slopes can have either sign. Within the one-goal rule, changing $r$ at fixed $P,D$ has statewise slope $1-G\phi$ in a goal world, which can have either sign. A fixed proportional increase in transaction fees lowers gains dollar for dollar and can remove profitable prices at grid boundaries.

At earlier opportunities use the difference in optimal continuation values between the action and its feasible fallback, holding the opponent model fixed. If the price affects the comparison only as a known debit, the gross continuation difference is an exact cap. If price changes subsequent feasibility, belief, or execution law, a threshold requires further assumptions. For example, if the two compared policies and transition laws are fixed and incremental payments are $p$ per execution, their gain is $A-pq$ with $q$ the expected incremental number of payments, and it decreases in $p$ when $q>0$. An action that only opens additional opportunities with free disposal has weakly positive option value; intervening rival executions invalidate that nesting in general. [Optimal strategy](../../OptimalStrategy.md).

Lean verifies the generalized pot identity, unit pivotal criterion, share bounds and monotonicity, and the two-player parity formulas. The bundle cells, outsider sign cases, and posterior thresholds are derived here. [Settlement](../../proofs/Figgie/Settlement.lean) · [Decision](../../proofs/Figgie/Decision.lean).
