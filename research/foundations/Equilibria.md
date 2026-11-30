# Last-quote and full-table equilibrium

Use the [canonical protocol and settlement](../../Figgie.md). First consider a finite terminal signaling window as a parameterized extension. The last section applies to any finite perfect-recall trading protocol.

## Equilibrium of a last quote

Let $\Theta$ be the seller's finite type set with positive prior $\pi$, and let $M_\theta$ be its feasible messages. A message $m$ can specify suit, route, price and another public feature; pass gives zero. In the version with a homogeneous buyer, $b_{\theta m}$ is the buyer's incremental gain on acceptance, $s_{\theta m}$ the seller's gain from acceptance before a route fee $k_{\theta m}\ge0$ paid on sending. Values can be terminal conditional settlement differences or reduced continuations with credible fixed downstream behavior. For trade without extra costs, $b_{\theta m}=V_{\theta m}-p_m,\ s_{\theta m}=p_m-W_{\theta m}$.

Let $x_{\theta m}$ be the joint type and message mass, $r_m\in[0,1]$ the buyer's acceptance, and $u_\theta\ge0$ the seller's value. Include pass in the row mass constraints. On a message of positive mass let $d_m=\sum_\theta x_{\theta m}b_{\theta m}$. Necessary and sufficient conditions for sequential equilibrium in this one-message game are
$$
 \sum_m x_{\theta m}=\pi_\theta,\quad x_{\theta m}\ge0,\quad
 u_\theta\ge r_m s_{\theta m}-k_{\theta m},\quad
 x_{\theta m}(u_\theta-r_m s_{\theta m}+k_{\theta m})=0,
$$
with no mass assigned to infeasible messages and sender conditions at pass using zero. The receiver conditions are $r_m=1$ if $d_m>0$, $r_m=0$ if $d_m<0$, and any $r_m$ if $d_m=0$. At an unused feasible message replace $d_m$ by $\sum_\theta\beta_{\theta m}b_{\theta m}$, with $\beta_{\cdot m}$ any probability vector on types that could send it. Equivalently impose $r_m d_m\ge0$ and $(1-r_m)d_m\le0$. Bayes gives these comparisons on path. Off path, any such finite collection of beliefs is consistent: at each unused message send trembles proportional to $\varepsilon\beta_{\theta m}/\pi_\theta$ and add smaller strictly positive terms for zero components, then adjust each row's positive-mass actions to sum to one. Complete mixing by the buyer can be taken independently. The constraints therefore certify both best responses and consistency.

**Support classification.** Fix the positive sender support for each type and the receiver status (reject, accept or interior mixing) at each message. On this stratum the reached receiver tests are linear in the sender masses; the seller tests are linear in $r_m,u_\theta$ with equalities at supported messages. Off-path receiver tests are linear in the chosen beliefs. Thus each support is feasible exactly when these finite systems of linear equalities and weak or strict inequalities are feasible, with prior, costs and payoffs fixed. Each nonempty stratum is a product of polyhedral regions with their included and excluded faces specified by the weak and strict constraints. The pure strata require singleton sender supports and endpoint receiver status. Strictly mixed receiver routes require a zero expected margin; sender mixing requires equality of its best supported route gains. Trade occurs exactly on strata with positive reach and positive acceptance at a common message. Multiplicity occurs if two distinct strata or a non-singleton strategy piece satisfy the tests. Fee and price switches follow from active constraints, including ties. For fixed prior and parameterized polynomial payoffs, projection of the corresponding finite systems makes each support's parameter region semialgebraic. [Two-type route classification](../../AlgebraicEquilibria.md).

For a pure grouping of types by message, Bayes at each group reduces to a weighted average of its types' gains. A group all of whose members strictly prefer acceptance for the buyer is fully accepted. A separating group has the acceptance condition of its single type. Each seller's no-imitation inequalities compare actual $r_m s_{\theta m}-k_{\theta m}$, even when the buyer would infer a different type after imitation. A fully accepting pooled message is supported when the pooled buyer gain is nonnegative, every assigned seller covers its fee and all message deviations satisfy those inequalities. Off path select rejection whenever some feasible type has $b_{\theta m}\le0$; this cannot cause a profitable deviation absent one under acceptance, because fees are nonnegative. When all feasible buyer gains are strictly positive acceptance is forced. Consequently the all-pass assessment is supportable exactly when, at each message where acceptance is forced, no feasible seller type has $s_{\theta m}>k_{\theta m}$.

With a finite private buyer signal $y$ and law $\pi_{\theta y}$, replace receiver margin at $(m,y)$ by $\sum_\theta \pi_{\theta y}(x_{\theta m}/\pi_\theta)b_{\theta y m}$. Replace seller payoff by the sum of $r_{my}s_{\theta y m}$ weighted by $y\mid\theta$, less its fee. Off-path beliefs at different $y$ must come from one sequence of seller trembles at $m$. For example a prior over deviating types at $m$ induces posteriors by the fixed channel $y\mid\theta$ at positive signal mass. With zeros in the channel, lower-order trembles may be needed for signals outside the leading support. Precisely, use ordered nonempty tiers of feasible types and positive relative tremble coefficients within each tier. At $y$ retain the first tier with positive likelihood and reweight by that likelihood. Every such structure is implemented with successive powers of a common $\varepsilon$; every consistent sequence has a subsequence with limits of all pairwise tremble-weight ratios, whose zero/positive/infinite limits define those tiers. This gives a finite family of consistency strata and preserves the exact coupled receiver tests.

### The buyer names the price

For a terminal bid to privately informed sellers, assume only the monetary bid changes and the seller accepts strictly when $p>W_\theta$. Group the types by their cost. With selected set $L(p)=\{\theta:W_\theta<p\}$, the buyer's ex ante gain is $\sum_{\theta\in L(p)}\pi_\theta(V_\theta-p)$. On each interval with a fixed nonempty group this function decreases at slope $-\pi(L(p))$. On a finite grid only the cheapest price in each nonempty acceptance region, plus pass, can be optimal. Under accept-at-equality change the endpoints accordingly. With continuous prices and strict seller response the supremum at a left-open endpoint need not be attained. The optimal regime is characterized by the pairwise affine comparisons of the candidate gains over the prior simplex, plus their comparisons with zero. For fixed candidate prices, the buyer's optimal value is convex piecewise affine in the prior.

**Adverse-selection witness.** If $V_L<p<W_H$, $W_L<p$, and $p<\pi_L V_L+\pi_H V_H$, prior-based pricing takes a losing bid because only $L$ sells. The loss conditional on execution is $p-V_L$ and the deviation gain from passing at that bid is $\pi_L(p-V_L)$. These strict conditions have an official settlement realization with goal inventories $(2,2,3,3)$ and $(2,4,2,2)$, in buyer, seller, outsider order. The [valuation theorem](Valuation.md) gives $V_L=r+B/3,\ W_L=r,\ V_H=W_H=r+B/2$. Any appended holdings strictly below the relevant maxima preserve those bonus calculations if the resulting deck and bonus are admissible. Under the opening law the prior type weights are products of the named rivals' own capacity binomials. A tick between $V_L$ and the pooled cap gives the witness. A price equal to the largest affordable menu point at most $V_L$ with $W_L<p<W_H$ supports trade by $L$ and pass by $H$ if off-path beliefs use $L$ and the buyer accepts at equality. The same cutoff avoids calculation specific to table size.

## Game theory of the full table


### A Nash equilibrium with universal waiting

Assume the initial book is empty, executions require two consenting seats, and nonexecuting actions cannot improve a player's payoff. If every seat waits at every history, the resulting profile is a Nash equilibrium. Fix all other seats at this strategy. A unilateral deviation can post quotes but cannot obtain another seat's standing quote or acceptance. Holdings and settlement stay fixed, and any posting cost makes the deviation weakly worse. The unilateral improvement is zero for all seats, for any admissible scheduling convention that permits waiting.

This equilibrium relies on the actions prescribed at histories reached after deviations. If there is a feasible late history with a certifiably goal-suit ask below the smallest redemption across its consistent worlds and immediate settlement after the response, taking strictly dominates waiting there. The prefix constraints identify the goal if all surviving decks agree. The argument requires the quote to be valid and affordable at that information set. The universal-waiting result alone therefore gives no reason to play passively against a table that quotes and takes.

### A finite model for active play

To analyze active trading as an equilibrium, specify the move protocol. A finite model for the prescribed horizon can use a fixed number of windows, a public random priority rule with full support to order each window's decisions, a finite grid of affordable prices, and explicit rules for quote visibility, invalid orders, and closing the last window. Seats can pass at any opportunity. Use the supplied one-card executions and quote resets. Perfect recall means each seat remembers its starting hand, its own actions and observations, and the public history it has seen. The exact equilibrium depends on the timing, visibility, priority, and cash conventions chosen.

One way to write the equilibrium conditions uses the probability of one's own action sequences. Let $r_i(\sigma)$ be the product of seat $i$'s move probabilities along sequence $\sigma$, with $r_i(\varnothing)=1$. At information set $I$, let $\sigma(I)$ be its prior sequence. The linear constraints are
$$
\sum_{a\in A(I)}r_i(\sigma(I)a)=r_i(\sigma(I)),\qquad r_i\ge0.
$$
The sequence on the left includes the information set as the identity of the action. Perfect recall makes the parent sequence well defined. Conversely, divide each child realization weight by its parent wherever that parent is positive. This recovers the behavioral probabilities, with arbitrary probability vectors where the parent is zero.

Collect the flow equations as $E_i r_i=e_i$. For terminal history $z$, multiply the probability of chance's moves, $\pi_c(z)$, by the realization weight of each seat's terminal sequence $\sigma_i(z)$. Summation gives
$$
u_i(r)=\sum_z Y_i(z)\,\pi_c(z)\prod_j r_j(\sigma_j(z)).
$$
Thus, against fixed rivals, seat $i$'s objective is linear in $r_i$. Writing the coefficient vector as $v_i(r_{-i})$, its best response and dual certificate are
$$
\begin{aligned}
\mathrm{BR}_i(r_{-i})&=\max_{x\ge0,\ E_i x=e_i}\ v_i(r_{-i})^\top x,\\
\mathrm{BR}_i(r_{-i})&=\min_{y:\ E_i^\top y\ge v_i(r_{-i})}\ e_i^\top y .
\end{aligned}
$$
Weak duality follows by multiplying the coordinatewise dual inequalities by $x$ and applying the flow equations. Backward maximization over a seat’s own sequences constructs a primal and a dual solution with matching values.[^equilibrium] In particular, exhibiting a feasible $y_i$ with $e_i^\top y_i-u_i(r)\le\varepsilon_i$ bounds every unilateral gain by $\varepsilon_i$. A profile plus such a certificate for every seat at $\varepsilon_i=0$ proves Nash equilibrium. To claim sequential rationality one also needs beliefs and continuation optimality at information sets reached with probability zero.

The sum $\sum_i(\mathrm{BR}_i-u_i)$ is the total incentive to deviate measured against the profile. Each term is nonnegative because the seat can keep its current plan. A constant-sum settlement means the other seats' combined payoff is the negative of yours. It leaves room for those seats to disagree over their own payoffs, which is precisely what happens when a trade takes bonus share from outsiders. Two-player minimax applies if you deliberately model the other seats as a single adversarial decision-maker with specified information and coordination. The unilateral Nash certificate addresses the original players' individual incentives.

Regret minimization also needs a separate verification step. If each seat has average external regret at most $\epsilon$ over a sequence of play, the empirical **joint** distribution obeys
$$
\mathbb E\,[u_i(a_i',a_{-i})-u_i(a)]\le\epsilon
$$
for every fixed alternative pure plan $a_i'$. This is the defining deviation inequality of an $\epsilon$-coarse correlated equilibrium. Taking a product of the empirical marginals can change both terms because it destroys the correlations. Therefore the independent behavioral profile still needs a unilateral best-response calculation before it can be called approximately Nash.

[^equilibrium]: For the equal-value construction, write each row as children minus parent, with a separate row for the empty sequence. For a sequence $\sigma$ set $D(\sigma)=v_i(\sigma)+\sum_{I:\sigma(I)=\sigma}y_I$, where $y_I=\max_a D(\sigma(I)a)$. Compute these values from the leaves up and set the empty-sequence row's dual value to $D(\varnothing)$. The dual inequality at a nonempty sequence $\sigma(I)a$ is exactly $y_I\ge D(\sigma(I)a)$, and the empty-sequence inequality is equality. Choose a maximizing action at every information set. Every sequence realized with positive weight then has a tight dual inequality. Multiplying by these weights and summing shows that the objective equals $D(\varnothing)$.
