# Bilateral bargaining with a mutable prize

[Canonical parameters, admissibility and settlement](Figgie.md).

A buyer and a named seller compare execution with the same no-deal fallback. In a known state let $b$ denote the buyer's gross gain and $c$ the seller's gross loss, both measured before the execution payment. These can be continuation differences if future behavior and the two branches have been specified. At price $p$ the two incremental gains are $b-p$ and $p-c$. At settlement, $b-c$ equals the outsiders' loss. [Coalition externalities](CoalitionExternalities.md) · [Continuation externalities](CommonInformation.md).

## Complete information

Strict voluntary trade is feasible exactly when the executable price set intersects $(c,b)$. If the executable set contains the whole interval and $b>c$, a weighted Nash solution with buyer weight $\alpha\in(0,1)$ gives
$$
p^*=(1-\alpha)b+\alpha c.
$$
Indeed, maximize $\alpha\log(b-p)+(1-\alpha)\log(p-c)$. Strict concavity and the derivative give the unique root. Use $p^*$ when it is executable. Otherwise, after intersecting the tick grid with cash and strict participation, compare the closest feasible price on each side, if one exists. The log objective increases to its maximizer and decreases thereafter. An observed price only restricts the pair of reservation values under an identified bargaining protocol. It cannot identify both quantities from one observation. [Nash, The Bargaining Problem](https://jmvidal.cse.sc.edu/library/nash50a.pdf).

## Private seller information and pooled fills

Consider a finite set of seller types $t$ with probabilities $\pi_t$ conditional on the buyer's information. The seller knows $c_t$, and $b_t$ is the buyer's conditional mean gross gain given type. The buyer commits to a single bid or passes. An indifferent seller fills by convention. Neither party has a further quote opportunity. The exact value of a bid is
$$
Q(p)=\sum_{t:c_t\le p}\pi_t(b_t-p).
$$
This is a joint fill-and-value expectation. The fill-conditioned valuation is $\sum_{t:c_t\le p}\pi_t b_t/\sum_{t:c_t\le p}\pi_t$ whenever the denominator is positive. On a finite grid, evaluate just the smallest feasible bid for every nonempty fill set and compare with passing. Within a fixed set the slope of $Q$ is minus its probability. Consequently there is no strictly profitable bid iff every such candidate has nonpositive joint margin. A bid can lose value upon crossing a seller threshold even as its fill probability rises.

For two types let $c_L<c_H$, $b_L\le c_L$, and $b_H>c_H$. With continuous feasible bids including both thresholds, the best possible positive bid value is positive precisely when
$$
q>\frac{c_H-b_L}{b_H-b_L},\qquad q=\Pr(H).
$$
Below $c_H$ the low-cost type yields a nonpositive margin. At $c_H$ the buyer pools types, and above it increasing price only lowers the value. Thus strict bilateral surplus in one state does not guarantee a viable bid.[^quote]

**Legal adverse-selection witness.** The eight-card goal rows $(2,1,5,0)$ and $(2,2,2,2)$ give $(b_L,c_L)=(r,r)$ and $(b_H,c_H)=(r+3B/4,r+B/4)$ by the unit valuation formula. The buyer sees the same hand in both worlds and the seller's count identifies the row. For $B>0$ the pooled positive-gain threshold with continuous prices is $q>1/3$. The strong row has surplus $B/2$ but no posted bid earns strictly positive profit at $q\le1/3$. Indeed serving only the weak state yields nonpositive margin and serving both at a price covering the high cost needs a pooled cap strictly above $r+B/4$. Any $q\in(0,1)$ can be induced from positive original row masses $w_H,w_L$ by a public event with likelihood ratio $q w_L/((1-q)w_H)$, scaled to valid probabilities. This is a reduced information protocol with a constant-sum settlement realization.


## Finite private costs and optimal allocation

Assume a risk-neutral seller has ordered positive-prior private costs $c_1<\cdots<c_K$, buyer values $v_i$, allocation probabilities $z_i\in[0,1]$ and expected transfers $t_i$ from buyer to seller. A reporting mechanism can commit to these outcomes. Seller incentive compatibility is possible exactly when $z_i$ is nonincreasing in cost. Adding the two cross-report inequalities gives necessity. For any such allocation the componentwise least payments compatible with seller participation and truthful reporting are
$$
t_i^*=c_i z_i+\sum_{j=i}^{K-1}(c_{j+1}-c_j)z_{j+1}.
$$
Write $u_i=t_i-c_i z_i$. Local downward cost incentives give $u_i\ge u_{i+1}+(c_{i+1}-c_i)z_{i+1}$, with $u_K\ge0$, proving the lower bounds. Equality in these local constraints yields all cross-report inequalities because every intervening allocation lies between the endpoints of the interval. It also yields nonnegative rents.

Let $\pi_i$ be the type probabilities. The largest ex ante buyer net compatible with that allocation is $\sum_i\pi_i(v_i-\tilde c_i)z_i$, with
$$
\tilde c_i=c_i+\frac{\sum_{j<i}\pi_j}{\pi_i}(c_i-c_{i-1})
$$
and the second term zero at $i=1$. Interchange the sums in the transfers to obtain the formula. Every nonincreasing allocation is a mixture of deterministic cost cutoffs and zero, with cutoff weights $z_i-z_{i+1}$ at each prefix. Thus a cutoff maximizing the prefix virtual surplus is optimal, and any randomization is over tied best cutoffs. This argument handles nonmonotone virtual surpluses directly through the prefix sums. If the largest nonempty prefix value is nonpositive, no mechanism with strict ex ante buyer participation exists in this class. Ex post buyer participation, private buyer information, budget feasibility in each execution and consent after a report can impose additional constraints. [Finite last-quote games](research/foundations/Equilibria.md).

## An efficient-allocation obstruction

In the same one-sided model, with $c_L<c_H$, any incentive-compatible direct mechanism must give the low-cost seller at least the high-cost seller's execution probability. Let $z_t$ be the allocation probability and $T_t$ the expected transfer to a truthful type. The two incentive inequalities give
$$
c_H(z_H-z_L)\le T_H-T_L\le c_L(z_H-z_L).
$$
They imply $z_H\le z_L$. The seller's only payoff differences in this comparison are transfer and cost of executing, and the buyer has no further private signal that can verify the report. Transfers on the no-execution branch and random allocations are allowed. In particular, when $b_H>c_H$ and $b_L<c_L$, exact trade-if-and-only-if-positive-bilateral-surplus is impossible even before imposing budget balance. If $b_L=c_L$, efficient allocation may instead include both, so the monotonicity argument alone does not imply inefficiency in the example above. In that example, budget balance and buyer interim participation exclude always trading when $q=1/4$: if both execute with probability one then incentive compatibility makes their expected transfers equal, high-type participation requires at least \$40, and the buyer's expected gross gain is \$32.50.

**Exact budget-balanced bound.** For given $0\le z_H\le z_L\le1$, the least transfers compatible with seller participation and incentives are
$$
T_H=c_Hz_H,\qquad T_L=c_Lz_L+(c_H-c_L)z_H.
$$
High-type participation gives the first lower bound. Low-type incentive compatibility gives the second using the first. Both bounds are attained together, since low-type participation and high-type incentive compatibility follow from $z_H\le z_L$. With signed cash transfers allowed even without an execution and unrestricted liquidity, the allocation therefore also satisfies buyer participation and exact budget balance iff
$$
q(b_H-c_H)z_H+(1-q)\big[(b_L-c_L)z_L-(c_H-c_L)z_H\big]\ge0.
$$
For the actual rows above this is $(90q-30)z_H\ge0$. At $q=1/4$ **every** such mechanism excludes high-state execution, even though that is the only state with strictly positive bilateral surplus. A binding fill-at-threshold convention matters for implementing quoted policies. The mechanism bound allows weak participation and incentive inequalities.

The classical Myerson–Satterthwaite theorem concerns bilateral private values with independently drawn types and additional participation and budget assumptions. This obstruction uses one privately informed seller, interdependent buyer values and outsiders whose bonus shares change. It identifies a Figgie mechanism failure without importing the classical theorem's hypotheses. [Myerson and Satterthwaite, Efficient mechanisms for bilateral trading](https://doi.org/10.1016/0022-0531(83)90048-0).

[^quote]: [Bargaining](proofs/Figgie/Bargaining.lean) verifies the threshold algebra, the legal rows' payoffs, the allocation monotonicity, and the zero-execution conclusion below the threshold.
