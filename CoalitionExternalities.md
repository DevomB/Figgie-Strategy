# Coalition externalities and bonus capture

[Canonical parameters, admissibility and settlement](Figgie.md).

In a terminal goal allocation, let a proper nonempty coalition $C$ trade internally. Outsiders hold fixed inventories and the coalition keeps a fixed total of $K$ goal cards. Let $M$ be the largest outsider holding and $h$ the number of outsiders holding $M$. Let $u$ be the largest coalition holding and $j$ its multiplicity there. The coalition's fraction of the bonus is
$$
\phi(u,j)=\begin{cases}
0&u<M,\\
j/(j+h)&u=M,\\
1&u>M.
\end{cases}
$$
The sum of coalition cash and face value is conserved in internal trades. Its terminal surplus from rearrangement is exactly $B(\phi'-\phi)$, and outsiders jointly lose that amount. This is a settlement identity for every legal sequence of internal trades. With uncertain goal status it holds state by state, and under a common law it also holds in expectation.

## Maximum capture and voluntary participation

With frictionless internal reassignment, maximum attainable share is $0$ if $K<M$, $1/(1+h)$ if $K=M>0$, and $1$ if $K>M$. To prove it, concentrate all $K$ in one seat. The other direction follows from $u\le K$, and when $u=M=K>0$ only one coalition member can hold $K$. If $K=M=0$, every seat always has zero and the fixed share is $|C|/n$. For an arbitrary canonical allocation function, the correct maximum is its aggregate share over the feasible internal reassignment fiber. The surplus and participation tests still hold, but concentration need not maximize an arbitrary rule.

At a fixed initial and final allocation, if unconstrained budget-balanced side payments are feasible, a rearrangement can strictly improve every coalition member iff its aggregate surplus is strictly positive. Necessity follows by summing. For sufficiency, assign each member an equal positive share of the aggregate and transfer the difference from their gross gain. This accounts for terminal participation. Intermediate consent, cash, tick sizes, information and rival response constrain implementation and are separate hypotheses.

For $B>0$, in a complete-information terminal protocol allowing any consenting, frictionless coalition of at most $k$ with feasible side payments, no strictly profitable block exists exactly when every eligible proper coalition already attains its maximum share above. This follows by comparing current and maximum total payoff. The grand coalition cannot make all members strictly better, because its payoff is constant. The characterization is of blocking under enforceable redistribution. Coalition-proof equilibrium further asks whether the proposed continuation is itself stable against subcoalitions. [Bernheim, Peleg and Whinston, coalition-proof Nash equilibria](https://www.sciencedirect.com/science/article/pii/0022053187900998).

**Sole-leader corollary for a positive bonus.** At a known allocation with a unique leader holding $L$, a coalition containing the leader already has the full bonus. A coalition excluding the leader can block from zero iff its total is at least $L$. Thus immunity to all size-$\le k$ blocks is equivalent to the sum of the largest $k$ outsider holdings being strictly below $L$, taking all outsiders if there are fewer than $k$. This differs from immunity to a single seller or a single card. In $(4,2,2,2)$ with a ten-card goal, any two of the three outsiders can combine to tie for the prize. In $(6,2,2,0)$ no outsider coalition can tie. At a zero bonus no fixed-deck internal rearrangement generates strict aggregate surplus.

**Bilateral extension.** For one purchase by $i$ from $j$, write $b$ for the buyer's gross gain and $c$ for the seller's gross loss. Inside the pair, $b-c$ is exactly the loss of the outsiders. An agreement at transfer $p$ splits it into $b-p$ and $p-c$. Multiple trades or other suits can transfer cash in other ways, but their timing can change who accepts and how public beliefs evolve. [Bargaining](Bargaining.md) · [No-trade](NoTrade.md) · [Continuation externalities](CommonInformation.md).
