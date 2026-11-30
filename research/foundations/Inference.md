# Opening laws, leader statistics and the trading ledger

Use the [canonical state and probability law](../../Figgie.md#parameters-and-admissibility). The combinatorial laws below assume the uniform labeled deal conditional on $D,h$. All conditional ratios require positive conditioning probability. Adopt $\binom{d}{a}=0$ outside $0\le a\le d$, including for negative $a$.

## The opening posterior

Let $A_i=X_{i\cdot}$. Conditional on $D,h$, every assignment of the $N$ labeled cards to the prescribed hands has probability $\prod_i h_i!/N!$. Counting choices of suit subsets for one hand and allocations by suit for the full matrix gives
$$
L_D(a)=\Pr(A_i=a\mid D,h)=\frac{\prod_s\binom{d_s}{a_s}}{\binom{N}{h_i}},\qquad
\Pr(X\mid D,h)=\frac{\prod_i h_i!\prod_s d_s!}{N!\prod_{i,s}x_{is}!}.
$$
The first formula requires $\sum_s a_s=h_i$; the second requires the canonical margins. Each has zero mass off its domain. For a fixed set of observed rows subtract their cards and capacities. Conditional on $D$ and those rows, the residual matrix has the second law with residual margins. This follows either by cancellation of factorials or by exposing the labeled cards in the observed hands and using exchangeability of the unexposed slots.

With deck weights $\pi(D)$, the deck posterior is proportional to $\pi(D)L_D(a)$. Goal probabilities sum that posterior over $g^{-1}(s)$. If hand sizes are informative, $\pi$ here is already conditional on the observed capacities. A uniformly sampled physical card has goal probability $\mathbb E[d_{g(D)}]/N$ for $N>0$. Conditional on its suit being $s$, the corresponding probability is $\mathbb E[d_s\mathbf1_{\{g(D)=s\}}]/\mathbb E[d_s]$. Suit transitivity of the joint prior and goal rule makes these ratios equal over suits.

**Paired likelihood order.** For $u\ge v$ and $b\ge a$,
$$
\binom ub\binom va\ \ge\ \binom ua\binom vb.
$$
On the common positive support, $\binom ut/\binom vt$ is nondecreasing because its successive multiplier is $(u-t)/(v-t)$. If $b>v$ the right side is zero. The remaining cases follow from nonnegativity. Where the two positive assignments have unequal counts $a<b$ and $u>v$, the order is strict. A swap-invariant prior permits summation over paired decks. In the official model, paired decks put the long suit on opposite members of a color pair, so the larger observed count favors its mate as goal *relative to the other member of that pair*. With unequal paired prior odds the likelihood ratio multiplies those odds.

## Rival column law and marked coefficients

Given $D,A_i=a$, let $J=I\setminus\{i\}$, $H=\sum_{j\in J}h_j$, and $R_s=d_s-a_s$. The named rival counts $z_j=X_{js}$ have law
$$
\Pr(z\mid D,a)=\frac{\prod_{j\in J}\binom{h_j}{z_j}}{\binom H{R_s}},\quad
\sum_j z_j=R_s.
$$
Select the $R_s$ suit slots from the $H$ unexposed slots. This proof also gives normalization by comparing coefficients in $\prod_j(1+u)^{h_j}=(1+u)^H$. Named marginal $j$ at $z_j=y$ has weight $\binom{h_j}{y}\binom{H-h_j}{R_s-y}$. In particular the possession probability is $1-\binom{H-h_j}{R_s}/\binom H{R_s}$. With $H,R_s$ fixed, transferring capacity to the named seat weakly increases its count in stochastic order by nesting its slot subset, hence raises possession. Other rival counts can decrease in that coupling.

Let $J'\subseteq J$ be the rivals still summed over after fixing the counts of any named rivals. Denote the residual slot and suit totals by $H',R'$. Allow separate live shifts $\delta_j$ and admissible opening count sets $E_j\subseteq[0,h_j]\cap\mathbb Z$. Define
$$
P_{b}(u,v)=\prod_{j\in J'}\ \sum_{\substack{c\in E_j\\c+\delta_j\le b}}
\binom{h_j}{c}\,u^c v^{\mathbf1_{\{c+\delta_j=b\}}},\quad
Z=[u^{R'}]\prod_{j\in J'}\sum_{c\in E_j}\binom{h_j}{c}u^c .
$$
Here the additional restrictions concern this column only. Given them, the probability all rival live counts are at most $b$, with exactly $\ell$ at $b$, is
$$
\frac{[u^{R'}v^\ell]P_b(u,v)}{Z}.
$$
The proof expands one factor per seat and reads the weight. For a nonempty rival set the maximum CDF uses $v=1$; subtract adjacent CDFs for its mass. For an empty set use maximum $-\infty$, multiplicity zero and empty product one. An unconditioned full-column distribution uses all seats, capacities $h$, and $R'=d_s$. In that case the joint law of its maximum and strictly positive leader multiplicity is the same coefficient with $\ell\ge1$.

For fixed focal live count $x$, the unique-lead probability uses the coefficient at $b=x,\ell=0$; the tie probability sums over $\ell\ge1$. The expected share is the coefficient sum with weights $1/(1+\ell)$, equivalently $[u^{R'}]\int_0^1P_x(u,v)\,dv/Z$. After conditioning on a named rival holding $y$, use its edited count $y-1$ for a purchase and the focal level $x+1$. For a sale edit both counts in reverse. To evaluate *joint* before/after events, give each seat one bound and one mark for each scenario, with the same underlying $c$. Mark membership in both rival-level sets using distinct variables. This applies also to a fixed bundle of displacements. Include named seats' marked factors or insert their known indicators.


**Analytical bounds.** With $H>0$, no added restrictions and $1\le k\le H$, the factorial-moment bound is
$$
 \Pr(z_j\ge k)\le\mathbb E\binom{z_j}{k}
 =\binom{h_j}{k}\frac{\binom{R_s}{k}}{\binom Hk}.
$$
The first inequality holds pointwise. The expectation sums over the $k$-subsets of the named block's slots and each subset has the same probability of being included. For distinct seats $j,l$, the cross moment $\mathbb E[\binom{z_j}{k}\binom{z_l}{q}]$ is $\binom{h_j}{k}\binom{h_l}{q}\binom{R_s}{k+q}/\binom H{k+q}$ for $k+q\le H$, by selecting the two disjoint slot subsets. A union bound gives an upper bound for the maximum tail; the largest named marginal tail gives a lower bound, with the lower Bonferroni bound obtained by subtracting pairwise overlaps from the sum of exact named tails. These bounds need no independence assumption. For fixed slots and capacity, coupling $R_s$ via prefixes of one uniform permutation orders all rival counts jointly, so the maximum is stochastically nondecreasing in the remaining suit stock before conditioning on endogenous quotes. The bonus increment can rise on entering a pivotal cell and fall on leaving it, so this stock order gives no general valuation order.

**Pivotal events and thresholds.** For an executable buy at focal count $x$ from $y\ge1$, let $b,\ell$ be the outsider maximum and multiplicity. The buy is share-pivotal exactly when
$$
 (y\ge x\ \text{or}\ b\ge x)\quad\text{and}\quad y\le x+2,\quad b\le x+1 .
$$
This follows from the [piecewise share theorem](Valuation.md#unit-purchase-and-sale-regimes). Multiply the corresponding marked coefficient by the named-seat weight $\binom{h_j}{y}$ and sum over feasible $y$, $b$, and $\ell$. For valuation use the piecewise share increment as the coefficient weight, and for strict profitability at $p$ use $\mathbf1_{\{r_s+B\Delta F_i>p\}}$ in a goal world, with the appropriate settlement increment in other worlds. The seller floor uses the same construction from the reverse move. For posterior means, multiply the joint sums by the deck or world weights before normalizing by the probability of the observed quote and its feasibility. Thus an inactive suit still counts in the denominator when it can be quoted. For arbitrary observed likelihoods the same expressions are exact weighted coefficient sums; products require actual factorization. There is no need to restrict $G$, $h$, or the number of named rivals.

## Evidence during trading

### What the ledger proves

Given displacements $\Delta_{is}(t)$ with zero initial displacement, unit transfers are inventory-feasible at every prefix exactly when
$$
X_{is}\ge L_{is}:=\max_t[-\Delta_{is}(t)] .
$$
Before a unit sale, having a nonnegative count after that sale implies possession before it. Cash, timing and consent constraints enter separately. Each lower bound subtracts from both margins. With rows fixed or absent, feasibility for the remaining complete bipartite table is equivalent to equality of residual total row and column margins and nonnegativity of each. To see sufficiency, repeatedly allocate the minimum of a chosen positive row and column remainder. With additional zero restrictions, the transportation cut inequalities or the [fiber recurrence](../../InventoryConditioning.md#a-row-factorization-theorem) apply. A certified suit lower bound excludes every deck with smaller count there; it identifies the goal exactly when all surviving decks agree on $g$.

For any deck and fixed ledger let $A_s(D)$ be admissible initial columns, including known entries. The total number of labeled deals consistent with these restrictions is
$$
[z^h]\prod_{s\in S}
 \sum_{c\in A_s(D)}\frac{d_s!}{\prod_i c_i!}\prod_i z_i^{c_i}.
$$
The exponent enforces capacity. Divide by $N!/\prod_i h_i!$ when updating the deck law. The same marks as above can be attached to any column factor. With row-local strategic likelihoods use the [row-factorized recurrence](../../InventoryConditioning.md#a-row-factorization-theorem); with general history dependence use the joint likelihood.


### What actions suggest

Write $\omega=(D,X)$ for a candidate world. Starting with the deal weights, an opponent's observed action $a_t$ multiplies the weight of $\omega$ by the probability that the opponent would choose it with their private information in that world.
$$
\mu_T(\omega)\ \propto\ \Pr(\omega\mid A_i=a)
\prod_{t:\,\mathrm{opponent}}\Pr(a_t\mid\omega,H_{t-1},\text{policy model}).
$$
Include mechanical feasibility in these probabilities or as explicit indicators. Use the chain rule on the whole record. Repeated quotes from the same seat are typically related through that seat's private information and evolving public beliefs. Our own decision to act changes the public state, and our posterior about hidden hands updates from what we observe in response. Reweighting by our own choice would reuse information we already had. If opponent policies themselves are uncertain and persistent, treat the policy type as a hidden variable and marginalize it only after updating.

With clock data, the same calculation can be expressed using marked event intensities $\lambda_a(u\mid\omega,H)$. A no-action interval $[t,t']$ contributes $\exp(-\int_t^{t'}\sum_a\lambda_a(u)\,du)$. A subsequent action with mark $a$ multiplies this by $\lambda_a(t')$. This follows by multiplying the no-event probabilities $1-\sum_a\lambda_a(u)\,du+o(du)$ and taking the limit. Waiting is informative only to the extent that the model predicts different waiting times in different worlds.

Weighting feasible worlds only by the canonical deal law gives a reference distribution for a fixed, externally specified ledger subject to feasibility. For an endogenously selected ledger it is the baseline obtained by taking behavioral likelihoods constant over feasible worlds. It is useful for pricing under explicit assumptions and for testing how much an inferred signal matters.

### Sensitivity to seller behavior

Suppose a feasible quote has a behavioral likelihood $\ell(\omega)>0$ whose largest value is at most $\kappa\ge1$ times its smallest. An event with reference probability $q$ can move to any probability in the interval
$$
\left[\frac{q}{q+\kappa(1-q)},\
      \frac{\kappa q}{1-q+\kappa q}\right].
$$
The updated odds are the original odds multiplied by the ratio of the mean likelihood inside the event to the mean likelihood outside it. Setting the likelihood at opposite extremes on the two sets attains each bound. Take $q=0$ and $q=1$ by direct substitution.

For a specific transaction let $Y(\omega)$ be its dollar gain at the quoted price, including the cash leg. With weights scaled to $\ell\in[1,\kappa]$, the worst-case updated mean is nonnegative exactly when
$$
\mathbb E_0[Y_+]\ \ge\ \kappa\mathbb E_0[Y_-],
\qquad
Y_+=\max(Y,0),\quad Y_-=\max(-Y,0).
$$
The normalization in the updated mean is positive. The smallest numerator assigns weight $1$ to gains and $\kappa$ to losses independently in each world. Thus the ratio $\mathbb E_0[Y_+]/\mathbb E_0[Y_-]$, when the denominator is positive, is the likelihood-ratio distortion the trade can survive. A signal that rules out feasible worlds lies outside any finite $\kappa$ of this form. The [last-quote models](Equilibria.md) give this kind of selection.


Lean verifies the paired likelihood order, Pascal’s and Vandermonde’s identities, and exact support and normalization of the unequal-capacity rival law. Full labeled-table counting and marked coefficients are proved in the text. [Inference](../../proofs/Figgie/Inference.lean) · [Opening](../../proofs/Figgie/Opening.lean).
