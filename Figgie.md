# Figgie strategy from first principles

Figgie is a market for state-contingent claims with a contest for the largest position. A goal card pays \$10 on its own. Its remaining value comes from what the transfer does to the race for the bonus. Both the identity of the seller and the seller's willingness to trade can change the price a buyer should pay.

The practical policy is to infer the deck and the live positions jointly, value each transfer against its named counterparty, and reserve a premium for sequences of trades that can actually reach a useful position. The equilibrium analysis gives two exact results. Universal waiting is a Nash equilibrium of the ordinary trading game. A restricted last-quote game has a separating equilibrium with trade, and its price shows how an apparently profitable offer becomes a bad buy once seller selection is accounted for.

The [strategy by position and table size](Regimes.md) develops the leader-gap rules, provides a census of four- and five-seat openings, and derives what changes in a two-player variant.

The [strategy playbook](Strategy.md) groups the decisions by when to use them, with links to the [opening benchmarks](Benchmarks.md) and [two-trade puzzle](Sequences.md).

The [research note on quote resets](Research.md) develops continuous-time models of delaying a rival fill and buying information from fresh order flow.

The [public-belief models](CommonInformation.md) derive sequential incentives over two trade windows. [Inventory conditioning](InventoryConditioning.md) and [selective probing](PartialIdentification.md) give exact strategy inputs when quotes restrict or only partly identify the joint holdings.

## Rules and objective

Let $n\in\{4,5\}$ and $m=40/n$. Write the suits in order $S,C,H,D$, with same-color pairs $S,C$ and $H,D$. A deck type $d$ specifies a 12-card suit and a distinct 8-card suit. Assume a uniform draw among these 12 types and a uniform assignment of the 40 labeled cards to equal hands. Players start with \$350 and ante \$50 at four seats or \$40 at five. The public sources give conflicting Standard durations. Timed examples below state their own horizons. Treat exact fractional bonus shares as chips. The objective is expected net chips in one round, with cash feasibility imposed where the model requires it. A session objective such as probability of finishing first requires the bankroll vector and remaining rounds in the state. [Supplied rules](RULES.md).

Let $g(d)$ be the mate of the 12-card suit, $G=d_{g(d)}$, and $B(G)=200-10G$. If $k_i$ is seat $i$'s final goal count, its share and gross payout are
$$
T=\max_j k_j,\qquad
F_i(k)=\frac{\mathbf 1\{k_i=T\}}{\#\{j:k_j=T\}},\qquad
P_i(k;G)=10k_i+B(G)F_i(k).
$$
Net profit is $P_i$ plus receipts minus payments minus $200/n$. The goal counts sum to $G$, the shares sum to one, and every cash payment has two opposite entries. Thus the sum of net profits is zero on every completed round. Before the deal, each seat's expected net profit with universal waiting is zero by exchangeability. A particular hand can have a substantially higher or lower settlement value.[^payoff]

## The opening posterior

For a starting hand $h=(h_S,h_C,h_H,h_D)$, Bayes' rule gives
$$
w_d(h)=\prod_s\binom{d_s}{h_s},\qquad
\Pr(d\mid h)=\frac{w_d(h)}{\sum_e w_e(h)},\qquad
\Pr(g=s\mid h)=\sum_{d:g(d)=s}\Pr(d\mid h).
$$
Every size-$m$ subset of the deck is equally likely. Choosing $h_s$ cards independently from each labeled suit counts the hands of that composition, so $\binom{40}{m}$ is the common likelihood denominator. Take $\binom{a}{b}=0$ for $b>a$. Four of the 12 decks have $G=8$ and eight have $G=10$. Each named suit has prior probability $1/4$ of being the goal. A random physical card has probability $\mathbb E[G]/40=7/30$ of paying, including after revealing only its suit by suit symmetry. The expected face payment for that card is $7/3$ dollars.[^opening]

Within a color, observing more of one suit favors its mate as the goal. To see this, pair the deck types by swapping the two same-color suit labels and hold the opposite color fixed. If your counts are $b\ge a$ and the shorter suit in that pair has size $q\in\{8,10\}$, putting the 12-card suit on the larger observation gives the larger weight. Where both binomial coefficients are positive, the ratio $\binom{12}{t}/\binom qt$ increases with $t$ because its successive multiplier is $(12-t)/(q-t)$. Above $q$, the impossible assignment has weight zero. Sum the paired comparisons to obtain the statement about goal probabilities.[^opening]

Conditional on $d$ and $h$, fix any suit $s$ and put $r=d_s-h_s$. The distribution of its remaining counts among the named rival seats is
$$
\Pr((K_{js})_{j\ne i}=a\mid d,h)=
\frac{\prod_{j\ne i}\binom{m}{a_j}}{\binom{(n-1)m}{r}},
\qquad \sum_{j\ne i}a_j=r.
$$
The $r$ remaining cards of that suit occupy a uniformly chosen subset of the rival seats' slots. The denominator equals the sum of the numerators because selecting a subset and counting it by the number of slots selected in each seat are two counts of the same objects. In particular, a named rival holds none of the suit with probability $\binom{(n-2)m}{r}/\binom{(n-1)m}{r}$. This marginal suffices for an opening payoff on a known deck. Different suit columns are coupled by the fixed hand sizes.

## Evidence during trading

### What the ledger proves

Let $X_{is}$ be seat $i$'s initial count and $D_{is}(t)$ be the cumulative buys minus sells through event $t$, with $D_{is}(0)=0$. The live count is $K_{is}(t)=X_{is}+D_{is}(t)$. Compatibility with every transfer in the ledger is equivalent to
$$
X_{is}\ge L_{is},\qquad L_{is}=\max_{0\le t\le T}(-D_{is}(t)).
$$
Each prefix must leave a nonnegative count. Conversely, if all prefixes do, a seller's count before each unit sale was at least one. This uses the deepest deficit, which can be earlier than the current position. For example, two sales followed by two purchases leave zero net displacement and still certify two initial cards. At deck level, $\sum_i L_{is}\le d_s$ is necessary. If a ledger certifies at least 11 cards of one suit, that suit is the 12-card suit and its mate is the goal.[^ledger]

For a fixed deck, all candidate initial count matrices satisfy $\sum_s X_{is}=m$ and $\sum_i X_{is}=d_s$, in addition to the ledger bounds and your fixed row $h$. The deal weight of a matrix is proportional to
$$
W_d(X)=\prod_s\frac{d_s!}{\prod_i X_{is}!}.
$$
For each suit, allocate its labeled cards to the seats with those counts. The four allocations together determine the deal. Each deck has the same $40!/(m!)^n$ possible deals, so no deck-specific denominator is needed when normalizing across $d$ and $X$.

An exact sum over the feasible matrices can be written as a coefficient extraction. For each suit let $A_s(d)$ contain its allowed column vectors $a$, including the fixed entry $a_i=h_s$. Then the total feasible deal weight for $d$ is
$$
[z_1^m\cdots z_n^m]\;
\prod_s\left(
\sum_{a\in A_s(d)}\frac{d_s!}{\prod_j a_j!}
\prod_j z_j^{a_j}
\right).
$$
Each product term picks one column per suit. Its exponent at seat $j$ is that seat's hand size. A marked column or direct summation gives the distribution of the live counts needed for a particular trade. A quote imposes a possession constraint only if the trading mechanism validates possession at posting. An executed sale always imposes the constraint.

### What actions suggest

Write $\omega=(d,X)$ for a candidate world. Starting with the deal weights, an opponent's observed action $a_t$ multiplies the weight of $\omega$ by the probability that the opponent would choose it with their private information in that world.
$$
\mu_T(\omega)\ \propto\ \Pr(\omega\mid h)
\prod_{t:\,\mathrm{opponent}}\Pr(a_t\mid\omega,H_{t-1},\text{policy model}).
$$
Include mechanical feasibility in these probabilities or as explicit indicators. Use the chain rule on the whole record. Repeated quotes from the same seat are typically related through that seat's private information and evolving public beliefs. Our own decision to act changes the public state, and our posterior about hidden hands updates from what we observe in response. Reweighting by our own choice would reuse information we already had. If opponent policies themselves are uncertain and persistent, treat the policy type as a hidden variable and marginalize it only after updating.

With clock data, the same calculation can be expressed using marked event intensities $\lambda_a(u\mid\omega,H)$. A no-action interval $[t,t']$ contributes $\exp(-\int_t^{t'}\sum_a\lambda_a(u)\,du)$. A subsequent action with mark $a$ multiplies this by $\lambda_a(t')$. This follows by multiplying the no-event probabilities $1-\sum_a\lambda_a(u)\,du+o(du)$ and taking the limit. Waiting is informative only to the extent that the model predicts different waiting times in different worlds.

Weighting feasible worlds only by $W_d(X)$ gives a reference distribution for a fixed, externally specified ledger subject to feasibility. For an endogenously selected ledger it is the baseline obtained by taking behavioral likelihoods constant over feasible worlds. It is useful for pricing under explicit assumptions and for testing how much an inferred signal matters.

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
The normalization in the updated mean is positive. The smallest numerator assigns weight $1$ to gains and $\kappa$ to losses independently in each world. Thus the ratio $\mathbb E_0[Y_+]/\mathbb E_0[Y_-]$, when the denominator is positive, is the likelihood-ratio distortion the trade can survive. A signal that rules out feasible worlds lies outside any finite $\kappa$ of this form. The last-quote example below gives exactly that kind of selection.[^sensitivity]

## Pricing cards and positions

### The final transfer

A proposed purchase in suit $s$ from $j$ changes both counts if $g=s$. In a possible world with current goal counts $k$ and that seller able to deliver, define the buyer's gross marginal value as
$$
V_i(\omega;s,j)=
\mathbf 1\{g=s\}\bigl[10+B(G)\{F_i(k+e_i-e_j)-F_i(k)\}\bigr].
$$
Here $e_j$ is the vector with one at $j$ and zero elsewhere. To evaluate the share, set $x=k_i$, $y=k_j$, and let $M$ be the largest outsider count with multiplicity $a$. The buyer is behind when $x<\max(y,M)$, alone when $x>\max(y,M)$, and otherwise has share $1/(1+\mathbf 1\{y=x\}+a\mathbf 1\{M=x\})$. Recompute with $(x+1,y-1)$. The corresponding cost for a sale to $j$ is
$$
C_i(\omega;s,j)=
\mathbf 1\{g=s\}\bigl[10+B(G)\{F_i(k)-F_i(k-e_i+e_j)\}\bigr].
$$
A transfer toward a seat cannot reduce its bonus share. If it already had a positive share, the extra card and the seller's loss make it the sole leader. If it had zero, any new share is weakly higher. Reversing this argument gives monotonicity for the seller. Conditional on the suit being the goal, either gross marginal is between \$10 and $10+B(G)$.[^shares]

If the game settles after the trade or the pass, the reservation bid is the conditional mean of $V_i$ and the reservation offer is the conditional mean of $C_i$, using the information available at acceptance. A one-dollar tick permits buying at an integer strictly below the cap and selling at an integer strictly above the floor. At indifference both actions give the same expected chips under this model. The \$10 face term has mean $10\Pr(g=s\mid\text{information})$. The bonus term is a probability-weighted change in share. A single common price per suit discards both position and counterparty.

For an open bid, let $J$ be the seat that fills it and let $F$ be the event that it fills. If posting can only change whether this transfer executes and settlement follows the opportunity, the bid's value over standing pat is $\Pr(F)\mathbb E[V_i(\omega;s,J)-p\mid F]$. The fill event is selected by the sellers and competing actions. Likewise an open offer earns $\Pr(F)\mathbb E[p-C_i(\omega;s,J)\mid F]$. A one-dollar improvement in priority is worthwhile only if the resulting changes in the fill distribution and continuation cover its price effect. Quotes in all suits clear together after the first execution, so two displayed prices cannot automatically be valued as two guaranteed fills.

### Who funds the gains from trade

In a known state, let $V_b$ be the buyer's gross gain and $C_s$ the seller's gross loss from the same goal transfer. The buyer gains $V_b-p$ and the seller gains $p-C_s$. Their combined surplus is
$$
V_b-C_s=-B(G)\sum_{j\text{ outside the trade}}\bigl[F_j(k')-F_j(k)\bigr].
$$
The face payments cancel and total bonus share stays one. Both can strictly gain at a continuous price exactly when $C_s<V_b$, and a one-dollar grid requires an affordable integer strictly between them. With $G=10$, positions $(2,2,3,3)$ become $(3,1,3,3)$ when seat one buys from seat two. The seller's cost is \$10 and the buyer's value is $130/3$ dollars. The outsiders' combined bonus share falls from one to $2/3$, funding the $100/3$-dollar surplus. The same buyer at two cards facing the seller at four in $(2,4,2,2)$ has a \$60 value and the seller has a \$60 cost. The same trade now redistributes the bonus only between the two participants.[^surplus]

### Exact opening examples

The buy numbers below condition on a fixed named rival being able to sell a card at the opening. The sell numbers assume a fixed named buyer. They use the hand and mechanical possession only, with no likelihood adjustment for an actual decision to quote or fill. For a buy, sum the value over the feasible seller states and divide by the unconditional probability, given the hand, that the rival holds the suit. For a sell, your own card is already known. With exchangeable rivals at the opening, the answer is the same for any fixed rival. The opening formulas above give all terms in the sums.[^prices]

| Seats and starting hand | Quantity | Spades | Clubs | Hearts | Diamonds |
| --- | --- | ---: | ---: | ---: | ---: |
| 4, $(4,2,3,1)$ | Goal probability | 20.02% | 37.98% | 14.56% | 27.45% |
| | Buy cap | \$3.62 | \$17.68 | \$8.60 | \$3.19 |
| | Sell floor | \$13.80 | \$4.37 | \$7.51 | \$2.75 |
| 5, $(3,1,3,1)$ | Goal probability | 17.72% | 32.28% | 17.72% | 32.28% |
| | Buy cap | \$7.83 | \$5.06 | \$7.83 | \$5.06 |
| | Sell floor | \$11.98 | \$3.23 | \$11.98 | \$3.23 |

The no-trade expected gross payouts are \$48.33 and \$39.22, respectively. Subtracting the antes gives approximately −\$1.67 and −\$0.78. In the five-seat example clubs and diamonds are nearly twice as likely to be the goal as spades and hearts, yet buying spades or hearts is worth more at settlement. The extra card is more often pivotal when added to the three already held.

### Complementarity and continuation

A live position with $x>G/2$ goal cards owns the bonus against any redistribution of the other goal cards. Holding $x=G/2$ guarantees at least half, since at most one other seat can match $x$. These are sufficient conditions under arbitrary rival reallocations. Smaller positions can win outright against particular rival holdings. When the goal is uncertain, average these statewise guarantees over the posterior. This gives a lower bound on the final gross payout if you keep your cards, even while rivals trade among themselves.[^shares]

Marginal values can increase after the first purchase. With $G=8$, take positions $(1,2,2,3)$ and suppose both middle seats will sell a card for \$20, sequentially reposting as needed. Either purchase alone adds \$10 and costs \$20. Together they reach $(3,1,1,3)$ and add \$20 in face value plus half of the \$120 bonus. The two trades gain \$40 net. For the buyer's set of available purchases, the marginal gain of the second rises from −\$10 alone to \$50 after the first. This violates submodularity, which would require marginal gains to weakly decrease as the set grows. The same payout saturates once the bonus is locked, so a fixed per-card premium misses both effects.[^bundle]

If the second \$20 fill is available with probability $q$ after the first in this same state, and otherwise settlement follows, the first decision is worth $-10+50q$ over passing. The break-even probability is $1/5$. Reposting, remaining time, cash, counterparty willingness and intervening executions all affect $q$. Counting the second displayed quote as guaranteed would set $q=1$, valuing the decision to start the sequence at \$40 net.

More generally, for a specified opponent and execution model, let $I$ be everything the seat knows and let $J_t(I)$ be the optimal expected final wealth with $t$ opportunities left. Set the terminal value to cash plus conditional gross settlement. At earlier opportunities,
$$
J_t(I)=\max_{a\in A(I)}\sum_o \Pr(o\mid I,a)\,J_{t-1}(I^{a,o}).
$$
The update $I^{a,o}$ includes cash, holdings, the refreshed belief, and the cleared book after a trade. The sum must cover a failed fill, adverse rival trades, and any information learned by acting or waiting. This recursion follows by optimizing future decisions conditional on each observation and then taking the best current action. It applies to a best response when others' policies are fixed. In a session the terminal utility can instead be an indicator of finishing first with a specified tie convention. That objective generally changes reservation prices.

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

## A decision procedure for play

Track the [trade ledger](#what-the-ledger-proves) and update the joint distribution of the deck and holdings. Use the [strategy playbook](Strategy.md) to find the decision rule for an immediate take, a quote you post, or a plan with later fills. Each rule names the information it uses and the alternative it prices against.

## Proof notes and mathematical background

The deck and ledger calculations use multivariate hypergeometric sampling and generating functions. Together they show why initial rival counts for one suit are easy to marginalize and why revealed transfers in several suits couple the calculation across columns.

The majority bonus connects the trade problem to discrete optimization. The bundle example is a concrete failure of a diminishing-returns assumption. The last-quote example connects the same payoff to information economics by showing that a seller’s opportunity cost and the buyer’s value depend on a common hidden state. Extensive-form game theory combines the two by making both the payoff from a transfer and the belief induced by the quote part of a single strategic model.

The Lean project uses Lean 4.31.0 and the standard library. Run `lake build` from the repository root. The proof notes distinguish kernel-checked theorems, numerical evaluations, and derivations in the text. [Lean umbrella module](proofs/Figgie.lean) · [Module map](Strategy.md#lean-modules).

[^payoff]: Lean proves the exact pot identity for any nonempty count vector in [pot_conservation](proofs/Figgie/Settlement.lean#L101) and conserves the buyer's and seller's combined cash in [cash_conservation](proofs/Figgie/Settlement.lean#L114). Exchangeability plus conservation gives the pre-deal zero expectation in the text.
[^opening]: Lean enumerates [the deck prior and card prior](proofs/Figgie/Rules.lean#L56), checks the paired binomial inequality for all legal individual starting counts, and checks both [example posteriors](proofs/Figgie/Inference.lean#L31). The sampling formulas follow by the labeled-card and slot counts in the text.
[^ledger]: [feasible_iff_required](proofs/Figgie/Inference.lean#L42) proves the prefix bound for an arbitrary integer trace. The coefficient formula follows by multiplying the per-suit allocation counts and retaining exactly the terms with the prescribed row totals.
[^sensitivity]: The finite-state numerator bound is checked in [adverse_likelihood_minimizes](proofs/Figgie/Decision.lean#L19). The same weights attain the bound whenever the ratio is at least one. The normalization has positive sign, so the checked numerator inequality gives the stated sign test.
[^shares]: The Lean theorems starting at [shareAgainst](proofs/Figgie/Settlement.lean#L5) prove share bounds, monotonicity under a unit transfer into a seat, and the strict lock. For the half-lock, at a positive half total the other goal cards sum to the seat's own count, so at most one opponent can have that many.
[^surplus]: [strict_mutual_gain_iff](proofs/Figgie/Decision.lean#L5) proves the continuous-price condition. The surplus identity follows by subtracting pot conservation before and after the trade, and the examples use the same allocations as the verified last quote.
[^prices]: [opening_valuation_examples](proofs/Figgie/Opening.lean#L41) checks exact opening payouts, buy caps and sell floors for both hands against binomial summation. Use the rationals there to reproduce the table.
[^bundle]: [bundle_increments](proofs/Figgie/Examples.lean#L5) checks both separate purchase gains and their joint gain. The two-outcome expectation has its strict profitability threshold checked in [bundle_positive_iff](proofs/Figgie/Examples.lean#L10).
[^quote]: [last_quote_figgie_values](proofs/Figgie/Equilibrium.lean#L18) and [last_quote_priors](proofs/Figgie/Equilibrium.lean#L41) check the values and priors. Lean checks the buyer response at every nonnegative integer price and the seller response to every integer offer or pass in [the best-response theorems](proofs/Figgie/Equilibrium.lean#L62). The text supplies Bayes consistency and the finite-menu tremble argument.
[^bid]: Lean checks [buyer_posted_optimal](proofs/Figgie/Equilibrium.lean#L97) for every nonnegative integer price under the specified seller response, and checks the two [ex ante gains](proofs/Figgie/Equilibrium.lean#L117).
[^equilibrium]: For the equal-value construction, write each row as children minus parent, with a separate row for the empty sequence. For a sequence $\sigma$ set $D(\sigma)=v_i(\sigma)+\sum_{I:\sigma(I)=\sigma}y_I$, where $y_I=\max_a D(\sigma(I)a)$. Compute these values from the leaves up and set the empty-sequence row's dual value to $D(\varnothing)$. The dual inequality at a nonempty sequence $\sigma(I)a$ is exactly $y_I\ge D(\sigma(I)a)$, and the empty-sequence inequality is equality. Choose a maximizing action at every information set. Every sequence realized with positive weight then has a tight dual inequality. Multiplying by these weights and summing shows that the objective equals $D(\varnothing)$.
