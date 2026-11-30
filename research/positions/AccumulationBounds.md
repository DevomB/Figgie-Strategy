# Lead targets and lock acquisition

These simpler thresholds isolate one-seller and common-price cases. The [general reachability theorem](../../Reachability.md) extends them to sorted rival groups, nonlinear committed costs and hidden inventories.

## Planning for a tie or a lead

For one seller with $y$ goal cards and outsiders at maximum $M$, after buying $k$ from that seller you hold $x+k$ and they hold $y-k$. The smallest $k$ making you at least a co-leader and the smallest $k$ giving a strict lead are
$$
\begin{aligned}
k_{\rm tie}&=\max\!\left(0,M-x,\left\lceil\frac{y-x}{2}\right\rceil\right),\\
k_{\rm lead}&=\max\!\left(0,M+1-x,\left\lceil\frac{y+1-x}{2}\right\rceil\right).
\end{aligned}
$$
These formulas use the two inequalities against the seller and the outsiders separately, with $k\le y$ and enough actual fills required. The factor of two reflects that each buy simultaneously grows your position and shrinks the seller's. Once above half the goal cards, you keep the lead against any transfers between rivals.

For several sellers, fix a total of $k$ buys. Let $y_j$ be rival $j$'s current count and $b_j\le y_j$ the number that can actually be bought from them. To reach at least a tie, set $\eta=0$. To lead outright, set $\eta=1$. Each seller must lose at least
$$
r_j=\max(0,y_j-x-k+\eta)
$$
cards. The target is feasible precisely when every $r_j\le b_j$ and $\sum_j r_j\le k\le\sum_j b_j$. Necessity follows from the final count inequalities and conservation. For sufficiency, assign $r_j$ cards to each seller, then allocate the remaining integer units within the unused capacities. This exposes a common trap. There may be enough total cards on offer, yet too few from the leaders who must be weakened for the chosen endpoint.[^targets]

In a known state with committed fills and fixed prices, buy the mandatory $r_j$ from each seller first. Then buy remaining units from the cheapest unused capacity. If a plan uses a more expensive optional unit while a cheaper unit is available, swapping them preserves the target and reduces cost. This prices the minimum cost of reaching at least the target. Exact tie payoffs can still differ across allocations. With live quotes, capacities are scenarios. Every trade clears the book. In the two-purchase example from the main notes, the first fill costs \$10 net and the successful follow-up adds \$50 net. The opener needs a follow-up probability above $20\%$. If the next eligible fill after reset arrives at a constant rate $\lambda$ over $\tau$ remaining minutes, that chance is $1-e^{-\lambda\tau}$. The condition becomes $\lambda\tau>\log(5/4)\approx0.2231$. The assumed rate refers to a follow-up at the required price and from a source that completes the target.

[^targets]: For one seller, rewrite $x+k\ge M+\eta$ and $x+k\ge y-k+\eta$ as lower bounds on integer $k$. For multiple sellers each interval $[r_j,b_j]$ has integer endpoints, so their achievable sums fill the interval from $\sum_j r_j$ to $\sum_j b_j$.
