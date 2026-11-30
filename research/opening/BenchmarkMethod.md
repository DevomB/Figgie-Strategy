# Trading assumptions and exact opening sums

This derivation specifies the opening action law and the exact quantity underlying the [benchmark comparisons](../../Benchmarks.md).

## Trading model

Fix one focal seat and a named counterparty. Deal as in the supplied rules at four or five seats. Select one suit uniformly, independently of the deal. Schedule exactly one terminal quote at price $p$ in that suit.

- In the **offer model**, the counterparty offers one card if they hold at least $k$ cards of the sampled suit. The focal seat can buy or pass.
- In the **bid model**, the counterparty bids for one card if they already hold at least $k$ cards of the sampled suit. The focal seat can sell or pass if they hold one.
- With no execution the opening holdings settle as dealt. A scheduled opportunity that produces no quote or no legal fill contributes zero incremental chips.

The counterparty's inventory threshold $k$ is either one or two. It is the complete posting policy in the model. Price and suit selection follow the stated design. The focal player observes their complete hand and any quote. The post-ante bankroll is a hard cash limit in this model. At the displayed prices it can cover any one purchase.

This model isolates the consequences of getting the final action right. It specifies the quote-generating policy as an input and evaluates an optimal response to that policy. Equilibrium selection belongs to the separate strategic model in which the quoting player can choose price and participation. [Last-quote equilibrium](../foundations/Equilibria.md#equilibrium-of-a-last-quote).

## Exact enumeration

Fix the focal hand $h$, the sampled suit $s$, deck $d$, and number of seats $n$. Each initial hand has size $m=40/n$. Let $Y$ be the named rival's count of $s$, $r=d_s-h_s$, and $w_d(h)=\prod_v\binom{d_v}{h_v}$. The probability the quote appears is
$$
F_k(d,h,s)=\Pr(Y\ge k\mid d,h)
=\frac{\sum_{y=k}^{\min(m,r)}\binom{m}{y}\binom{(n-2)m}{r-y}}
       {\binom{(n-1)m}{r}}.
$$
Omit decks with $w_d(h)=0$. The numerator chooses the named seat's slots and all other rivals' slots independently given $y$. Summing over $y$ counts the allowed selections. For a whole rival count vector $a$, its weight conditional on $d,h$ is $\prod_j\binom m{a_j}/\binom{(n-1)m}{r}$. This gives the different bonus shares before and after the transfer.

Define the unnormalized quote mass $D$, goal-and-quote mass $Q$, buy value $A$, and sale cost $C$ for this hand and suit:
$$
\begin{aligned}
D &= \sum_d w_d(h)F_k(d,h,s),\\
Q &= \sum_{d:g(d)=s} w_d(h)F_k(d,h,s),\\
A &= \sum_{d:g(d)=s} w_d(h)\mathbb E_d[\mathbf 1\{Y\ge k\}(P_i(K^{\rm buy})-P_i(K^{\rm old}))\mid h],\\
C &= \sum_{d:g(d)=s} w_d(h)\mathbb E_d[\mathbf 1\{Y\ge k\}(P_i(K^{\rm old})-P_i(K^{\rm sell}))\mid h].
\end{aligned}
$$
In the payout subscripts, the superscripts indicate the goal-count vectors before and after the specified transfer. Evaluate the sale only when $h_s>0$. The bonus changes account for both transacting seats, and $P_i$ includes the \$10 face value. The joint margins are $A-pD$ for buying and $pD-C$ for selling. The optimal conditional action takes the trade if and only if the applicable joint margin is positive. The threshold follows by dividing by $D$ when $D>0$.[^enumeration]

The average chip gain per scheduled trial is the sum of the accepted joint margins over $h,s$, divided by
$$
4\cdot12\binom{40}{m}.
$$
The factor four comes from the uniform choice of suit. Each of the 12 decks has the same number of possible focal hands. The benchmark passes at exact indifference. Adding $D$ for each accepted hand and suit before dividing gives execution probability. Adding $D-Q$ gives the probability a trial executes a non-goal trade. The ratio of these two quantities is the probability of a non-goal conditional on execution.

[^enumeration]: [openingQuoteTrials](../../proofs/Figgie/Benchmarks.lean) implements the sums. It uses an integer common multiple of the slot-count denominators and 60 units per chip, since every possible tie denominator at four or five seats divides 60. The fractions come from summing the modeled quote and payoff masses before rounding. The sign rule and pointwise regret have deductive proofs in [Decision](../../proofs/Figgie/Decision.lean).
