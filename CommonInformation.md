# Public beliefs and two-window trading

A buyer can gain from a sequence whose first seller would rather refuse. The key is the first seller's **continuation cost**. In one position the first sale by itself costs ten chips of settlement, while the two-sale sequence costs the first seller seventy. In a second position an outsider bears the later bonus loss, and two trades form a sequential equilibrium. The downstream price menu determines whether there is enough buyer surplus to finance the first trade.

## The reduced protocols

Use the deck, transfers, reset rule, and payouts in the [Figgie rules](RULES.md). A public announcement fixes the deck, the buyer's full initial hand, and the possible goal-card allocations. The other seats know their own hands. Offers, takes, and passes are public. A fill clears the book, and an unfilled offer expires before the next window. Only the designated buyer may take. All the stated prices are affordable.

- **G1** gives a named seller one chance to offer a goal card at an integer price from 1 to 130, followed by the buyer's decision. The possible goal holdings are $(2,2,3,3)$ and $(2,4,2,2)$ in buyer, seller, outsider order, with a fifth seat holding zero goal cards where applicable.
- **G2** gives seller A a window followed by a window for seller B, regardless of the first outcome. Spectators keep their cards and collect their terminal payout.

Conditional on the focal hand, an allocation of the remaining goal cards among seats has weight $\prod_j\binom{m}{k_j}$. In these models the buyer's hand is identical across worlds. Each active seller's goal holding distinguishes the worlds, and the residual suits do not affect the actions or payoffs. Thus it suffices to use the goal allocation as the hidden type. The common posterior after a quote follows Bayes' rule using the seller's type-dependent prescription.

## Best-response bounds

For a fixed opponent profile, let $f(s)$ be the sum of terminal payoffs associated with the deviator's sequence $s$, weighted by the chance and opponent probabilities along those histories. The deviator controls its own action, so its strategy weights enter separately as realization weights. An information set $I$ retains the public history and the player's private observations. Let $s_I$ denote its parent sequence.

For each sequence $s$ define
$$
D(s)=f(s)+\sum_{I:s_I=s}y_I,\qquad y_I=\max_a D(s_I+(I,a)).
$$
All terms can be defined from the leaves backward. If $s=s_I+(I,a)$, the inequality $y_I\ge D(s)$ bounds the payoff and descendant dual terms of that sequence. The root inequality uses $D(\varnothing)$. Multiply the inequalities by any feasible realization weights and add. Flow conservation cancels the terms indexed by information sets, leaving a best-response upper bound of $D(\varnothing)$. Choosing a maximizing action at each information set makes this bound tight. [Sequence-form reference](https://ai.stanford.edu/~koller/Papers/Koller%2Bal%3AGEB96.pdf).

The belief description gives the same recursion in probability terms. Condition on opponents' observed actions using their prescriptions. At one's own turn, condition on one's private information and optimize over the available actions. Giving the deviator the hidden world can only increase their optimum, provided opponents continue responding to their original observations. This gives an information-relaxation bound. A public posterior is sufficient only if the proposed state also determines the subsequent prescriptions and transitions. [Common-information framework](https://arxiv.org/abs/1510.07001).

## G1 exact deviations

In G1 the two buyer values are $130/3$ and $60$, with seller costs $10$ and $60$. Write $q$ for the high-cost prior, equal to $21/53$ with four seats and $5/13$ with five.

| Profile | Four-seat sum of deviation gains | Five-seat sum |
| --- | ---: | ---: |
| Low-cost seller asks 43, high-cost seller passes, buyer takes up to 43 | 0 | 0 |
| Low-cost seller asks 49, high-cost seller passes, buyer takes up to 49 | $544/159$ | $136/39$ |
| Both types ask 49, buyer takes up to 49 | $231/53$ | $55/13$ |

At 43 the buyer accepts the low-cost offer profitably and the high-cost type loses money at every accepted price. In the second row, the offer identifies the low-cost type, giving the buyer gain $49-130/3=17/3$ from passing rather than accepting. This happens with probability $1-q$. In the pooled third row, the buyer's prior value exceeds 49, so acceptance is optimal. Only the high-cost seller can improve, by passing to save 11 chips when that type occurs. Revealing the world to the pooled buyer would instead let them avoid the low-value trade, an improvement of $(1-q)17/3$. [G1 equilibrium derivation](research/foundations/Equilibria.md#equilibrium-of-a-last-quote).

## The G2 continuation externality

Use the goal vectors $(1,4,2,1)$ and $(1,2,1,4)$ in buyer, A, B, spectator order. They permute rival goal holdings and have equal probability. Let A quote from $(12,20,24,26)$ and B from $(8,15,25)$. Consider the profile where A asks 24, the buyer takes first asks up to 25, and B asks 25 following a first fill but passes otherwise. After a first fill the buyer takes all the listed second asks. Without a first fill the buyer takes only at 8.

A's card alone adds ten to the buyer's settlement in both worlds. B's card after the first fill adds 70 in the favorable world and ten in the other. The buyer's net from the path is 31 or −29, so its expectation is one. At the stipulated prices this is the buyer's best response. Full information would let the buyer attempt the sequence only in the first world, earning $31/2$ in expectation and exceeding the original value by $29/2$.

In the first world, A moves from four goal cards and a sole lead to three and a sole lead after the first sale. B's later sale gives the buyer three cards and takes 60 of bonus from A. The combined loss of settlement is seventy. All accepted first asks are at most 24, so A strictly prefers to pass. In the other world the combined loss to A is ten and 24 is the best accepted ask. The unilateral improvement is 46 chips in the first world and **23 in expectation**. B already maximizes its gain. B's settlement cost is ten, so 25 is the best accepted second ask following a first fill, and passing avoids a loss when the only accepted price is 8. The spectator has no actions. [Continuation payout identities](proofs/Figgie/ContinuationExternality.lean).

## Two trades with an outsider bearing the bonus loss

Replace the two allocations with $(1,2,2,3)$ and $(1,1,1,5)$. Their weights are $\binom{10}{2}^2\binom{10}{3}$ and $\binom{10}{1}^2\binom{10}{5}$, giving the favorable prior $135/149$. The first card adds ten to the buyer. The second adds 70 or ten after a first fill, and adds ten on its own. Both sellers' settlement costs remain ten each even after both trades. The additional bonus in the favorable world comes from the spectator.

Let A's asks be $(12,20,49,50)$ and B's be $(8,15,25)$. Backward induction gives the following assessment under a type-independent public posterior.

1. Without the first fill, only an 8-chip second quote would sell, below B's cost. B passes.
2. With the first fill, the buyer's expected gross value for the second card is $9590/149$, so B maximizes its gain by asking 25.
3. Taking the first card is worth $10+9590/149-25=7355/149$ before its price, against the zero increment from passing. A asks 49, the largest accepted first price. Buying both gives the buyer $54/149$ in expectation.

At each public history, each seller's prescription uses the same action in both types and the buyer's action depends on the observed price and first outcome. Every world has the same legal menus. Consequently type-independent trembles with full support give the same probability of a public history in each world, leaving the common prior unchanged even on histories that the limiting strategy does not reach. The backward comparisons give optimal actions at those histories also. The strategies and beliefs therefore form a sequential equilibrium. [Exact payoffs and thresholds](proofs/Figgie/ContinuationExternality.lean).

### Giving the downstream seller more prices

Now B can post any integer from 8 to 65. Following a first fill, the largest accepted price is 64. The buyer's first-quote cap falls to $10+9590/149-64=1544/149$. Every admissible first ask is at least 12. Under the same belief construction, A passes, the buyer would refuse every first offer, and B passes after no first fill. Following an off-path first fill the optimal final offer is still 64. This establishes a no-trade sequential equilibrium for the expanded grid under the stated assessment.

The general threshold in this two-window geometry is
$$
p_1\le f+V_2-p_2,
$$
where $f$ is the first card's face value, $V_2$ is the expected second-card settlement value conditional on the first fill, $p_2$ is the downstream seller's best accepted ask, and passing has zero continuation increment. If the downstream integer menu allows an ask within a tick of $V_2$, less than one chip of continuation surplus can finance the first sale, aside from possible equality at an integer with a strict take convention. The conclusion uses the common-belief assessment and its response law.

For the coarse path the combined price is 74, and expected value is $20+60q$. Strict profit requires $q>9/10$. The prior $135/149$ clears that threshold by $9/1490$, so even one extra chip in combined price makes the path unprofitable under that prior.

## When the belief vector is insufficient

A compressed public state suffices if it determines terminal payoffs, private menus, opponent prescriptions, and the distribution of subsequent compressed states given actions. Backward induction then makes value a function of that key.

For a counterexample, return to $(1,4,2,1)$ and $(1,2,1,4)$. A chooses 12 or 20 with equal probability in each world, and the buyer passes in either case. Let B's fixed law be to offer at 8 following a declined 12 and pass following a declined 20. When B acts the posterior, cash, inventories, book and window are the same. The buyer's settlement value of a lone purchase from B is ten in both worlds. Thus the declined 12 creates two chips of continuation value relative to standing pat, while the declined 20 creates zero. A key dropping the past quote cannot recover those values. This is a counterexample for a best response against history-dependent prescriptions, with B willing to sell below cost.
