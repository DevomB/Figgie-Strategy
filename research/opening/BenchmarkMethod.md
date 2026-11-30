# Opening evaluation under a specified quote mechanism

Inherit the [state and deal law](../../Figgie.md). Fix a terminal quote experiment $L(e\mid D,X)$, where $e$ is a complete observable cell including the focal hand, side, named counterparty and suit when revealed. A price can be part of the observation or a common experimental input. Take likelihood zero on infeasible quotes and allocate remaining probability to no opportunity.

For each cell $e$, use
$$
m_e=\sum_{D,X}\mu_0(D,X)L(e\mid D,X),\qquad
G_e=\sum_{D,X}\mu_0(D,X)L(e\mid D,X)\,[U_i(D,K')-U_i(D,K)+c_e^{\rm cash}],
$$
where $c_e^{\rm cash}$ is the signed incremental cash leg. For cells with hidden counterparties, sum over the conditional counterparties as part of the likelihood and payoff. The optimum against passing contributes $(G_e)_+$ and the optimal conditional margin is $G_e/m_e$ on positive mass. Any predictable policy taking with probability $q_e$ contributes $q_eG_e$; its difference from the optimum is the [sign-weighted regret](../../Benchmarks.md#bayes-value-regret-and-execution-rates).

For a count gate $X_{js}\ge k$ following a uniform labeled deal, the named slot marginal sums $\binom{h_j}{y}\binom{H-h_j}{R_s-y}$ over $y\ge k$, divided by $\binom H{R_s}$. Use the marked coefficient for outsiders at each $y$ to compute the conditional settlement moment. At fixed $H,R_s,h_j$, quote frequency decreases weakly as $k$ increases. For normalized valuation there is no such general order: conditioning on a larger $y$ can enter or leave a pivotal cell and can also change deck odds. On the seller side include the focal possession test and use the reverse transfer.

A uniform scheduled suit, a named rival drawn independently of the holdings, and a possession gate can be substituted to obtain an official-deal illustration. It measures the policy under that experiment. All-deal enumeration is optional because the masses are covered by the [marked coefficient law](../foundations/Inference.md#rival-column-law-and-marked-coefficients), including unequal capacities and any suit size.
