# Figgie strategy by position and table size

The useful distinction is how close a seat is to changing its share of the bonus. A likely goal can be a poor buy when you're already ahead or too far behind. A less likely goal can be the better buy if one card puts you into a tie or gives you the lead. In the linked opening model, no most likely goal is a best buy in **19.81% of four-seat deals** and **35.92% of five-seat deals**. During play, the corresponding question is whether a particular seller can close the gap.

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

## Opening, accumulation and intuition

<a name="how-often-the-opening-heuristics-disagree"></a>

- [Opening strategy geometry at four and five seats](research/positions/OpeningGeometry.md#how-often-the-opening-heuristics-disagree)

<a name="planning-for-a-tie-or-a-lead"></a>

- [Lead targets and lock acquisition](research/positions/AccumulationBounds.md#planning-for-a-tie-or-a-lead)

<a name="putting-numbers-on-intuition"></a>

- [Quantifying Figgie intuition](research/positions/Intuition.md#putting-numbers-on-intuition)

[^pivotal]: [buy_pivotal_iff](proofs/Figgie/Settlement.lean#L186) proves the exact positive-share-change condition against arbitrary lists of outsider counts. The deficit table follows from whether the top rival count drops by zero or one. Reversing the transfer gives the sale table.
[^positions]: [same_holding_examples](proofs/Figgie/Examples.lean#L12) checks the four comparative values and both seller choices in $(1,3,2,2)$ with exact rational arithmetic.
[^heads]: [heads_up_pivots](proofs/Figgie/Settlement.lean#L206) checks every feasible one-card transfer at the two specified goal sizes. The equal-gain identity follows from pot conservation with two seats. The equilibrium conclusion then uses the type-contingent waiting deviation and zero-sum accounting.
