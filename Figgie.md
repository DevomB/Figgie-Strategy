# A parameterized model of Figgie

Figgie combines trade in assets with a settlement prize determined by final inventories. The [official rules](RULES.md) fix a particular deck family, trading mechanism and prize. The following model separates those choices so that a result can state precisely which it uses.

## Parameters and admissibility

| Object | Domain and interpretation |
| --- | --- |
| $I,S$ | Nonempty finite player and suit sets, with $n=\lvert I\rvert$, $m=\lvert S\rvert$. |
| $D=(d_s)_{s\in S},N$ | Nonnegative integer deck margins with $\sum_s d_s=N$. A hidden deck has a law $\pi$ on an admissible set of compositions. |
| $h=(h_i)_{i\in I}, X$ | Nonnegative integer hand sizes with $\sum_i h_i=N$. $X\in\mathbb Z_{\ge0}^{I\times S}$ has row margins $h$ and column margins $D$. If capacities are random, condition on their observations and include them in the hidden state where needed. |
| $K_t,\Delta_t$ | Live inventory $K_t=X+\Delta_t$, with $\Delta_t$ the cumulative signed transfer ledger. Live row totals can change. Column sums are invariant for internal transfers. |
| $C_t,a,P$ | Cash, contributions $a_i\ge0$, and fixed pool $P\ge0$, with $\sum_i a_i=P$. Use $C_0$ after contributions. Cash or credit limits are part of admissibility. |
| $g,r_s,\alpha$ | Measurable goal function $g(D)\in S$, nonnegative per-card redemptions $r_s(D)$, and bonus shares $\alpha(D,K)\in\Delta(I)$. The number of suits with positive redemption can vary. |
| $t,T,\tau$ | Present time, settlement horizon and remaining time $\tau=T-t$. Reduced games may use event dates. |
| $\mathcal F_t^i,\mathcal F_t^0$ | Player $i$'s filtration and public filtration, respectively, with $\mathcal F_t^0\subseteq\mathcal F_t^i$. $\mathcal F_t$ without a superscript denotes the filtration of the decision maker under study. |
| $\mu_0,\sigma_{-i}$ | Initial probability law on admissible worlds and the opponents' history-dependent strategy profile. Worlds may include persistent types, private signals and hidden mechanism state. |
| $Q,R,\mathcal A_i,p$ | Quote generation and execution kernel $Q$, market reset kernel $R$, admissible actions $\mathcal A_i$ and cash transfer price $p$ in a specified domain. The protocol also specifies chance moves, observations, priority, consent, credit, costs and any execution limits. |

An elementary transfer of suit $s$ from $j$ to $i\ne j$ adds $e_i-e_j$ to column $s$ and debits $p$ from $C_i$ while crediting $C_j$. Require $K_{js}\ge1$, admissible cash on both sides and any further protocol constraints. An ordered bundle must meet those conditions at every prefix. A simultaneous clearing rule can instead admit terminal net changes under its own constraints. Pass and waiting leave the player's action under their control, while the mechanism and rivals may continue to change the state.

The protocol is part of the model. In discrete time use a stochastic kernel for feasible actions, state transitions and observations. In continuous time require a well-defined nonexplosive law and specify the stopping and impulse rules. General decision and equilibrium results below add finiteness, integrability, recall, or continuity only as their proofs require. A finite hidden deck can coexist with continuous time or quotes.

## Settlement and objective
<a id="rules-and-objective"></a>

Require $B(D)=P-\sum_s r_s(D)d_s\ge0$. Terminal gross settlement and net chips relative to cash before the contribution are
$$
U_i(D,K)=\sum_s r_s(D)K_{is}+B(D)\alpha_i(D,K),\qquad
Y_i=C_{iT}-C_{i0}-a_i+U_i(D,K_T).
$$
For the single-goal equal-split rule put $x_i=K_{i,g(D)}$, $G=d_{g(D)}$, $r=r_{g(D)}$, $r_s=0$ for all other $s$, and
$$
M(x)=\{i:x_i=\max_j x_j\},\qquad
F_i(x)=\frac{\mathbf1_{\{i\in M(x)\}}}{|M(x)|},\qquad \alpha_i(D,K)=F_i(x).
$$
The same share convention covers $G=0$ and $n=1$. An alternative objective, such as finishing first in a session, adds the relevant bankrolls and future rounds and applies a utility to that state.

**Conservation.** On every feasible outcome $\sum_i U_i=P$. With purely internal cash transfers, $\sum_i Y_i=0$. The proof uses the column sums, $\sum_i\alpha_i=1$, and cancellation of all internal payments. External fees reduce aggregate net chips by their realized amount. Under an exchangeable law, exchangeable contributions and no actions, each seat has zero expected net chips. When seats differ, the expected no-trade net is $\mathbb E[U_i]-a_i$.

## Official specialization

Set $I$ to four or five seats, $S=\{S,C,H,D\}$, $N=40$, $h_i=40/n$, and take the distinct permutations of $(12,8,10,10)$ as the possible decks. The same-color involution exchanges spades with clubs and hearts with diamonds. The rule $g$ takes the mate of the long suit. Set $r=10$, $P=200$, and $a_i=P/n$. The starting balance before the first round's contribution is $350$. Use equal bonus shares, unit transactions, and a reset that clears the entire quote book on execution. The uniform deck prior and uniform labeled deal are the research opening model. The public descriptions give different Standard durations and leave some execution and credit details unresolved. Reduced finite windows, reset hazards and nonstandard capacities specify their own mechanisms. [Public rule details](RULES.md).

## Restriction audit

No general result in this document fixes the player count, the hand sizes, the goal total, the deck prior or the settlement constants. Each theorem states the part of the tuple it uses, and the [monograph audit](Advanced.md#the-audit-which-restrictions-were-removed) records every case in which a restriction was removed: `General.settle_general_conservation` for any seat list and share rule, `General.payoutGeneral` and `bonus_nonneg_iff` for any goal total and redemption vector, the opening recurrence for unequal capacities, and the Fourier and Möbius chapters for an arbitrary deck law. The official values of the [specialization above](#official-specialization) enter only where a theorem is instantiated.

Two restrictions are provably necessary and are recorded as obstructions rather than as convenience hypotheses. A finite action set is what makes belief chambers polytopes: with a continuum of quantities and a nonlinear payoff the regions are curved semialgebraic sets. Convexity of the payoff is what makes [convex order](research/advanced/ConvexOrder.md) rank positions: the equal-split bonus is a step function of the holdings, and a mean-preserving spread can raise or lower its value. Every claim about the bonus must therefore be derived from the settlement formula directly, as in the pivotal and named-seller results, and cannot inherit a convex-order argument.

## Mathematical dependencies

- [Opening law, marked coefficients and trading evidence](research/foundations/Inference.md#the-opening-posterior).
- [Piecewise valuations and bilateral or coalition surplus](research/foundations/Valuation.md#pricing-cards-and-positions).
- [Finite signaling and full-table equilibrium](research/foundations/Equilibria.md#equilibrium-of-a-last-quote).
- [Optimal strategy and choice of exact reduction](OptimalStrategy.md) and [strategy reference](Strategy.md).
- [Scope, preservation and formal-verification record](Research.md#scope-and-formal-verification).
- [Advanced monograph: fifteen chapters, their weakest hypotheses and their obstructions](Advanced.md).

The Lean project verifies selected symbolic results using Lean 4.31.0 and its standard library. The umbrella module records the build entry point. [Lean umbrella](proofs/Figgie.lean).
