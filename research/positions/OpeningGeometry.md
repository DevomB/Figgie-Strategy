# Opening strategy geometry

Use the [canonical deal and settlement](../../Figgie.md) and condition on the realized quote using its likelihood and the [marked opening law](../foundations/Inference.md#rival-column-law-and-marked-coefficients).

## How opening rankings differ

For each available ask $\gamma=(s,j)$ write $f_\gamma=\mathbb E[r_s(D)\mid\gamma,\mathcal F_0]$ and $b_\gamma=\mathbb E[B(D)\Delta F_i\mid\gamma,\mathcal F_0]$. Under equal-split single-goal settlement $b_\gamma\ge0$. The quote-aware ranking by cap reverses the face ranking $f_a>f_b$ exactly when $b_b-b_a>f_a-f_b$. For uniform goal-world redemption, face order equals the order of goal probabilities *after conditioning on the respective quotes*. The highest-prior-goal rule may additionally misrank the face terms because quote availability can reveal the deck.

A premium exceeds the face component exactly when $b_\gamma>f_\gamma$. If $r,B$ are fixed across goal worlds and $\rho_\gamma=\Pr(g=s,\Delta F_i>0\mid\gamma,\mathcal F_0)$, then $B\rho_\gamma>r\Pr(g=s\mid\gamma,\mathcal F_0)$ is necessary and $B\rho_\gamma/n>r\Pr(g=s\mid\gamma,\mathcal F_0)$ sufficient. One can sharpen the sufficient coefficient to $1/2$ on the mass that starts in a buyer tie, and to one on sole entry. Each mass is a marked coefficient with the corresponding threshold inequalities. Thus reversal conditions depend on the joint deck and position posterior even if the suit goal probabilities are known exactly.

## Pool and concentration comparative statics

On a fixed posterior with fixed redemptions, $V_\gamma(P)=u_\gamma+P d_\gamma$, where $d_\gamma=\mathbb E[\Delta F_i\mid\gamma,\mathcal F_0]$ and $u_\gamma=\mathbb E[r_s-(\sum_t r_t d_t)\Delta F_i\mid\gamma,\mathcal F_0]$. Restrict $P$ to the common admissible domain. At a fixed ask the maximum across quotes and pass is a convex piecewise-linear envelope. A quote is optimal on the intersection of its pairwise linear half-spaces and is optimal on an interval, possibly empty or a point on this one-dimensional parameter line. As $P$ rises, the slope of an active line cannot decrease. This follows by adding its optimality inequality at the larger $P$ to the other line's optimality inequality at the smaller $P$. This comparison holds only while the posterior and prices remain fixed.

For a known goal-column allocation, concentration matters through the named seller and the outsider maximum with multiplicity. A larger outsider maximum can move a proposed buy into the entry regime and then out of it. At fixed rivals the focal buyer's bonus increment is zero below the entry cells and again above the tie cells. Splitting a rival hand orders focal shares under a slot coupling, with no universal order on their differences. [Table-size coupling](../../Regimes.md#table-size-as-an-operation-on-the-deal).

## Official evaluation

Substitute the official deck family, optional fixed quote likelihood and the official vector of initial capacities into the same coefficients. A distribution of ranking failures is the probability of the strict reversal event under the opening law. Its frequency changes with quote generation and selection, and the public rules specify neither. [General quote evaluation](../../Benchmarks.md).
