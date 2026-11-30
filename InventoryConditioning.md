# Exact inventory conditioning and global draws

[Canonical parameters, admissibility and settlement](Figgie.md).

A row-local quote likelihood admits an exact posterior even if the observed quotes split the inventory support into disconnected pieces. The calculation gives the probabilities needed to price a named trade and clarifies when a common suit relabeling preserves them.

## A row factorization theorem

Fix deck $D$, focal hand $A_i=a$ and the public record. Subtract the focal row from the deck totals. Derive the lower bounds $L_{js}$ from the greatest observed prefix deficit at each seat and suit. The initial row of a seat determines its inventory trajectory along the record because the transfers and seat identities are already observed.

Suppose the likelihood factors as $\ell(X)=\prod_i\ell_i(X_i)$. This holds when each observed action contributes a likelihood that depends on the actor’s initial row and public prefix. With independent persistent seat types, integrate the product of each seat's likelihood terms over its type before multiplying across seats. For a shared latent type, condition on it first or keep the joint evidence. Treating successive actions by a persistent seat as marginally independent can change the answer.

For residual vector $r$ and next rival row $j$, the recurrence is
$$
Z_j(r)=\sum_{\substack{\sum_s a_s=h_j\\L_{js}\le a_s\le r_s}}
\ell_j(a)\left(\prod_s {r_s\choose a_s}\right)Z_{j+1}(r-a).
$$
The boundary is one if the remaining vector is zero after the final row, zero otherwise. Choosing the labeled suit cards for row $j$ leaves the same residual state for each choice with that count vector. Multiplication over rows counts each labeled deal once and telescopes to the factorial weight on the residual margins before likelihood weighting. Restore the focal binomial weight when comparing decks.

Draw each next row with probability equal to its summand divided by $Z_j(r)$. Multiplying the row probabilities telescopes to the full posterior mass, giving an exact posterior law even for disconnected support. A joint likelihood instead conditions the resulting whole-table distribution. [Markov-basis foundations](https://statistics.stanford.edu/technical-reports/algebraic-algorithms-sampling-conditional-distributions).

## A global proposal with a rate certificate

Let $q$ be the exact mechanical or partially conditioned proposal and $0\le L(x)\le B$ the remaining likelihood. Set $Z=\mathbb E_q L>0$ and $\pi=qL/Z$. Given a positive-target current state $x$, propose $y$ from $q$ and accept with $\min(1,L(y)/L(x))$. The off-diagonal flow is proportional to $q(x)q(y)\min(L(x),L(y))$, symmetric in the endpoints.

Since the acceptance is at least $L(y)/B$, $P(x,\cdot)\ge(Z/B)\pi(\cdot)$, including the self-proposal contribution on the diagonal. Couple a stationary chain and any starting state by a common refresh from $\pi$ with probability $Z/B$ at each step. After $k$ steps, the total variation distance is at most $(1-Z/B)^k$. For binary masks the accepted draw is independent and the expected cost is $1/Z$ proposals. [Lean minorization](proofs/Figgie/LikelihoodBounds.lean) · [Mengersen–Tweedie](https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/GeneralState/MengersenTweedieAnnStat1996.pdf).

If $L=L_0L_1$ and $L_0$ factors by row, incorporate it in the direct proposal. The new rate constant is $Z/(\mathbb E_q L_0\cdot B_1)$ where $B_1$ bounds the residual likelihood. The bound quantifies how much of the likelihood can be absorbed into the factored proposal.

## The disconnected quote posterior

In the [two-table quote model](InventorySampling.md#three-local-quotes-can-disconnect-the-global-posterior), the marked history restricts each rival row to one of two vectors. Column conservation leaves tables $T$ and $U$. The factorial weight ratio is $W(U)/W(T)=1/4$, so the posterior gives $T$ probability $4/5$ and $U$ probability $1/5$.


The two components can imply different unit purchase regimes, so a local sampling chain trapped in one component can reverse a trading recommendation. Fix the deal weight $W(X)=\prod_s d'_s!/\prod_{i,s}X_{is}!$ on the remaining margins $d'$ and let $\mathcal N=30!/(10!)^3$ be the number of labeled deals of the thirty remaining cards to the three hands. The evidence probability is then $[W(T)+W(U)]/\mathcal N\approx0.0040$, and conditional on the evidence the posterior is $W(T)/(W(T)+W(U))=4/5$. The weight ratio alone fixes the posterior; the absolute mass also needs the normalizing deal count, as in the recurrence. The disconnected support is the obstruction. [Support and settlement witness](InventorySampling.md#three-local-quotes-can-disconnect-the-global-posterior) · [Lean witness](proofs/Figgie/InventoryFiber.lean).

## Mechanical suit symmetry

Let $\Gamma$ be the subgroup of $\mathfrak S_I\times\mathfrak S_S$ preserving the canonical parameters, action and observation spaces, initial law, transition and reset kernels, and settlement and utility functions up to relabeling. In particular, for $(\rho,\pi)\in\Gamma$ require $h_{\rho i}=h_i$, $g(\pi D)=\pi g(D)$, $r_{\pi s}(\pi D)=r_s(D)$, and $\alpha_{\rho i}(\pi D,(\rho,\pi)K)=\alpha_i(D,K)$. Match contributions, private information and credit under $\rho$ as well. These stabilizer conditions are closed under products and inverses. A mechanical model uses the mechanical data only; a strategic posterior additionally needs the likelihood to transform with the relabeled histories. Under these conditions a relabeled prior and query produce the relabeled posterior and the same corresponding valuation. The proof changes variables in the uniform-deal factorials, the prefix constraints and Bayes' rule.

For unconstrained hand compositions of size $h_i$, a permutation's fixed compositions are counted by
$$
[z^{h_i}]\prod_{C\ \mathrm{cycle}}\frac{1}{1-z^{|C|}}.
$$
A fixed deck restricts each cycle count to its common capacity, giving a truncated geometric series. Burnside's lemma averages these fixed counts to give the orbit count over the appropriate group or stabilizer. This follows by counting pairs $(\pi,a)$ with $\pi a=a$; each orbit contributes $|\Gamma|$ such pairs for the acting group. In the official mechanical suit model $\Gamma$ on suits centralizes the color involution. One may interchange the two members of each pair independently and swap the pairs, giving a group of order eight. An asymmetric quote or goal law can break some or all of these symmetries.

If a posterior transition operator on a finite invariant state set commutes with the relabeling action, it preserves the subspace of invariant functions and its complement under the averaging projection $\mathcal R f=|\Gamma|^{-1}\sum_{\gamma\in\Gamma}\gamma f$. This follows by commuting the operator with each summand. The invariant part is exactly the space of functions on orbits, so its Markov transition has the same conditional values for invariant queries. In a fixed-opponent decision problem, equivariant action sets and kernels permit an optimal equivariant randomized policy by transporting maximizing actions and averaging over their stabilizers. For individual private decision makers the group must preserve or transport their information and actions. Averaging full strategy profiles does not preserve Nash incentives in general because the payoffs are multilinear across players and a correlated mixture need not be independent.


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
