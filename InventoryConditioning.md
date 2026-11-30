# Exact inventory conditioning and global draws

A row-local quote likelihood admits an exact posterior even if the observed quotes split the inventory support into disconnected pieces. The calculation gives the probabilities needed to price a named trade and clarifies when a common suit relabeling preserves them.

## A row factorization theorem

Fix deck $d$, focal hand $h$ and the public record. Subtract the focal row from the deck totals. Derive the lower bounds $L_{is}$ from the greatest observed prefix deficit at each seat and suit. Initial row $i$ determines its inventory trajectory along the record because the transfers and seat identities are already observed.

Suppose the likelihood factors as $\ell(X)=\prod_i\ell_i(X_i)$. This holds when each observed action contributes a likelihood that depends on the actor’s initial row and public prefix. With independent persistent seat types, integrate the product of each seat's likelihood terms over its type before multiplying across seats. For a shared latent type, condition on it first or keep the joint evidence. Treating successive actions by a persistent seat as marginally independent can change the answer.

For residual vector $r$ and next rival row $i$, the recurrence is
$$
Z_i(r)=\sum_{\substack{\sum_s a_s=m\\L_{is}\le a_s\le r_s}}
\ell_i(a)\left(\prod_s {r_s\choose a_s}\right)Z_{i+1}(r-a).
$$
The boundary is one if the remaining vector is zero after the final row, zero otherwise. Choosing the labeled suit cards for row $i$ leaves the same residual state for each choice with that count vector. Multiplication over rows counts each labeled deal once and telescopes to $\prod_s d_s!/\prod_{i,s}X_{is}!$ before likelihood weighting. Restore the focal binomial weight when comparing decks.

Draw each next row with probability equal to its summand divided by $Z_i(r)$. Multiplying the row probabilities telescopes to the full posterior mass, giving an exact posterior law even for disconnected support. A joint likelihood instead conditions the resulting whole-table distribution. [Markov-basis foundations](https://statistics.stanford.edu/technical-reports/algebraic-algorithms-sampling-conditional-distributions).

## A global proposal with a rate certificate

Let $q$ be the exact mechanical or partially conditioned proposal and $0\le L(x)\le B$ the remaining likelihood. Set $Z=\mathbb E_q L>0$ and $\pi=qL/Z$. Given a positive-target current state $x$, propose $y$ from $q$ and accept with $\min(1,L(y)/L(x))$. The off-diagonal flow is proportional to $q(x)q(y)\min(L(x),L(y))$, symmetric in the endpoints.

Since the acceptance is at least $L(y)/B$, $P(x,\cdot)\ge(Z/B)\pi(\cdot)$, including the self-proposal contribution on the diagonal. Couple a stationary chain and any starting state by a common refresh from $\pi$ with probability $Z/B$ at each step. After $k$ steps, the total variation distance is at most $(1-Z/B)^k$. For binary masks the accepted draw is independent and the expected cost is $1/Z$ proposals. [Lean minorization](proofs/Figgie/LikelihoodBounds.lean) · [Mengersen–Tweedie](https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/GeneralState/MengersenTweedieAnnStat1996.pdf).

If $L=L_0L_1$ and $L_0$ factors by row, incorporate it in the direct proposal. The new rate constant is $Z/(\mathbb E_q L_0\cdot B_1)$ where $B_1$ bounds the residual likelihood. The bound quantifies how much of the likelihood can be absorbed into the factored proposal.

## The disconnected quote posterior

In the [two-table quote model](InventorySampling.md#three-local-quotes-can-disconnect-the-global-posterior), the marked history restricts each rival row to one of two vectors. Column conservation leaves tables $T$ and $U$. The factorial weight ratio is $W(U)/W(T)=1/4$, so the posterior gives $T$ probability $4/5$ and $U$ probability $1/5$.

The probability of those marks under the mechanical prior is the sum of the two table weights divided by the number of labeled assignments to the three remaining hands. With the focal hand fixed and residual column totals $r=(9,6,8,7)$, this is
$$
\frac{\prod_s r_s!}{30!/(10!)^3}
\left(\frac{1}{\prod_{i,s}T_{is}!}+\frac{1}{\prod_{i,s}U_{is}!}\right)
=\frac{17640000}{4405553009}.
$$
The two components give different buy margins. At a 90-chip quote from B, $T$ gives 10 and $U$ gives −20. The posterior average is four chips, so conditioning on the marks preserves a profitable trade even though one of the remaining states has a loss. [Exact table weights and payout](proofs/Figgie/InventoryFiber.lean).

## Mechanical suit symmetry

If $m(s)$ pairs same-color suits, a relabeling $g$ preserves the rules when $gm=mg$. There are eight such permutations. The goal transforms as $m(g(s_{12}))=g(m(s_{12}))$. Relabel hands, offers, transfers and ledger columns together. The maximum defining the ledger bound commutes with the relabeling, and the product of binomials is invariant. A canonical mechanical key can therefore be reused across equivalent histories. Quote-conditioned reuse additionally requires an equivariant likelihood.

The group has one identity, two elements of cycle type $(2,1,1)$, three of type $(2,2)$ and two four-cycles. Count the fixed hand compositions for total $m$ and average over the group:
$$
\frac18\left[{m+3\choose3}
+2\sum_{j=0}^{\lfloor m/2\rfloor}(m-2j+1)
+3\mathbf1_{2\mid m}(m/2+1)+2\mathbf1_{4\mid m}\right].
$$
This yields **47** and **29** hand orbits at four and five seats. Joint deck-hand orbit counts are **440 of 3,384** and **260 of 1,980**. An eight-card-goal deck has a two-element stabilizer swapping the opposite-color suits. A ten-card-goal deck has trivial stabilizer. For ten-card hands there are 282 feasible hands per deck, since four of the 286 compositions exceed the eight-card suit limit. For the eight-card-goal deck, 34 hands are fixed by the nonidentity stabilizer element, so that deck contributes $(282+34)/2=158$ joint orbits. The ten-card-goal deck contributes 282. For eight-card hands all 165 compositions are feasible and 25 are fixed by the swap; the two deck classes contribute 95 and 165. Lifting a policy requires equivariance of the modeled information sets and opponent prescriptions as well as the mechanical book.

## Minimal balanced changes on restricted supports

Let $A_i$ be the finite set of rows having positive row likelihood at seat $i$. Lift an inventory table to a binary selection $z_{i,a}$ for each $a\in A_i$. The exact row-factored support is the integer fiber
$$
z\ge0,\qquad
\sum_{a\in A_i}z_{i,a}=1,\qquad
\sum_{i,a}a_s z_{i,a}=r_s\quad\text{for every suit }s.
$$
Every integer point is binary by the seat equations and determines one table. Hence multi-seat changes preserve support exactly when they replace one allowed row per changed seat and their row differences sum to zero.

**Connectivity theorem.** Allow a move that replaces rows at a nonempty set of seats whose row differences sum to zero, with no proper nonempty subset summing to zero. These moves connect every nonempty fiber. To prove this, choose any endpoints $X,Y$ and let $D_i=Y_i-X_i$ for seats where they differ. The sum of the $D_i$ is zero. Select an inclusion-minimal nonempty zero-sum subset, replace just those rows by their destinations, and delete that subset. The same argument applies to the remaining differences until the destination is reached. All intermediate rows are endpoint rows, so no move passes through zero likelihood. The proof constructs a path of at most the number of changed seats for every pair of endpoints. In a support with only two distinct tables, the full change is inclusion-minimal, since a proper subset would create a third table.

For the [disconnected two-table posterior](InventorySampling.md#three-local-quotes-can-disconnect-the-global-posterior), the three affected rows must change together. Four-cell switches alone cannot connect the exact support. This is the distinction between a lift with allowed-row indicators and the unconstrained count-table fiber. A non-row-factorized likelihood may exclude intermediate combinations even when every one of their rows is individually allowed. [Diaconis and Sturmfels, integer fibers and Markov bases](https://statistics.stanford.edu/technical-reports/algebraic-algorithms-sampling-conditional-distributions).
