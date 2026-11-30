# Strategy regimes by position and feasible transfers

The state, payoff and action domain are inherited from [Figgie](Figgie.md). The following results concern a single goal with equal bonus splitting and arbitrary admissible hand sizes. For unknown goals, integrate the same conditions under the quote-conditioned posterior.

## One trade and the leader gap

The [unit transfer theorem](research/foundations/Valuation.md#unit-purchase-and-sale-regimes) partitions every feasible named purchase into keeping a sole lead, breaking a tie from the top, entering as sole leader, entering a tie, or remaining behind. The named seller's count can drop by one as the buyer's rises. The gap to an untouched outsider can close by only one. The [reverse test](research/foundations/Valuation.md#unit-purchase-and-sale-regimes) determines whether selling gives up share. The [outsider theorem](research/foundations/Valuation.md#who-funds-the-gains-from-trade) resolves the sign of joint surplus.

## Locking and preserving a position

Fix a positive focal count $x$ and residual goal total $R=G-x$. With $n\ge2$ and arbitrary rival reallocation, the sharp minimum share is
$$
\begin{cases}
0 & R>x,\\
1/2 & R=x,\\
1 & R<x.
\end{cases}
$$
Indeed a rival can take the entire residual stock. If it exceeds $x$ the focal player loses, if it equals $x$ this is the only possible tie at $x$, and if it is smaller all rivals trail. For $x=0<G$ the share is zero, and for $G=0$ everybody splits. Bounds for restricted reallocations come from keeping the seller capacities and future window constraints. [Reachability](Reachability.md) · [Accumulation bounds](research/positions/AccumulationBounds.md).

<a id="two-player-variant"></a>
In the two-player extension, nonparticipation ensures that no inventory changes if both agents must consent to each transfer. Ex ante, both can secure their no-trade expected payoffs, so under exchangeability the zero-net saddle follows. In a larger market a focal player generally cannot freeze rival inventories. The unit share increment at two seats has an [exact parity characterization](research/foundations/Valuation.md#unit-purchase-and-sale-regimes) for every goal size.

## Table size as an operation on the deal

Changing the number of seats alone specifies neither new hand capacities nor the relationship between the two priors. Here is a precise coupling when a rival hand is split into two smaller ones. On the same randomly selected set of goal slots, keep the focal block and every other hand unchanged, and partition the one rival block. Its two counts sum to the original, so the rival maximum cannot rise. For $x>0$, the focal share cannot fall: if it was leading, each split part is at most the old count and at most one part can tie at $x$. If it was behind, its old share was zero. The positivity condition is necessary; at $G=0$ an extra seat lowers everyone else's share.

The ordering applies to levels before and after a fixed transfer that does not use the split seller. Marginal differences need not be ordered. If splitting takes a rival from $x+2$ into $x+1$ and one, it can create a new entry opportunity. If splitting takes a rival from $x+1$ to two pieces strictly below $x$ while other rivals trail, it can remove the premium by making the original position a sole lead. These conditions can be realized for $x\ge3$ with a separate seller holding one, by splitting the relevant rival's holdings as evenly as the totals permit. Capacity coupling alone therefore does not order buy caps across seat counts.

## Opening, accumulation and intuition

A named quote's cap is the sum of its face component and expected pivotal premium. Compare them under the same conditioning. A suit with lower goal probability can be more valuable when it has a larger premium. [Opening ranking theorem](research/positions/OpeningGeometry.md) · [Benchmarks as functions of price](Benchmarks.md).

Close a gap only when the [feasible path](Reachability.md) has enough risk-adjusted continuation surplus to cover cost. A positive terminal value of a completed bundle does not imply agreement from participants along the path. [Continuation incentives](CommonInformation.md) · [Strategy reference](Strategy.md).
