# Clear the book to defend a position

[Canonical parameters, admissibility and settlement](../Figgie.md).

**Use when** an outstanding rival order threatens your settlement and a feasible transaction can cancel it.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Price the execution you prevent

Compare the rival fill probability after passing with its probability after the reset. If the rival fill costs you $L$ and occurs with probability $r$ when you pass, a guaranteed reset that blocks it until settlement is worth $Lr$ before the fee of a worthless-card reset. Include the card's own payout effect if there is one. Where rivals can repost, account for both the repost and the subsequent fill. Compare taking now, waiting to reset, and leaving the book alone.

## Evidence and boundaries

The [terminal reset puzzle](../research/positions/SequenceDefense.md#value-a-reset-that-protects-the-lead) derives the prevention premium for one rival fill. The [timed reset models](../research/resets/Defense.md#a-reset-that-delays-a-rival-fill) solve different hazards for old and fresh orders. The same formulas identify when waiting makes a positive reset possible while an immediate reset would lose. Model the repost delay and verify that the reset remains available along the wait path. [Market-reset proofs](../proofs/Figgie/MarketReset.lean).

For a reset used to learn from reposts, see [information acquisition](information.md). For a reset that changes what others infer about you, see [strategic signaling](strategic-signaling.md).
