# Figgie strategy by position and table size

The useful distinction is how close a seat is to changing its share of the bonus. A likely goal can be a poor buy when you're already ahead or too far behind. A less likely goal can be the better buy if one card puts you into a tie or gives you the lead. In the opening model below, no most likely goal is a best buy in **19.81% of four-seat deals** and **35.92% of five-seat deals**. During play, the corresponding question is whether a particular seller can close the gap.

These notes use the supplied deck, payout, and trading rules and the expected-chip objective from the main derivation. Four and five seats are the supplied formats. The two- and eight-seat examples keep the 40-card deck, \$200 pot, equal shares of the ante, and equal hand sizes. They are mathematical variants that isolate what table size changes. [Rules](RULES.md) · [Main derivation](Figgie.md).

For the expected value of these choices across full deal distributions, see the [opening benchmarks](Benchmarks.md). For a strategy that depends on several fills, see the [two-trade puzzle](Sequences.md).

Use the [strategy playbook](Strategy.md) to choose the action for each regime.

## One trade and the leader gap

Work in one possible world where the quoted suit is the goal and the game settles after this decision. You hold $x$ cards, the named seller holds $y\ge1$, and the largest outsider count is $M$. Take $M=0$ if there are no outsiders. Before the purchase the top rival count is $L=\max(y,M)$. After it the top rival count is $L'=\max(y-1,M)$, while you hold $x+1$.

The purchase raises your bonus share exactly when $x\le L$ and $x+1\ge L'$. If you already lead outright, you already have the full share. If you are still behind after the trade, both shares are zero. Otherwise you go from zero to positive or from a tie to an outright lead. Buying from the sole leader lowers $L$ by one. Buying from anyone else leaves $L$ unchanged.[^pivotal]

| Where you start | Effect of buying one goal card | Decision |
| --- | --- | --- |
| Ahead outright | Keeps your whole bonus | Price the purchase at face value in this world. Test sales before paying to extend the lead. |
| Tied at the top | Gives you the whole bonus | Value the buy at \$10 plus the shares you take from the other leaders. |
| One behind | Makes you a leader or co-leader | Buying from the sole leader wins outright. Buying from another seat gives a tie, whose size determines the premium. |
| Two behind | Can create a tie only if the seller is the sole leader | Price the leader's card separately. An equally priced offer from a different seat can have zero immediate bonus value. |
| Three or more behind | Leaves you behind after any one buy | Look for an attainable multi-card position before paying a bonus premium. |

The sale rule uses your lead over the top rival before the transfer. If you're already behind, one sale cannot cost you the bonus. If you're tied, selling costs your current share. If you lead by one, every sale costs some bonus. If you lead by two, only a sale **to a current top rival** can lower your share, by giving that rival a tie. A lead of three or more survives any one sale. This follows by taking your count to $x-1$ and allowing the recipient to raise the rival maximum by at most one. The rule also follows by viewing a sale as the reverse of a buy.[^pivotal]

For example, with eight goal cards and holdings $(1,3,2,2)$, you are two behind. Buying from the leader makes all four seats tie, so the card is worth $10+120/4=40$ dollars. Buying from a two-card rival leaves you behind and is worth \$10. These are reservation values for that state with settlement immediately afterward.[^positions]

## The same holding at different table sizes

Here you always hold two of the eight goal cards. The rival distribution changes both the gap and the value of closing it.

| Seats | Rival goal counts | Seller's count | Bonus effect | Gross buy cap |
| --- | --- | ---: | --- | ---: |
| 2 | $(6)$ | 6 | Still behind | \$10 |
| 4 | $(3,2,1)$ | 3 | Go from behind to sole leader | \$130 |
| 4 | $(3,2,1)$ | 1 | Go from behind to a two-way tie | \$70 |
| 5 | $(2,2,1,1)$ | 2 | Convert a three-way tie to a sole lead | \$90 |

All rows start with the same own holding and the same goal probability of one. The four-seat rows show why scanning for the cheapest copy of the suit can pick the wrong source. The \$130 cap is possible because buying from the sole leader with a one-card deficit flips the whole bonus in one trade.[^positions]

### Two-player variant

All remaining goal cards sit with the one opponent. Write $a=G/2$, an integer because $G$ is eight or ten. You lose the bonus at $x<a$, split it at $x=a$, and win all at $x>a$. A one-card purchase changes the bonus only when $x=a-1$ or $x=a$. In both cases it buys half the bonus and is worth \$70 when $G=8$ or \$60 when $G=10$. A one-card purchase cannot move straight from losing to winning across an even total. There is also no outsider whose bonus share can fund a trade. For every transfer, the buyer's gross gain equals the seller's gross loss in each world.[^heads]

The strategic implication is stronger than the pricing cap. Each seat can unilaterally freeze its position by never quoting or taking. In any Nash equilibrium, every private starting-hand type can therefore secure its expected no-trade settlement. Each type's equilibrium gain over that fallback must be weakly nonnegative, since it could switch to waiting whenever it sees that type. The ex ante sum of the gains is zero by conservation, so every positive-probability type has **exactly its no-trade expectation**. With equal hands and equal antes, each seat's ex ante net expectation is zero. Trades can still occur at indifference. At a larger table, your refusal to trade leaves rivals free to alter the bonus race.

### Any number of seats

The leader-gap rule applies with arbitrary player count and varying hand sizes. Suppose seat $i$ starts with $m_i$ cards and the deck still totals 40. Given your full hand and the deck, the remaining $r$ cards of one suit occupy a uniform $r$-subset of the $40-m_i$ rival slots. If the rival counts of that suit are $a_j$, their probability is
$$
\frac{\prod_{j\ne i}\binom{m_j}{a_j}}{\binom{40-m_i}{r}},\qquad \sum_{j\ne i}a_j=r .
$$
For a hypothetical three-seat deal one can assign 14, 13, and 13 cards and rotate the extra-card seat over rounds. A 14-card buyer and a 13-card buyer have different opening distributions. Named rivals can also differ in possession probability. Applying the same formula with the actual slot sizes keeps both effects.

## How often the opening heuristics disagree

For every legal starting hand, the **most likely goal set** contains all suits tied for highest goal posterior. The **best buy set** contains all suits tied for highest final-transfer cap, with a fixed named opening seller, conditional on that seller holding the suit. A suit is eligible for the buy ranking when the seller can hold it with positive probability. The calculation conditions on possession alone.

| Seats | Cards per seat | Legal count vectors | Goal and buy leaders disjoint | Some strict rank reversal | Bonus dominates face in every best buy |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2, variant | 20 | 1,291 | 13.57% | 44.21% | 91.67% |
| 4 | 10 | 286 | 19.81% | 63.39% | 91.84% |
| 5 | 8 | 165 | 35.92% | 84.04% | 92.71% |
| 8, variant | 5 | 56 | 67.82% | 94.89% | 99.79% |

A strict rank reversal means that one eligible suit has a higher goal probability and a lower buy cap than another eligible suit. Possession conditioning can also contribute to a reversal. For the rightmost column, the expected bonus increment strictly exceeds the expected \$10 face leg for each suit tied for the highest cap. Each frequency weights a count vector by its probability of being dealt. For a hand $h$ let $w(h)=\sum_d\prod_s\binom{d_s}{h_s}$. Add $w(h)$ when the event holds and divide by $12\binom{40}{m_i}$. The denominator comes from counting all size-$m_i$ hands on each deck. The numerator for a buy cap sums the statewise transfer values over seller possession and divides by its probability, as in the main derivation. The four rows use exact rational comparisons before rounding.[^census]

For a four-seat example, take $(S,C,H,D)=(0,4,3,3)$. Spades are the most likely goal at 36.68%, yet the spade buy cap is \$3.66. Hearts and diamonds each have a 26.56% goal probability and a \$16.20 buy cap. In the spade worlds you cannot win or tie the bonus with a single card. Three hearts or diamonds can be a contested position. A suit forecast by itself cannot express that difference.

We can also fix the goal size and ask how often a **randomly dealt, feasible** opening goal transfer from one named seller would improve the buyer's bonus share. Here the buy and sell seats are fixed before the deal and the sample is conditioned on the seller holding at least one goal card. This is a geometry calculation, independent of the goal-inference calculation.

| Seats | Pivotal if $G=8$ | Pivotal if $G=10$ |
| --- | ---: | ---: |
| 2, variant | 53.59% | 50.52% |
| 4 | 45.31% | 46.22% |
| 5 | 48.54% | 45.12% |
| 8, variant | 53.00% | 50.20% |

For this table, sum the slot counts $\prod_j\binom{m_j}{k_j}$ over allocations satisfying the pivotal condition and seller possession. The number of feasible allocations of the labeled **slots** is $\binom{40}{G}-\binom{40-m_{\rm seller}}{G}$. Dividing gives the displayed probability. Four to five seats raises the pivotal rate with eight goal cards and lowers it with ten. The large change in the opening rank reversal rate cannot be read off a single pivotal frequency. That ranking also depends on which suits are likely for the hand you see and how much share a pivotal trade gains.[^geometry]

## Planning for a tie or a lead

For one seller with $y$ goal cards and outsiders at maximum $M$, after buying $k$ from that seller you hold $x+k$ and they hold $y-k$. The smallest $k$ making you at least a co-leader and the smallest $k$ giving a strict lead are
$$
\begin{aligned}
k_{\rm tie}&=\max\!\left(0,M-x,\left\lceil\frac{y-x}{2}\right\rceil\right),\\
k_{\rm lead}&=\max\!\left(0,M+1-x,\left\lceil\frac{y+1-x}{2}\right\rceil\right).
\end{aligned}
$$
These formulas use the two inequalities against the seller and the outsiders separately, with $k\le y$ and enough actual fills required. The factor of two reflects that each buy simultaneously grows your position and shrinks the seller's. Once above half the goal cards, you keep the lead against any transfers between rivals.

For several sellers, fix a total of $k$ buys. Let $y_j$ be rival $j$'s current count and $b_j\le y_j$ the number that can actually be bought from them. To reach at least a tie, set $\eta=0$. To lead outright, set $\eta=1$. Each seller must lose at least
$$
r_j=\max(0,y_j-x-k+\eta)
$$
cards. The target is feasible precisely when every $r_j\le b_j$ and $\sum_j r_j\le k\le\sum_j b_j$. Necessity follows from the final count inequalities and conservation. For sufficiency, assign $r_j$ cards to each seller, then allocate the remaining integer units within the unused capacities. This exposes a common trap. There may be enough total cards on offer, yet too few from the leaders who must be weakened for the chosen endpoint.[^targets]

In a known state with committed fills and fixed prices, buy the mandatory $r_j$ from each seller first. Then buy remaining units from the cheapest unused capacity. If a plan uses a more expensive optional unit while a cheaper unit is available, swapping them preserves the target and reduces cost. This prices the minimum cost of reaching at least the target. Exact tie payoffs can still differ across allocations. With live quotes, capacities are scenarios. Every trade clears the book. In the two-purchase example from the main notes, the first fill costs \$10 net and the successful follow-up adds \$50 net. The opener needs a follow-up probability above $20\%$. If the next eligible fill after reset arrives at a constant rate $\lambda$ over $\tau$ remaining minutes, that chance is $1-e^{-\lambda\tau}$. The condition becomes $\lambda\tau>\log(5/4)\approx0.2231$. The assumed rate refers to a follow-up at the required price and from a source that completes the target.

## Putting numbers on intuition

For a named feasible buy, let $q$ be the posterior that the suit is the goal, $\rho$ the probability it raises your share conditional on the suit being the goal, and $\ell$ the mean dollar bonus increment conditional on both. Then the terminal buy cap is
$$
q(10+\rho\ell).
$$
When a conditioning event is impossible, its term contributes zero. The formula follows by splitting the face and bonus payments and conditioning on the worlds where the bonus actually moves. It separates three different reads. “This is the suit” is $q$. “My next card matters” is $\rho$. “It matters a lot” is $\ell$. To estimate $\rho$ from imperfect information, count posterior mass on the tie, one-behind, and two-behind-with-sole-leader rows. A sale uses the corresponding probability and size of lost share.

The formula also gives a break-even pivotal probability. At an offer of $p$ dollars, with $q,\ell>0$, buying has positive value precisely when
$$
\rho>\frac{p/q-10}{\ell}.
$$
If $q=25\%$, $\ell=50$ dollars and the ask is \$6, the trade needs $\rho>28\%$. With $\rho=40\%$ the cap is \$7.50. A competing suit with $q=50\%$ and zero bonus premium has a \$5 cap. The lower-confidence suit is the better buy because enough of its goal worlds pay a larger amount.[^intuition]

| Regime | What to quantify | How to play it |
| --- | --- | --- |
| Trade for face value | Small expected bonus increment and little chance of reaching a better position before settlement | Trade against the conditional $10q$ value, with a small bonus adjustment if warranted. |
| Contest the bonus now | High pivotal probability, especially against a specific seat | Compare the bonus change by seller, then take or quote against that cap. A higher price from the leader can be the better trade. |
| Build a position | An attainable tie or lead with multiple fills | Count the required cards by seller. Pay to start the sequence when the chance-weighted payout covers its costs. |
| Protect the lead | Probability a sale gives away any share, and the size of the loss | Sell where your lead survives. For a two-card lead, demand a premium from a top rival or find another buyer. |
| Test a noisy read | How strongly a quote or fill could select particular worlds | Compute the maximum likely selection bias the trade can withstand. Pass if the estimated edge depends on a fragile read. |

These regimes can coexist under an uncertain deck. A single bid might pay face value in some goal worlds, win the whole pot bonus in others, and pay nothing in non-goal worlds. Weight the branches and compare the proposed action against passing. Near the deadline use the one-transfer figures when both taking and passing lead directly to settlement. Earlier, decide whether the executable paths to a better position change that choice. Opening probabilities describe a fixed feasible seller. Taking an observed quote or posting a bid calls for conditioning on the seller's behavior as well.

One way to check a table read is to record the four goal probabilities before and after a quote, then score the forecast at reveal with the Brier loss $\sum_s(\hat p_s-\mathbf 1\{g=s\})^2$. If the true conditional probabilities are $p$, the expected loss is $1-\sum_s p_s^2+\sum_s(\hat p_s-p_s)^2$. Expanding the square and using $\mathbb E[\mathbf 1\{g=s\}]=p_s$ gives the identity. A lower average loss across held-out rounds measures improved forecasting. The same squared-error score applies to the binary event that a proposed goal trade would have been pivotal. If the complete transfer record and final holdings are visible, rewind the ledger to reconstruct the state at the quote and label that hypothetical one-trade effect. Then a read can be evaluated on both predictions even if a particular trade was skipped.

[^pivotal]: [buy_pivotal_iff](proofs/Figgie/Settlement.lean#L186) proves the exact positive-share-change condition against arbitrary lists of outsider counts. The deficit table follows from whether the top rival count drops by zero or one. Reversing the transfer gives the sale table.
[^positions]: [same_holding_examples](proofs/Figgie/Examples.lean#L12) checks the four comparative values and both seller choices in $(1,3,2,2)$ with exact rational arithmetic.
[^heads]: [heads_up_pivots](proofs/Figgie/Settlement.lean#L206) checks every feasible one-card transfer at the two specified goal sizes. The equal-gain identity follows from pot conservation with two seats. The equilibrium conclusion then uses the type-contingent waiting deviation and zero-sum accounting.
[^census]: [openingCensus](proofs/Figgie/Opening.lean#L74) performs the finite rational sums. The four Lean evaluation guards check the weighted numerators, legal hand counts, and total masses. The decimals are rounded for display.
[^geometry]: The same slot-counting argument used for the opening posterior gives the finite sum shown here. Lean evaluates the four pairs of integer numerators in [openingPivotalMass](proofs/Figgie/Opening.lean#L110). An independent rational tally by the realized bonus change also matches the values.
[^targets]: For one seller, rewrite $x+k\ge M+\eta$ and $x+k\ge y-k+\eta$ as lower bounds on integer $k$. For multiple sellers each interval $[r_j,b_j]$ has integer endpoints, so their achievable sums fill the interval from $\sum_j r_j$ to $\sum_j b_j$.
[^intuition]: The three factors come from the law of total expectation. The break-even inequality is checked by [quote_pivot_threshold](proofs/Figgie/Decision.lean#L40). The worst-case likelihood calculation in the main derivation quantifies the last table row using $\mathbb E[Y_+]/\mathbb E[Y_-]$, where $Y$ is the transaction gain.
