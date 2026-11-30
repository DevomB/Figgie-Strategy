# Last-quote and full-table game theory

The last-quote protocol below uses the [settlement formula](../../Figgie.md#rules-and-objective). The full-table section gives the baseline Nash argument and the finite extensive-form formulation.

## Equilibrium of a last quote

Consider an auxiliary final trading window with a single seller and a single buyer. The seller may post a positive whole-dollar offer or pass. The buyer may take it or pass, and settlement follows immediately. Both can afford every price relevant below. Other seats retain their cards. The public information says the deck is $(12,10,8,10)$, clubs are the goal, the buyer has a specified full hand containing two clubs, and the club counts lie in one of the following two rows. All residual deals satisfying this announcement have their original uniform weights. In the five-seat case append a zero for the fifth seat. These allocations fit within the original hand sizes and the non-clubs can occupy all remaining slots. The seller's own club count identifies the row. The buyer has the same full hand in both rows.

| Seller type | Club counts before the trade | Buyer's value | Seller's cost |
| --- | --- | ---: | ---: |
| Low cost | $(2,2,3,3)$ | $130/3$ dollars | \$10 |
| High cost | $(2,4,2,2)$ | \$60 | \$60 |

The high-type weight is $\binom m4\binom m2^2$ and the low-type weight is $\binom m2\binom m3^2$. An extra $\binom m0$ leaves the weights unchanged. The high-type probability is $21/53$ with four seats and $5/13$ with five. Before conditioning on a seller's decision, the buyer's average gross transfer value is $7940/159$ dollars at four seats and $1940/39$ dollars at five. Both exceed \$49. At a \$49 bid only the low-cost type strictly benefits by selling. If that type fills and the high-cost type passes, the buyer's conditional net is $130/3-49=-17/3$ dollars.[^quote]

There is a separating equilibrium of the seller-posting game. The low type offers at \$43 and the high type passes. The buyer assigns probability one to the low type at every observed quote and accepts prices up to \$43. At the on-path quote Bayes' rule gives that belief. At every quote the buyer's threshold is optimal since $43<130/3<44$. The low type earns \$33 by posting \$43, the best price that fills. The high type loses at any accepted price and earns zero by passing. Any higher offer is rejected. These checks cover all unilateral actions at the final quote, including prices away from the equilibrium path. For a finite price menu containing \$43, the off-path beliefs are limits of completely mixed seller behavior. At each unused quote let the low type tremble with probability proportional to $\epsilon$ and the high type with probability proportional to $\epsilon^2$. Residual probability goes to each type's prescribed action. Give the buyer vanishing positive probability of each action at every quote. The posterior at each unused quote tends to the specified belief and both prescribed strategies are sequentially rational at the limit.[^quote]

The separating equilibrium trades whenever the low type arrives. Its buyer earns $1/3$ dollar conditional on trading and both parties gain. The price comes from discrete tick size, how the quote selects the seller's type, and the seller's power to name the final price.

### The buyer names the price

Keep the same information and terminal payoffs, and let the buyer post one bid for the seller to accept or decline. Take a pass as the seller's action at indifference. At \$10 or below, neither type sells. From \$11 through \$60, only the low-cost type sells, so the expected gain is $(1-\Pr(\text{high}))(130/3-p)$ and strictly decreases with $p$. At \$61 or above, both sell and their pooled value is below \$50. The best bid is therefore \$11. Conditional on trade, the buyer earns $97/3$ dollars and the seller earns \$1. The buyer's ex ante gain is $3104/159$ dollars with four seats and $776/39$ dollars with five. If the low-cost seller takes at indifference, the best bid is \$10. In both versions of the window the low type trades and the high type passes at the optimal accepted price. Switching who posts moves the price from \$43 to \$11 under the pass-at-indifference convention.[^bid]

## Game theory of the full table

### A Nash equilibrium with universal waiting

If every seat waits at every history, the resulting profile is a Nash equilibrium. Fix all other seats at this strategy. A unilateral deviation can post quotes, but an execution requires another seat's standing quote or acceptance. The deviator alone cannot change any holdings or cash balances, so every deviation gives exactly the same settlement on every deal. The unilateral improvement is zero for all seats. The argument works for any scheduling convention that permits waiting and requires two distinct participants in a trade.

This equilibrium relies on the actions prescribed at histories reached after deviations. For example, consider a reachable late history where one seat has bought 11 spades and a rival's valid \$1 club offer is available to it as the last action. Two seats can start with six and five spades and sell those cards to the same buyer without any spades moving back. The ledger then certifies clubs as the goal. With adequate cash, accepting gains at least \$9 over passing in every consistent world. Waiting at that information set fails sequential rationality. The universal-waiting result alone therefore gives no reason to play passively against a table that quotes and takes.

### A finite model for active play

To analyze active trading as an equilibrium, specify the move protocol. A finite model for the four-minute round can use a fixed number of windows, a public random priority rule with full support to order each window's decisions, a finite grid of affordable prices, and explicit rules for quote visibility, invalid orders, and closing the last window. Seats can pass at any opportunity. Use the supplied one-card executions and quote resets. Perfect recall means each seat remembers its starting hand, its own actions and observations, and the public history it has seen. The exact equilibrium depends on the timing, visibility, priority, and cash conventions chosen.

One way to write the equilibrium conditions uses the probability of one's own action sequences. Let $r_i(\sigma)$ be the product of seat $i$'s move probabilities along sequence $\sigma$, with $r_i(\varnothing)=1$. At information set $I$, let $\sigma(I)$ be its prior sequence. The linear constraints are
$$
\sum_{a\in A(I)}r_i(\sigma(I)a)=r_i(\sigma(I)),\qquad r_i\ge0.
$$
The sequence on the left includes the information set as the identity of the action. Perfect recall makes the parent sequence well defined. Conversely, divide each child realization weight by its parent wherever that parent is positive. This recovers the behavioral probabilities, with arbitrary probability vectors where the parent is zero.

Collect the flow equations as $E_i r_i=e_i$. For terminal history $z$, multiply the probability of chance's moves, $\pi_c(z)$, by the realization weight of each seat's terminal sequence $\sigma_i(z)$. Summation gives
$$
u_i(r)=\sum_z P_i^{\rm net}(z)\,\pi_c(z)\prod_j r_j(\sigma_j(z)).
$$
Thus, against fixed rivals, seat $i$'s objective is linear in $r_i$. Writing the coefficient vector as $v_i(r_{-i})$, its best response and dual certificate are
$$
\begin{aligned}
\mathrm{BR}_i(r_{-i})&=\max_{x\ge0,\ E_i x=e_i}\ v_i(r_{-i})^\top x,\\
\mathrm{BR}_i(r_{-i})&=\min_{y:\ E_i^\top y\ge v_i(r_{-i})}\ e_i^\top y .
\end{aligned}
$$
Weak duality follows by multiplying the coordinatewise dual inequalities by $x$ and applying the flow equations. Backward maximization over a seat’s own sequences constructs a primal and a dual solution with matching values.[^equilibrium] In particular, exhibiting a feasible $y_i$ with $e_i^\top y_i-u_i(r)\le\varepsilon_i$ bounds every unilateral gain by $\varepsilon_i$. A profile plus such a certificate for every seat at $\varepsilon_i=0$ proves Nash equilibrium. To claim sequential rationality one also needs beliefs and continuation optimality at information sets reached with probability zero.

The sum $\sum_i(\mathrm{BR}_i-u_i)$ is the total incentive to deviate measured against the profile. Each term is nonnegative because the seat can keep its current plan. A four- or five-seat constant sum means the other seats' combined payoff is the negative of yours. It leaves room for those seats to disagree over their own payoffs, which is precisely what happens when a trade takes bonus share from outsiders. Two-player minimax applies if you deliberately model the other seats as a single adversarial decision-maker with specified information and coordination. The unilateral Nash certificate addresses the original players' individual incentives.

Regret minimization also needs a separate verification step. If each seat has average external regret at most $\epsilon$ over a sequence of play, the empirical **joint** distribution obeys
$$
\mathbb E\,[u_i(a_i',a_{-i})-u_i(a)]\le\epsilon
$$
for every fixed alternative pure plan $a_i'$. This is the defining deviation inequality of an $\epsilon$-coarse correlated equilibrium. Taking a product of the empirical marginals can change both terms because it destroys the correlations. Therefore the independent behavioral profile still needs a unilateral best-response calculation before it can be called approximately Nash.

[^quote]: [last_quote_figgie_values](../../proofs/Figgie/Equilibrium.lean#L18) and [last_quote_priors](../../proofs/Figgie/Equilibrium.lean#L41) check the values and priors. Lean checks the buyer response at every nonnegative integer price and the seller response to every integer offer or pass in [the best-response theorems](../../proofs/Figgie/Equilibrium.lean#L62). The text supplies Bayes consistency and the finite-menu tremble argument.
[^bid]: Lean checks [buyer_posted_optimal](../../proofs/Figgie/Equilibrium.lean#L97) for every nonnegative integer price under the specified seller response, and checks the two [ex ante gains](../../proofs/Figgie/Equilibrium.lean#L117).
[^equilibrium]: For the equal-value construction, write each row as children minus parent, with a separate row for the empty sequence. For a sequence $\sigma$ set $D(\sigma)=v_i(\sigma)+\sum_{I:\sigma(I)=\sigma}y_I$, where $y_I=\max_a D(\sigma(I)a)$. Compute these values from the leaves up and set the empty-sequence row's dual value to $D(\varnothing)$. The dual inequality at a nonempty sequence $\sigma(I)a$ is exactly $y_I\ge D(\sigma(I)a)$, and the empty-sequence inequality is equality. Choose a maximizing action at every information set. Every sequence realized with positive weight then has a tight dual inequality. Multiplying by these weights and summing shows that the objective equals $D(\varnothing)$.
